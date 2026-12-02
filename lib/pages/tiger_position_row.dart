import 'package:flutter/material.dart';

import '../app/app_theme.dart';
import '../app/common_widgets.dart';
import '../app/currency_catalog.dart';
import '../app/investments/investment_decimal.dart';
import '../app/investments/tiger_account.dart';
import '../app/models.dart';
import '../l10n/app_localizations.dart';

/// 老虎证券的单项持仓。折叠时优先呈现证券身份与数量，点开可核对三项券商金额。
class TigerPositionRow extends StatelessWidget {
  /// [position] 保留券商原始身份和带方向的数量。[ledgerQuantity]、[difference] 仅在
  /// 本地账本与快照能可靠匹配时一起传入，缺少对账依据时只显示券商数量。
  /// [averageCost]、[marketValue] 和 [unrealizedPnl] 均由账户页按实际币种格式化。
  /// [initiallyExpanded] 供单项期初预览直接呈现金额，多项持仓可逐一展开。
  /// [occurrence] 是同币种、同一证券和方向的重复持仓序号，从零开始。
  /// 它使券商返回的重复行也能分别保存展开状态。
  const TigerPositionRow({
    super.key,
    required this.position,
    required this.averageCost,
    required this.marketValue,
    required this.unrealizedPnl,
    this.ledgerQuantity,
    this.difference,
    this.initiallyExpanded = false,
    this.occurrence = 0,
  }) : assert((ledgerQuantity == null) == (difference == null));

  final TigerPosition position;
  final String averageCost, marketValue, unrealizedPnl;
  final InvestmentDecimal? ledgerQuantity, difference;
  final bool initiallyExpanded;
  final int occurrence;

  /// 将证券代码放在名称上方。仅在有额外信息时显示副标题，保留完整期权代码。
  Widget _identity(BuildContext context, AppLocalizations l) {
    final theme = Theme.of(context);
    final code = position.code.isEmpty ? position.name : position.code;
    final market = StockMarket.values
        .where((m) => m.name.toUpperCase() == position.market.toUpperCase())
        .firstOrNull;
    final metadata = [
      if (position.name.isNotEmpty && position.name != code) position.name,
      if (position.market.isNotEmpty) market?.label(l) ?? position.market,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          code,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        if (metadata.isNotEmpty)
          Text(
            metadata.join(' · '),
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
      ],
    );
  }

  /// 按可用宽度放置证券名称与主数值。差额保留显式正负号并以提示色标记待核对项；
  /// 大字号或窄屏时主数值移到下一行，使长合约代码和碎股小数都可完整换行。
  Widget _headline(BuildContext context, AppLocalizations l) {
    final theme = Theme.of(context), delta = difference;
    final value = delta == null
        ? position.quantity ?? l.tigerNoData
        : delta.units.sign > 0
        ? '+$delta'
        : delta.toString();
    final color = delta != null && delta.units != BigInt.zero
        ? veriSemantic(context, veriWarning)
        : theme.colorScheme.onSurface;
    return LayoutBuilder(
      builder: (context, constraints) {
        final stacked =
            constraints.maxWidth < MediaQuery.textScalerOf(context).scale(210);
        final metric = Column(
          crossAxisAlignment: stacked
              ? CrossAxisAlignment.start
              : CrossAxisAlignment.end,
          children: [
            Text(
              delta == null ? l.tigerBrokerQty : l.tigerDifference,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            Text(
              value,
              style: theme.textTheme.titleMedium?.copyWith(
                color: color,
                fontWeight: FontWeight.w800,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ],
        );
        if (stacked) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _identity(context, l),
              const SizedBox(height: 6),
              metric,
            ],
          );
        }
        return Row(
          children: [
            Expanded(flex: 3, child: _identity(context, l)),
            const SizedBox(width: 10),
            Flexible(
              flex: 2,
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: metric,
              ),
            ),
          ],
        );
      },
    );
  }

  /// 并排展示券商和本地数量。每组标签与数值共用基线，空间不足时整组换行。
  Widget _quantities(BuildContext context, AppLocalizations l) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: 9),
      child: Wrap(
        spacing: 18,
        runSpacing: 3,
        children: [
          for (final (label, value) in [
            (l.tigerBrokerQty, position.quantity ?? l.tigerNoData),
            (l.tigerLocalQty, ledgerQuantity.toString()),
          ])
            Text.rich(
              TextSpan(
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                children: [
                  TextSpan(text: '$label  '),
                  TextSpan(
                    text: value,
                    style: TextStyle(
                      color: theme.colorScheme.onSurface,
                      fontWeight: FontWeight.w700,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  /// 展开后把平均成本、市值、浮盈作为一组原币指标。已知币种的盈亏按显示精度
  /// 判断正负，避免将舍入后为零的金额着色；窄屏和大字号改用可完整换行的明细行。
  Widget _amounts(BuildContext context, AppLocalizations l) {
    final theme = Theme.of(context), neutral = theme.colorScheme.onSurface;
    final parsed = tigerNumber(position.data['unrealizedPnl'], round: true);
    final amount = parsed == null ? null : InvestmentDecimal.parse(parsed);
    final unit = CurrencyCatalog.isSupported(position.currency)
        ? CurrencyCatalog.require(position.currency).minorUnit
        : null;
    final sign =
        (unit == null ? amount : amount?.rounded(unit))?.units.sign ?? 0;
    final pnlColor = sign == 0
        ? neutral
        : veriSemantic(context, sign < 0 ? veriExpense : veriIncome);
    final fields = [
      (l.tigerAverage, averageCost, neutral),
      (l.tigerValue, marketValue, neutral),
      (l.tigerPnl, unrealizedPnl, pnlColor),
    ];
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: BorderRadius.circular(veriRadiusMd),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth <
              MediaQuery.textScalerOf(context).scale(270)) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (label, value, color) in fields)
                  DetailInfoRow(
                    inline: true,
                    label: label,
                    value: value,
                    valueColor: color,
                  ),
              ],
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (label, value, color) in fields)
                SummaryMetric(
                  label: label,
                  value: value,
                  color: color,
                  allowValueWrap: true,
                ),
            ],
          );
        },
      ),
    );
  }

  /// 使用账本标准实色卡片承载整行可点击的展开控件，键盘和读屏可直接操作。
  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return VeriCard(
      child: Material(
        type: MaterialType.transparency,
        child: ExpansionTile(
          // 展开状态和外层列表偏移都写入 PageStorage。为每份持仓分开存储，
          // 滚出屏幕后重建时才会读到本行的布尔值，不会把滚动距离当成展开状态。
          key: PageStorageKey((
            position.currency,
            position.identity,
            position.quantity?.startsWith('-'),
            occurrence,
          )),
          initiallyExpanded: initiallyExpanded,
          shape: const Border(),
          collapsedShape: const Border(),
          tilePadding: EdgeInsets.zero,
          childrenPadding: EdgeInsets.zero,
          minTileHeight: kMinInteractiveDimension,
          title: _headline(context, l),
          subtitle: ledgerQuantity == null ? null : _quantities(context, l),
          children: [_amounts(context, l)],
        ),
      ),
    );
  }
}
