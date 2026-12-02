import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:verifin/app/app_theme.dart';
import 'package:verifin/app/currency_math.dart';
import 'package:verifin/app/investments/tiger_account.dart';
import 'package:verifin/app/investments/tiger_client.dart';
import 'package:verifin/app/investments/tiger_sync.dart';
import 'package:verifin/app/models.dart';
import 'package:verifin/app/veri_fin_controller.dart';
import 'package:verifin/app/veri_fin_scope.dart';
import 'package:verifin/l10n/app_localizations.dart';
import 'package:verifin/local_storage/local_storage.dart';
import 'package:verifin/pages/assets_pages.dart';
import 'package:verifin/pages/tiger_broker_page.dart';
import 'package:verifin/pages/transaction_entry_page.dart';
import 'support/in_memory_ledger_repository.dart';
import 'support/investment_fixture.dart';
import 'support/test_harness.dart';

const _account = TigerAccount('DEMO4826', 'PAPER');
final _now = DateTime(2026, 12, 2, 10, 24);
final _grant = TigerGrant(
  'demo-client',
  'demo-access',
  'demo-refresh',
  _now.add(const Duration(hours: 2)),
);
const _screen = Key('tiger-test-screen');

/// 允许协议测试访问本机随机回环端口；所有面向老虎的 HTTPS 请求仍由替身接收。
class _LoopbackOverrides extends HttpOverrides {}

/// 合成券商响应仅位于测试目录，保留官方接口的字段、层级、数量精度及币种。
TigerSnapshot _snapshot({int shares = 100}) => TigerSnapshot.fromResponses(
  _account,
  {
    'accountId': _account.id,
    'segments': [
      {
        'category': 'S',
        'currency': 'USD',
        'netLiquidation': 24760.50,
        'currencyAssets': [
          {'currency': 'USD', 'cashBalance': 4200.50},
          {'currency': 'HKD', 'cashBalance': 1560},
        ],
      },
    ],
  },
  [
    {
      'items': [
        {
          'account': _account.id,
          'symbol': 'AVGO',
          'name': '博通',
          'secType': 'STK',
          'market': 'US',
          'currency': 'USD',
          'positionQty': shares,
          'latestPrice': 203.60,
          'averageCost': 187.25,
          'marketValue': shares * 203.60,
          'unrealizedPnl': shares * 16.35,
        },
      ],
    },
    {'items': []},
  ],
  _now,
);

/// 可控制网络失败及回包时机的测试替身，只实现生产流程会调用的只读方法。
class _Client extends TigerClient {
  int calls = 0, logins = 0, renewals = 0;
  TigerFailure? failure;
  Completer<TigerSnapshot>? pending;

  /// 记录登录次数并返回合成授权，用于验证同一主账户的多币种共用连接。
  @override
  Future<TigerGrant> authorize(
    String text, {
    String? clientId,
    required Future<void> cancelled,
  }) async {
    logins++;
    return _grant;
  }

  /// 返回测试资金账号，保证截图和账本测试从正式的账号选择流程进入。
  @override
  Future<List<TigerAccount>> accounts(TigerGrant grant) async => [_account];

  /// 模拟刷新令牌续期或被撤销，供测试核对过期后保留最近的快照。
  @override
  Future<TigerGrant> renew(TigerGrant old) async {
    renewals++;
    if (failure == TigerFailure.expired) throw TigerFailure.expired;
    return _grant;
  }

  /// 模拟当前选定账号的查询，支持延迟回包以检查锁屏及切换账本的情况。
  @override
  Future<TigerSnapshot> snapshot(TigerGrant grant, TigerAccount account) async {
    calls++;
    if (failure != null) throw failure!;
    return pending == null ? _snapshot() : await pending!.future;
  }
}

/// 同一内存密库可供控制器冷启动；正式代码使用 Android Keystore。
class _Device {
  String? raw;
  bool fail = false;
  final client = _Client();
  late final sync = TigerBrokerSync(
    client: client,
    clock: () => _now,
    read: () async => raw,
    write: (v) async {
      if (fail) throw StateError('模拟写入失败');
      raw = v;
    },
  );

  /// 建立真实 Controller、投资账本及可选既有手工账户，截图使用相同入口。
  Future<VeriFinController> controller({bool existing = false}) async {
    final store = LocalKeyValueStore()
      ..write('verifin.privacy_consent.v1', 'true')
      ..write('verifin.onboarding.v1', 'true');
    final c = await VeriFinController.create(
      store,
      repository: InMemoryLedgerRepository(),
      tigerBroker: sync,
    );
    await c.changeLedgerBookType(c.activeBook.id, LedgerBookType.investment);
    c.renameLedgerBook(c.activeBook.id, '投资账本 · 示例');
    if (existing) {
      await c.createSecuritiesAccount(
        account: investmentAccountFixture().copyWith(name: '美股账户'),
        openingCash: '4100.50',
        openedAt: _now,
        openingHoldings: [_snapshot(shares: 90).positions.single.opening()!],
      );
      sync.foreground(c.tigerOwners(activeOnly: true));
    }
    return c;
  }
}

bool get _capture => Platform.environment['VERIFIN_TIGER_SCREENSHOTS'] == '1';

/// 为实际 393×852 页面加载系统中文字体；普通 CI 测试无需安装 Windows 字体。
Future<ThemeData> _theme(WidgetTester t) async {
  var theme = buildVeriFinTheme(Brightness.light);
  if (!_capture) return theme;
  await t.runAsync(() async {
    final bytes = await File(
      Platform.environment['VERIFIN_TIGER_FONT'] ??
          r'C:\Windows\Fonts\msyh.ttc',
    ).readAsBytes();
    await (FontLoader(
      'TigerPreview',
    )..addFont(Future.value(ByteData.sublistView(bytes)))).load();
    await (FontLoader(
      'MaterialIcons',
    )..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();
  });
  return theme.copyWith(
    textTheme: theme.textTheme.apply(fontFamily: 'TigerPreview'),
    primaryTextTheme: theme.primaryTextTheme.apply(fontFamily: 'TigerPreview'),
  );
}

/// 按请求将实际 widget 树导出 PNG，示例截图不接入个人授权或账目。
Future<void> _shot(WidgetTester t, String name) async {
  if (!_capture) return;
  final boundary = t.renderObject<RenderRepaintBoundary>(find.byKey(_screen));
  await t.runAsync(() async {
    final image = await boundary.toImage(pixelRatio: 2);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    await File(
      'docs/screenshots/tiger-$name.png',
    ).writeAsBytes(bytes!.buffer.asUint8List());
  });
}

/// 使用正式主题和页面，固定截图尺寸；仅客户端和密库使用测试替身。
Future<void> _pump(WidgetTester t, VeriFinController c, Widget page) async {
  t.view.devicePixelRatio = 1;
  t.view.physicalSize = const Size(393, 852);
  addTearDown(t.view.resetPhysicalSize);
  addTearDown(t.view.resetDevicePixelRatio);
  final theme = await _theme(t);
  await t.pumpWidget(
    RepaintBoundary(
      key: _screen,
      child: VeriFinScope(
        controller: c,
        child: zhMaterialApp(home: page, theme: theme, showDebugBanner: false),
      ),
    ),
  );
  await t.pumpAndSettle();
}

/// 点击 [target] 对应的真实触摸区域；窄屏及放大字号时先把屏外目标滚到视口中央。
Future<void> _tapVisible(WidgetTester t, Finder target) async {
  if (target.evaluate().isEmpty) {
    // 长英文或放大字号会让入口排在缓存范围外，需要实际滚动使其构建。
    await t.scrollUntilVisible(
      target,
      240,
      scrollable: find.byType(Scrollable).first,
    );
    await t.pumpAndSettle();
  }
  if (target.hitTestable().evaluate().isEmpty) {
    await Scrollable.ensureVisible(t.element(target), alignment: 0.5);
    await t.pumpAndSettle();
  }
  await t.tap(target.hitTestable());
  await t.pumpAndSettle();
}

void main() {
  test('系统浏览器回调校验 state 与 PKCE，只将只读令牌用于固定的账户查询', () async {
    await HttpOverrides.runWithHttpOverrides(() async {
      final stopped = Completer<void>(), methods = <String>[];
      late String challenge;
      final client = TigerClient(
        openBrowser: (uri) async {
          expect(uri.host, 'openapi-oauth2.tigerfintech.com');
          expect(uri.path, '/oauth2/authorize');
          final query = uri.queryParameters;
          expect(query['scope'], 'api.account:read');
          expect(query['code_challenge_method'], 'S256');
          challenge = query['code_challenge']!;
          final callback = Uri.parse(query['redirect_uri']!);
          expect(callback.host, '127.0.0.1');
          final browser = HttpClient();
          try {
            for (final state in ['incorrect', query['state']!]) {
              final request = await browser.getUrl(
                callback.replace(
                  queryParameters: {'state': state, 'code': 'demo-code'},
                ),
              );
              final response = await request.close();
              expect(response.statusCode, state == 'incorrect' ? 404 : 200);
              await response.drain<void>();
            }
          } finally {
            browser.close(force: true);
          }
        },
        transport: (url, data, {bearer, form = false}) async {
          expect(url.scheme, 'https');
          if (url.path == '/oauth2/register') {
            expect(data['scope'], TigerClient.scope);
            expect(data['token_endpoint_auth_method'], 'none');
            expect(data['redirect_uris'], ['http://127.0.0.1/callback']);
            return {'client_id': 'test-client'};
          }
          if (url.path == '/oauth2/token') {
            expect(form, isTrue);
            expect(data['code'], 'demo-code');
            final verifier = data['code_verifier'] as String;
            expect(
              base64Url
                  .encode(sha256.convert(ascii.encode(verifier)).bytes)
                  .replaceAll('=', ''),
              challenge,
            );
            return {
              'access_token': 'test-access',
              'token_type': 'Bearer',
              'expires_in': 3600,
              'scope': TigerClient.scope,
            };
          }
          expect(url.host, 'openapi.tigerfintech.com');
          expect(url.path, '/gateway');
          expect(bearer, 'test-access');
          final method = data['method'] as String,
              args = jsonDecode(data['biz_content'] as String) as TigerJson;
          methods.add(method);
          if (method == 'accounts') {
            return {
              'code': 0,
              'data': {
                'items': [_account.toJson()],
              },
            };
          }
          expect(args['account'], _account.id);
          if (method == 'prime_assets') {
            expect(args['consolidated'], true);
            return {
              'code': 0,
              'data': {
                'accountId': _account.id,
                'segments': [
                  {
                    'category': 'S',
                    'currency': 'USD',
                    'netLiquidation': 120,
                    'currencyAssets': [
                      {'currency': 'USD', 'cashBalance': 120},
                    ],
                  },
                ],
              },
            };
          }
          expect(method, 'positions');
          expect(args['sec_type'], anyOf('STK', 'OPT'));
          return {
            'code': 0,
            'data': {'items': []},
          };
        },
      );
      try {
        final grant = await client.authorize('返回应用', cancelled: stopped.future);
        final actual = await client.accounts(grant);
        final snapshot = await client.snapshot(grant, actual.single);
        expect(snapshot.cash, {'USD': '120'});
        expect(methods, ['accounts', 'prime_assets', 'positions', 'positions']);
      } finally {
        stopped.complete();
      }
    }, _LoopbackOverrides());
  });
  test('授权只请求账户读取，令牌可省略相同范围，显式交易权限与空范围均被拒绝', () {
    final token = {
      'scope': TigerClient.scope,
      'token_type': 'Bearer',
      'access_token': 'test',
      'expires_in': 3600,
    };
    expect(TigerGrant.fromToken('client', token).access, 'test');
    expect(
      () => TigerGrant.fromToken('client', {
        ...token,
        'scope': 'api.account:read api.trade:write',
      }),
      throwsA(TigerFailure.scope),
    );
    final missing = Map<String, dynamic>.of(token)..remove('scope');
    expect(TigerGrant.fromToken('client', missing).access, 'test');
    expect(
      () => TigerGrant.fromToken('client', {...missing, 'scope': ''}),
      throwsA(TigerFailure.scope),
    );
    expect(
      TigerGrant.fromToken('client', missing, previous: _grant).refresh,
      _grant.refresh,
    );
  });
  test('旧版碎股按精度换算，期权合约缺少乘数时只能对账', () {
    final stock = TigerPosition({
      ..._snapshot().positions.first.data,
      'positionQty': null,
      'position': 773,
      'positionScale': 5,
    });
    expect(stock.quantity, '0.00773');
    final opt = TigerPosition({
      ...stock.data,
      'secType': 'OPT',
      'identifier': 'AVGO  261218C00200000',
      'positionQty': -2,
      'expiry': '20261218',
      'strike': 200,
      'right': 'CALL',
    });
    expect(opt.opening(), isNull);
    final verified = TigerPosition({...opt.data, 'multiplier': 100}).opening()!;
    expect(verified.holding.short, isTrue);
    expect(verified.security.option!.confirmed, isFalse);
    expect(verified.security.option!.premiumMultiplier, '100');
  });
  test('环球账户按原币取现金，忽略重复折算行，拒绝其他资金账号的持仓', () {
    const global = TigerAccount('U4826', 'GLOBAL');
    final assets = {
      'items': [
        {
          'account': global.id,
          'currency': 'USD',
          'netLiquidation': 185,
          'marketValues': {
            'BASE': {'cashBalance': 185},
            'USD': {'cashBalance': -15},
            'HKD': {'cashBalance': 1560},
          },
        },
      ],
    };
    final result = TigerSnapshot.fromResponses(global, assets, [
      {'items': []},
      {'items': []},
    ], _now);
    expect(result.cash, {'USD': '-15', 'HKD': '1560'});
    expect(TigerSnapshot.fromJson(result.toJson()).cash, result.cash);
    expect(
      () => TigerSnapshot.fromResponses(global, assets, [
        {
          'items': [
            {
              'account': _account.id,
              'secType': 'STK',
              'market': 'US',
              'symbol': 'AVGO',
              'currency': 'USD',
              'positionQty': 1,
            },
          ],
        },
      ], _now),
      throwsFormatException,
    );
  });
  test('授权、快照与账本备份隔离；失败不覆盖、过期需重连、断开不删账', () async {
    final d = _Device(), c = await d.controller(existing: true);
    addTearDown(c.dispose);
    final key = c.tigerOwner(c.accounts.firstWhere((a) => a.id == 'stock-usd'));
    await d.sync.bind(c.activeBook.id, key, _account, _grant, _snapshot());
    expect(c.exportDataJson(), isNot(contains('DEMO4826')));
    expect(c.exportDataJson(), isNot(contains('demo-access')));
    d.fail = true;
    await expectLater(
      d.sync.automatic(key, true),
      throwsA(TigerFailure.storage),
    );
    expect(d.sync.binding(key)!.automatic, isFalse);
    d.fail = false;
    final resumed = TigerBrokerSync(
      read: () async => d.raw,
      write: (v) async {},
      clock: () => _now,
    );
    await resumed.restore({key});
    expect(resumed.binding(key)!.snapshot.cash['HKD'], '1560');
    resumed.dispose();
    d.client.failure = TigerFailure.network;
    await d.sync.refresh(key);
    expect(d.sync.error(key), TigerFailure.network);
    expect(d.sync.binding(key)!.snapshot.positions.single.quantity, '100');
    d.client.failure = TigerFailure.expired;
    await d.sync.refresh(key);
    expect(d.sync.binding(key)!.grant, isNull);
    expect(d.sync.binding(key)!.snapshot.cash['USD'], '4200.5');
    await d.sync.disconnect(key);
    expect(d.sync.binding(key), isNull);
    expect(
      c.investmentProjection('stock-usd')!.positions.single.quantity.toString(),
      '90',
    );
  });
  test('锁屏、切换账本和同时刷新不串写或重复请求', () async {
    final d = _Device(), c = await d.controller(existing: true);
    addTearDown(c.dispose);
    final key = c.tigerOwner(c.accounts.firstWhere((a) => a.id == 'stock-usd'));
    await d.sync.bind(c.activeBook.id, key, _account, _grant, _snapshot());
    final wait = Completer<TigerSnapshot>();
    d.client.pending = wait;
    final running = d.sync.refresh(key);
    await d.sync.refresh(key);
    expect(d.client.calls, 1);
    d.sync.foreground({});
    wait.complete(_snapshot(shares: 42));
    await running;
    expect(d.sync.binding(key)!.snapshot.positions.single.quantity, '100');
    await d.sync.refresh(key);
    expect(d.client.calls, 1);
  });
  testWidgets('自动刷新默认关闭，到期只查询前台已解锁的账户', (t) async {
    final client = _Client(), key = TigerBrokerSync.owner('book', 'parent');
    var now = _now;
    final sync = TigerBrokerSync(
      client: client,
      clock: () => now,
      read: () async => null,
      write: (raw) async {},
    );
    await sync.restore({key});
    try {
      await sync.bind('book', key, _account, _grant, _snapshot());
      sync.foreground({key});
      now = now.add(const Duration(minutes: 5));
      await t.pump(const Duration(minutes: 5));
      expect(client.calls, 0);
      await sync.automatic(key, true);
      await t.pump(Duration.zero);
      expect(client.calls, 1);
      now = now.add(const Duration(minutes: 4));
      await t.pump(const Duration(minutes: 4));
      expect(client.calls, 1);
      sync.foreground({});
      now = now.add(const Duration(minutes: 2));
      await t.pump(const Duration(minutes: 2));
      expect(client.calls, 1);
      sync.foreground({key});
      await t.pump(Duration.zero);
      expect(client.calls, 2);
    } finally {
      sync.dispose();
    }
  });
  test('恢复备份即使复用同一账户 ID，排队写入和旧快照也不能恢复绑定', () async {
    final key = TigerBrokerSync.owner('book', 'parent'),
        store = LocalKeyValueStore();
    String? raw;
    final pending = Completer<void>(), started = Completer<void>();
    final sync = TigerBrokerSync(
      devicePreferences: store,
      read: () async => raw,
      write: (v) async {
        if (!started.isCompleted) {
          started.complete();
          await pending.future;
        }
        raw = v;
      },
    );
    await sync.restore({key});
    final linking = sync.bind('book', key, _account, _grant, _snapshot());
    await started.future;
    final rejected = expectLater(linking, throwsA(TigerFailure.changed));
    sync.clear();
    pending.complete();
    await rejected;
    await Future<void>.delayed(Duration.zero);
    expect(sync.binding(key), isNull);
    expect(raw, '{}');
    sync.dispose();
    final restored = TigerBrokerSync(
      devicePreferences: store,
      read: () async => raw,
      write: (v) async {
        raw = v;
      },
    );
    await restored.restore({key});
    expect(restored.binding(key), isNull);
    restored.dispose();
  });
  testWidgets('新建账户的类型列表提供老虎证券，选择后先进入只读授权页', (t) async {
    final device = _Device(), c = await device.controller();
    addTearDown(c.dispose);
    final before = c.accounts.length;
    await _pump(t, c, const AddAccountPage());
    await t.tap(find.byKey(const Key('add_account_type_choice')));
    await t.pumpAndSettle();
    final tiger = find.text('老虎证券').last;
    await t.ensureVisible(tiger);
    await t.pumpAndSettle();
    await _shot(t, 'type');
    await t.tap(tiger);
    await t.pumpAndSettle();
    expect(find.text('连接老虎证券'), findsOneWidget);
    expect(device.client.logins, 0);
    expect(c.accounts.length, before);
    await t.pumpWidget(const SizedBox.shrink());
  });
  testWidgets('从账户选择列表绑定已有账户，刷新后券商与手工持仓可逐项核对', (t) async {
    final d = _Device(), c = await d.controller(existing: true);
    addTearDown(c.dispose);
    await _pump(t, c, TransactionEntryPage(bookId: c.activeBook.id));
    await t.tap(find.byKey(const Key('transaction-investment-account')));
    await t.pumpAndSettle();
    expect(find.byKey(const Key('tiger-picker-entry')), findsOneWidget);
    await _shot(t, 'picker');
    await t.tap(find.byKey(const Key('tiger-picker-entry')));
    await t.pumpAndSettle();
    await _shot(t, 'connect');
    await t.tap(find.text('绑定已有证券账户'));
    await t.pumpAndSettle();
    await t.tap(find.text('美股账户').last);
    await t.pumpAndSettle();
    await t.tap(find.text('连接老虎证券'));
    await t.pumpAndSettle();
    expect(find.text('•••• 4826'), findsOneWidget);
    await t.tap(find.text('应用前台每 5 分钟自动刷新'));
    await t.pumpAndSettle();
    await t.tap(find.text('立即刷新'));
    await t.pumpAndSettle();
    expect(d.client.calls, 2);
    await _shot(t, 'account');
    final stock = find.text('AVGO');
    final review = find.byKey(const Key('tiger-open-review'));
    await _tapVisible(t, review);
    expect(find.text('立即刷新'), findsNothing);
    expect(find.text('券商市值'), findsNothing);
    await _tapVisible(t, stock);
    expect(find.text('券商市值'), findsOneWidget);
    expect(find.text('数量差额'), findsOneWidget);
    expect(find.text('+10'), findsOneWidget);
    await _shot(t, 'positions');
    await t.binding.handlePopRoute();
    await t.pumpAndSettle();
    expect(find.text('立即刷新'), findsOneWidget);
    await t.binding.handlePopRoute();
    await t.pumpAndSettle();
    await t.tap(find.byKey(const Key('transaction-investment-account')));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const Key('tiger-picker-entry')));
    await t.pumpAndSettle();
    expect(find.text('立即刷新'), findsOneWidget);
    expect(d.client.logins, 1);
    // 同一账户页在窄屏和放大字号下仍能查看现金、展开持仓并保留完整差额。
    t.view.physicalSize = const Size(320, 700);
    t.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
    await t.pumpAndSettle();
    await _tapVisible(t, review);
    await _tapVisible(t, stock);
    expect(find.text('券商市值'), findsOneWidget);
    expect(find.text('+10'), findsOneWidget);
    d.sync.foreground({});
    expect(t.takeException(), isNull);
    await t.pumpWidget(const SizedBox.shrink());
  });
  testWidgets('已有手工证券账户的期初预览保留现金和数量差额，取消不改账，确认沿用原账户', (t) async {
    final d = _Device(), c = await d.controller();
    addTearDown(c.dispose);
    // 与已建立投资组合的账户分开验证，保留手工录入的现金作为期初前的对账依据。
    final draft = investmentAccountFixture().copyWith(initialBalance: 4833.50);
    expect(await c.addAccountDraft(draft), isTrue);
    final account = c.accounts.singleWhere((a) => a.id == draft.id);
    final accountCount = c.accounts.length, entryCount = c.entries.length;
    expect(c.investmentFor(account.id), isNull);
    await _pump(
      t,
      c,
      TigerBrokerPage(bookId: c.activeBook.id, accountId: account.id),
    );
    await _tapVisible(t, find.text('连接老虎证券'));
    await _tapVisible(t, find.byKey(const Key('tiger-open-review')));
    expect(find.text('账本现金'), findsOneWidget);
    expect(find.text('现金差额'), findsOneWidget);
    expect(
      find.text(formatSignedUserMoney(-633, 'USD', forceUnit: true)),
      findsOneWidget,
    );
    expect(find.text('数量差额'), findsOneWidget);
    expect(find.text('+100'), findsOneWidget);
    await _shot(t, 'opening-existing');

    // 取消二次确认后，现金、持仓、账户数和流水都与授权前相同。
    final save = find.text('确认建立期初');
    await _tapVisible(t, save);
    await _tapVisible(t, find.text('取消').last);
    expect(c.accountBalance(account), 4833.50);
    expect(c.investmentFor(account.id), isNull);
    expect(c.accounts.length, accountCount);
    expect(c.entries.length, entryCount);

    await _tapVisible(t, save);
    await _tapVisible(t, save.last);
    final portfolio = c.investmentFor(account.id)!;
    expect(portfolio.openingCash, '4200.5');
    expect(
      c.investmentProjection(account.id)!.positions.single.quantity.toString(),
      '100',
    );
    expect(portfolio.events, isEmpty);
    expect(c.accounts.length, accountCount);
    expect(c.entries.length, entryCount);
    expect(find.text('立即刷新'), findsOneWidget);
    expect(t.takeException(), isNull);
    await t.pumpWidget(const SizedBox.shrink());
  });
  testWidgets('先预览再确认期初，多币种只绑定一次，后续刷新不生成流水', (t) async {
    final d = _Device(), c = await d.controller(existing: true);
    addTearDown(c.dispose);
    final before = c.accounts.length;
    await _pump(t, c, TigerBrokerPage(bookId: c.activeBook.id));
    await t.tap(find.text('连接老虎证券'));
    await t.pumpAndSettle();
    expect(c.accounts.length, before);
    expect(d.raw, isNull);
    expect(find.text('预览期初'), findsOneWidget);
    await t.binding.handlePopRoute();
    await t.pumpAndSettle();
    expect(find.text('确认建立期初'), findsNothing);
    await _tapVisible(t, find.text('绑定已有证券账户'));
    expect(find.text('美股账户'), findsOneWidget);
    await t.binding.handlePopRoute();
    await t.pumpAndSettle();
    expect(c.accounts.length, before);
    expect(d.raw, isNull);
    await _tapVisible(t, find.byKey(const Key('tiger-open-review')));
    expect(find.text('AVGO'), findsOneWidget);
    expect(find.text('券商市值'), findsOneWidget);
    expect(find.text('立即刷新'), findsNothing);
    final save = find.text('确认建立期初');
    expect(save.hitTestable(), findsOneWidget);
    await _shot(t, 'opening');
    await _tapVisible(t, save);
    await t.tap(find.text('取消').last);
    await t.pumpAndSettle();
    expect(c.accounts.length, before);
    expect(d.raw, isNull);
    await t.tap(save);
    await t.pumpAndSettle();
    await t.tap(save.last);
    await t.pumpAndSettle();
    expect(c.accounts.length, before + 1);
    final opened = c.accounts.firstWhere((a) => a.name == '老虎证券');
    expect(c.investmentFor(opened.id)!.openingCash, '4200.5');
    expect(
      c.investmentProjection(opened.id)!.positions.single.quantity.toString(),
      '100',
    );
    expect(c.investmentFor(opened.id)!.events, isEmpty);
    expect(d.sync.binding(c.tigerOwner(opened))!.account.id, _account.id);
    expect(find.text('立即刷新'), findsOneWidget);
    await _tapVisible(t, find.byKey(const Key('tiger-open-review')));
    await _tapVisible(t, find.byKey(const Key('tiger-review-currency')));
    await _tapVisible(t, find.text('HKD').last);
    expect(find.text('AVGO'), findsNothing);
    expect(d.client.calls, 1);
    await _tapVisible(t, save);
    await t.tap(save.last);
    await t.pumpAndSettle();
    expect(c.accounts.length, before + 2);
    final hk = c.accounts.firstWhere(
      (a) =>
          a.creditAccountId == opened.creditAccountId &&
          a.currencyCode == 'HKD',
    );
    expect(c.investmentFor(hk.id)!.openingCash, '1560');
    expect(c.investmentFor(hk.id)!.openingHoldings, isEmpty);
    expect(c.tigerOwner(hk), c.tigerOwner(opened));
    expect(d.client.logins, 1);
    expect(t.takeException(), isNull);
    await t.pumpWidget(const SizedBox.shrink());
  });
  testWidgets('多项期初持仓先列出全部证券，点开一项只展示该证券金额', (t) async {
    final d = _Device(), c = await d.controller(), sample = _snapshot();
    addTearDown(c.dispose);
    final before = c.accounts.length;
    final second = TigerPosition({
      ...sample.positions.single.data,
      'symbol': 'MSFT',
      'name': '微软',
    });
    d.client.pending = Completer<TigerSnapshot>()
      ..complete(
        TigerSnapshot(
          at: sample.at,
          cash: sample.cash,
          positions: [...sample.positions, second],
          base: sample.base,
          net: sample.net,
        ),
      );
    await _pump(t, c, TigerBrokerPage(bookId: c.activeBook.id));
    await _tapVisible(t, find.text('连接老虎证券'));
    expect(find.text('AVGO'), findsOneWidget);
    expect(find.text('MSFT'), findsOneWidget);
    expect(find.text('券商市值'), findsNothing);
    await _tapVisible(t, find.text('MSFT'));
    expect(find.text('券商市值'), findsOneWidget);
    expect(find.text('确认建立期初').hitTestable(), findsOneWidget);
    expect(c.accounts.length, before);
    expect(d.raw, isNull);
    await t.pumpWidget(const SizedBox.shrink());
  });
  testWidgets('英文深色窄屏可展开持仓并切换到尚未建账的币种', (t) async {
    final d = _Device(), c = await d.controller(existing: true);
    addTearDown(c.dispose);
    final account = c.accounts.firstWhere(
      (account) => account.id == 'stock-usd',
    );
    await d.sync.bind(
      c.activeBook.id,
      c.tigerOwner(account),
      _account,
      _grant,
      _snapshot(),
    );
    t.view.devicePixelRatio = 1;
    t.view.physicalSize = const Size(320, 700);
    t.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(t.view.resetPhysicalSize);
    addTearDown(t.view.resetDevicePixelRatio);
    addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
    await t.pumpWidget(
      VeriFinScope(
        controller: c,
        child: MaterialApp(
          locale: const Locale('en'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          theme: buildVeriFinTheme(Brightness.dark),
          home: TigerBrokerPage(bookId: c.activeBook.id, accountId: account.id),
        ),
      ),
    );
    await t.pumpAndSettle();
    await _tapVisible(t, find.byKey(const Key('tiger-open-review')));
    await _tapVisible(t, find.text('AVGO'));
    expect(find.text('Broker market value'), findsOneWidget);
    expect(find.text('+10'), findsOneWidget);
    await _tapVisible(t, find.byKey(const Key('tiger-review-currency')));
    await _tapVisible(t, find.text('HKD').last);
    expect(find.text('Confirm opening balances').hitTestable(), findsOneWidget);
    expect(find.text('AVGO'), findsNothing);
    expect(d.client.calls, 0);
    expect(t.takeException(), isNull);
    await t.pumpWidget(const SizedBox.shrink());
  });
  testWidgets('英文横屏两倍字号可滚动读完缺价原因，禁用的期初确认按钮仍在安全区', (t) async {
    final d = _Device(), c = await d.controller(), sample = _snapshot();
    addTearDown(c.dispose);
    // 有股票数量但缺少最新价格，真实页面必须提示原因，不能写入期初。
    d.client.pending = Completer<TigerSnapshot>()
      ..complete(
        TigerSnapshot(
          at: sample.at,
          cash: sample.cash,
          base: sample.base,
          net: sample.net,
          positions: [
            TigerPosition({
              ...sample.positions.single.data,
              'latestPrice': null,
            }),
          ],
        ),
      );
    t.view.devicePixelRatio = 1;
    t.view.physicalSize = const Size(700, 320);
    t.view.padding = const FakeViewPadding(top: 24, bottom: 24);
    t.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(t.view.resetDevicePixelRatio);
    addTearDown(t.view.resetPhysicalSize);
    addTearDown(t.view.resetPadding);
    addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
    await t.pumpWidget(
      VeriFinScope(
        controller: c,
        child: MaterialApp(
          locale: const Locale('en'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          theme: buildVeriFinTheme(Brightness.dark),
          home: TigerBrokerPage(bookId: c.activeBook.id),
        ),
      ),
    );
    await t.pumpAndSettle();
    await _tapVisible(t, find.text('Connect Tiger Brokers'));
    expect(t.takeException(), isNull);
    final reason = find.textContaining('Complete opening balances require');
    final button = find.widgetWithText(
      FilledButton,
      'Confirm opening balances',
    );
    expect(t.widget<FilledButton>(button).onPressed, isNull);
    final buttonRect = t.getRect(button);
    expect(buttonRect.bottom, lessThanOrEqualTo(320 - 24));

    // 列表中的长说明可以读到最后一行；滚动不会带走底部按钮，也不会绑定账户。
    final list = find.byType(Scrollable).first;
    await t.scrollUntilVisible(reason, 150, scrollable: list);
    await Scrollable.ensureVisible(t.element(reason), alignment: 1);
    await t.pumpAndSettle();
    expect(t.getBottomLeft(reason).dy, lessThanOrEqualTo(buttonRect.top));
    expect(t.getRect(button), buttonRect);
    expect(d.raw, isNull);
    expect(t.takeException(), isNull);
    await t.pumpWidget(const SizedBox.shrink());
  });
}
