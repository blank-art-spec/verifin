/// 老虎账户只读快照。券商值留在设备，只有用户确认期初后才会生成投资组合。
library;

import '../currency_catalog.dart';
import '../models.dart';
import 'investment_decimal.dart';
import 'investment_opening_draft.dart';

typedef TigerJson = Map<String, Object?>;

/// 将接口十进制数转为本地精确文本。超出支持精度的值不能用来建立期初。
String? tigerNumber(Object? raw, {bool round = false}) {
  if (raw == null) return null;
  var text = raw.toString();
  // 官方接口可用科学记数法返回碎股、报价。只移动小数点，不把超精度数量四舍五入。
  final scientific = RegExp(
    r'^(-?)(\d+)(?:\.(\d+))?[eE]([+-]?\d+)$',
  ).firstMatch(text);
  if (scientific != null) {
    final exponent = int.tryParse(scientific[4]!);
    if (exponent == null || exponent.abs() > 24) return null;
    final digits = scientific[2]! + (scientific[3] ?? '');
    final point = scientific[2]!.length + exponent;
    final magnitude = point <= 0
        ? '0.${'0' * -point}$digits'
        : point >= digits.length
        ? digits.padRight(point, '0')
        : '${digits.substring(0, point)}.${digits.substring(point)}';
    text = '${scientific[1]}$magnitude';
  }
  if (text.contains('.')) {
    text = text
        .replaceFirst(RegExp(r'0+$'), '')
        .replaceFirst(RegExp(r'\.$'), '');
  }
  // 市值、平均成本及浮盈的只读显示可按八位精度舍入；实际持仓数量始终走严格路径。
  if (round && RegExp(r'^-?\d{1,12}\.\d{9,}$').hasMatch(text)) {
    final negative = text.startsWith('-');
    final parts = text.replaceFirst('-', '').split('.');
    final scaled =
        BigInt.parse(parts.first + parts.last.substring(0, 8)) +
        (parts.last.codeUnitAt(8) >= 53 ? BigInt.one : BigInt.zero);
    final digits = scaled.toString().padLeft(9, '0');
    text =
        '${negative ? '-' : ''}${digits.substring(0, digits.length - 8)}.${digits.substring(digits.length - 8)}';
  }
  try {
    return InvestmentDecimal.parse(text).toString();
  } on FormatException {
    // 金额可能有多于八位小数；数量和期初不得从舍入后的数字反推。
    return null;
  }
}

/// 一个获授权的资金账号。只在设备加密区保存完整编号，界面只展示尾号。
class TigerAccount {
  /// [id] 是券商分配的资金账号，[type] 原样保留官方返回的账户类别。
  const TigerAccount(this.id, this.type);
  final String id, type;

  /// 生成供页面及账号选择器显示的尾号，完整编号只用于加密保存和请求。
  String get masked =>
      '•••• ${id.length > 4 ? id.substring(id.length - 4) : id}';

  /// 环球账户使用独立的资产接口，兼容老虎以 U 开头的环球资金账号。
  bool get global => type.toUpperCase() == 'GLOBAL' || id.startsWith('U');

  /// 保留官方账户类型，供环球账户与综合/模拟账户选用各自的资产接口。
  factory TigerAccount.fromJson(TigerJson row) {
    final id = row['account']?.toString() ?? '';
    if (!RegExp(r'^[A-Za-z0-9_-]{1,64}$').hasMatch(id)) {
      throw const FormatException('券商资金账号无效');
    }
    return TigerAccount(id, row['accountType']?.toString() ?? '');
  }

  /// 将资金账号写入加密设备快照，不供账本备份调用。
  TigerJson toJson() => {'account': id, 'accountType': type};
}

/// 股票或期权的一行原币持仓。数量带方向，期权使用完整合约代码。
class TigerPosition {
  /// [data] 仅保存显示、对账及期初草稿所需的已筛选字段。
  TigerPosition(this.data);
  final TigerJson data;

  /// 返回这行持仓的实际币种，供选择本地同币种账户。
  String get currency => data['currency'] as String;

  /// 老虎的品种代码，股票为 STK，期权为 OPT。
  String get kind => data['secType'] as String;

  /// 返回券商报告的市场，缺失时只展示持仓，不据币种推断市场。
  String get market => data['market'] as String? ?? '';

  /// 股票为证券代码，期权为标的股票代码。
  String get symbol => data['symbol'] as String;

  /// 返回待核对的交易代码，期权使用整份合约代码以区分到期日、方向及行权价。
  String get code => kind == 'OPT'
      ? (data['identifier'] as String? ?? data['localSymbol'] as String? ?? '')
      : symbol;

  /// 返回可读名称，券商未提供时显示原始代码。
  String get name => data['name'] as String? ?? symbol;

  /// 新版直接返回实际数量；旧接口须按 positionScale 将整数还原为股或张。
  String? get quantity {
    if (data['positionQty'] != null) return tigerNumber(data['positionQty']);
    final value = tigerNumber(data['position']);
    final scale = int.tryParse((data['positionScale'] ?? 0).toString());
    if (value == null || scale == null || scale < 0 || scale > 8) return null;
    if (scale == 0) return value;
    final digits = BigInt.tryParse(value);
    if (digits == null) return null;
    final padded = digits.abs().toString().padLeft(scale + 1, '0');
    final split = padded.length - scale;
    return tigerNumber(
      '${digits.isNegative ? '-' : ''}${padded.substring(0, split)}.${padded.substring(split)}',
    );
  }

  /// 用同一市场、品种和合约代码对账。期权有时在标的后带空格，不能按标的合并。
  String get identity =>
      '${market.toUpperCase()}:$kind:${code.toUpperCase().replaceAll(' ', '')}';

  /// 将已核对数量和合约资料转为本地期初草稿。缺失乘数或到期日时交给用户手动核对。
  InvestmentOpeningHolding? opening() {
    final region = StockMarket.values
        .where((m) => m.name.toUpperCase() == market)
        .firstOrNull;
    final qty = quantity, price = tigerNumber(data['latestPrice']);
    if (region == null ||
        qty == null ||
        price == null ||
        code.isEmpty ||
        price.startsWith('-')) {
      return null;
    }
    final underlying = StockSecurity(
      symbol: symbol,
      name: kind == 'OPT' ? symbol : name,
      market: region,
      currencyCode: currency,
    );
    var security = underlying;
    if (kind == 'OPT') {
      final expiry = (data['expiry'] ?? '').toString().replaceAll('-', '');
      final right = (data['right'] ?? '').toString().toUpperCase();
      final multiplier = tigerNumber(data['multiplier']),
          strike = tigerNumber(data['strike']);
      if (!RegExp(r'^\d{8}$').hasMatch(expiry) ||
          !['CALL', 'PUT', 'C', 'P'].contains(right) ||
          multiplier == null ||
          strike == null ||
          InvestmentDecimal.parse(multiplier).units <= BigInt.zero ||
          InvestmentDecimal.parse(strike).units <= BigInt.zero) {
        return null;
      }
      final date =
          '${expiry.substring(0, 4)}-${expiry.substring(4, 6)}-${expiry.substring(6)}';
      if (DateTime.tryParse(date)?.toIso8601String().split('T').first != date) {
        return null;
      }
      security = StockSecurity(
        symbol: code.replaceAll(' ', ''),
        name: name,
        market: region,
        currencyCode: currency,
        option: OptionContract(
          underlyingId: underlying.id,
          expiry: date,
          right: ['CALL', 'C'].contains(right)
              ? OptionRight.call
              : OptionRight.put,
          strike: strike,
          premiumMultiplier: multiplier,
          settlement: OptionSettlement.unsupported,
        ),
      );
    }
    final units = InvestmentDecimal.parse(qty);
    if (units.units == BigInt.zero ||
        (kind == 'OPT' &&
            units.units % InvestmentDecimal.scale != BigInt.zero)) {
      return null;
    }
    final short = units.units.isNegative, absolute = short ? -units : units;
    final average = tigerNumber(data['averageCost']);
    // 期权平均成本的单位可能随券商口径变化；总成本只采用可验证的有符号市值减浮盈。
    final mv = tigerNumber(data['marketValue']),
        pl = tigerNumber(data['unrealizedPnl']);
    InvestmentDecimal? cost;
    if (kind == 'STK' && average != null && !average.startsWith('-')) {
      cost = absolute.moneyProduct(
        InvestmentDecimal.parse(average),
        CurrencyCatalog.require(currency).minorUnit,
      );
    } else if (mv != null && pl != null) {
      final basis = InvestmentDecimal.parse(mv) - InvestmentDecimal.parse(pl);
      final positive = short ? -basis : basis;
      if (!positive.units.isNegative) {
        cost = positive.rounded(CurrencyCatalog.require(currency).minorUnit);
      }
    }
    return InvestmentOpeningHolding(
      security: security,
      holding: StockHolding(
        securityId: security.id,
        short: short,
        quantity: absolute.toString(),
        cost: cost?.toString(),
      ),
      referencePrice: price,
      underlying: kind == 'OPT' ? underlying : null,
    );
  }
}

/// 一次完整查询的证券分部资产和股票/期权。抓取时刻独立于券商的估值时刻。
class TigerSnapshot {
  /// [at] 为本机成功抓取时刻，[cash] 和 [positions] 保存原币现金和持仓。
  /// [net] 与 [base] 分别对应券商净清算值及其计价币种。
  const TigerSnapshot({
    required this.at,
    required this.cash,
    required this.positions,
    this.net,
    this.base,
  });
  final DateTime at;
  final Map<String, String> cash;
  final List<TigerPosition> positions;
  final String? net, base;

  /// 核对所有响应所属资金账号，整批成功才替换上次快照。缺失币种不当作零。
  factory TigerSnapshot.fromResponses(
    TigerAccount account,
    TigerJson assets,
    List<TigerJson> positionPages,
    DateTime at,
  ) {
    final cash = <String, String>{};
    String? net, base;
    // 校验每个币种和现金值。重复币种意味着响应口径有歧义，不覆盖已有数值。
    void readCurrency(Object? code, Object? amount) {
      if (code is! String || !RegExp(r'^[A-Z]{3}$').hasMatch(code)) {
        throw const FormatException('券商币种无效');
      }
      final value = tigerNumber(amount);
      if (value != null) {
        if (cash.containsKey(code)) throw const FormatException('币种余额重复');
        cash[code] = value;
      }
    }

    if (account.global) {
      final summary = (assets['items'] as List).cast<TigerJson>().singleWhere(
        (e) => e['account'].toString() == account.id,
      );
      base = summary['currency'] as String?;
      net = tigerNumber(summary['netLiquidation']);
      final values = summary['marketValues'];
      if (values is TigerJson) {
        for (final e in values.entries) {
          if (e.key != 'BASE') {
            readCurrency(e.key, (e.value as TigerJson)['cashBalance']);
          }
        }
      } else {
        for (final row in (values as List).cast<TigerJson>()) {
          if (row['currency'] != 'BASE') {
            readCurrency(row['currency'], row['cashBalance']);
          }
        }
      }
    } else {
      if (assets['accountId'].toString() != account.id) {
        throw const FormatException('券商资产账号不匹配');
      }
      final segment = (assets['segments'] as List)
          .cast<TigerJson>()
          .singleWhere((e) => e['category'] == 'S');
      base = segment['currency'] as String?;
      net = tigerNumber(segment['netLiquidation']);
      for (final row in (segment['currencyAssets'] as List).cast<TigerJson>()) {
        readCurrency(row['currency'], row['cashBalance']);
      }
    }
    final positions = <TigerPosition>[];
    for (final page in positionPages) {
      for (final row in (page['items'] as List).cast<TigerJson>()) {
        if (row['account'].toString() != account.id ||
            !['STK', 'OPT'].contains(row['secType']) ||
            row['currency'] is! String ||
            row['symbol'] is! String) {
          throw const FormatException('券商持仓身份不匹配');
        }
        final p = TigerPosition({
          for (final k in [
            'secType',
            'currency',
            'market',
            'symbol',
            'name',
            'identifier',
            'localSymbol',
            'positionQty',
            'position',
            'positionScale',
            'latestPrice',
            'averageCost',
            'marketValue',
            'unrealizedPnl',
            'expiry',
            'right',
            'multiplier',
            'strike',
          ])
            if (row[k] != null) k: row[k],
        });
        if (p.quantity != '0') positions.add(p);
      }
    }
    return TigerSnapshot(
      at: at,
      cash: cash,
      positions: positions,
      net: net,
      base: base,
    );
  }

  /// 从设备密文恢复最近一次完整结果；恢复本身不会联网或写投资流水。
  factory TigerSnapshot.fromJson(TigerJson m) => TigerSnapshot(
    at: DateTime.parse(m['at'] as String),
    cash: Map<String, String>.from(m['cash'] as Map),
    positions: (m['positions'] as List)
        .cast<TigerJson>()
        .map(TigerPosition.new)
        .toList(),
    net: m['net'] as String?,
    base: m['base'] as String?,
  );

  /// 仅输出页面所需字段，完整响应及其他获授权账户不缓存。
  TigerJson toJson() => {
    'at': at.toIso8601String(),
    'cash': cash,
    'positions': positions.map((p) => p.data).toList(),
    'net': net,
    'base': base,
  };
}
