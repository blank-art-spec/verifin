/// 老虎证券的账户授权、离线快照、差异核对和首次建账页面。
library;

import 'dart:async';
import 'package:flutter/material.dart';
import '../app/common_widgets.dart';
import '../app/currency_catalog.dart';
import '../app/currency_math.dart';
import '../app/feedback.dart';
import '../app/investments/investment_decimal.dart';
import '../app/investments/investment_opening_draft.dart';
import '../app/investments/investment_widgets.dart';
import '../app/investments/quote_format.dart';
import '../app/investments/tiger_account.dart';
import '../app/investments/tiger_client.dart';
import '../app/investments/tiger_sync.dart';
import '../app/models.dart';
import '../app/veri_fin_controller.dart';
import '../app/veri_fin_scope.dart';
import '../l10n/app_localizations.dart';
import 'sheets.dart';
import 'tiger_position_row.dart';
import 'tiger_review_summary.dart';
import 'app_lock_gate.dart';

/// 打开投资账本的券商入口。[accountId] 可锁定已有证券账户，留空允许先预览再开户。
Future<void> openTigerBroker({
  required BuildContext context,
  required String bookId,
  String? accountId,
}) => Navigator.of(context).push<void>(
  MaterialPageRoute(
    builder: (_) => TigerBrokerPage(bookId: bookId, accountId: accountId),
  ),
);

class TigerBrokerPage extends StatefulWidget {
  /// [bookId] 固定本次连接上下文，跨账本时禁用旧页面的所有写操作。
  const TigerBrokerPage({super.key, required this.bookId, this.accountId});
  final String bookId;
  final String? accountId;

  /// 为当前账本与所选账户保存独立的授权流程、开户草稿和查询状态。
  @override
  State<TigerBrokerPage> createState() => _TigerBrokerPageState();
}

class _TigerBrokerPageState extends State<TigerBrokerPage>
    with WidgetsBindingObserver {
  final _cancelled = Completer<void>();
  Completer<void>? _awaitingReturn;
  int? _originalGeneration;
  bool _unlocked = false;

  /// 只有前台应用且应用锁已解锁时，才继续处理浏览器授权及证券账户选择。
  bool get _interactive {
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    return _unlocked &&
        (lifecycle == null || lifecycle == AppLifecycleState.resumed);
  }

  /// 观察系统浏览器返回；应用锁单独报告解锁，两者都满足后才开始读取资产。
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  /// 根门卫的解锁状态改变时，唤醒授权后等待用户返回的操作。
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _unlocked = AppUnlockScope.of(context);
    _originalGeneration ??= VeriFinScope.of(
      context,
    ).tigerBroker?.resetGeneration;
    _resumeIfReady();
  }

  /// 手机回到前台时重新检查解锁状态，不在浏览器或锁屏背后发起新的持仓查询。
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _resumeIfReady();
  }

  /// 只完成当前等待，页面没有进行中的授权时无需额外调度。
  void _resumeIfReady() {
    if (_interactive) {
      _awaitingReturn?.complete();
      _awaitingReturn = null;
    }
  }

  /// 保护浏览器回调后的读取及账号选择；页面退出时由 dispose 释放等待。
  Future<void> _waitForReturn() async {
    if (!_interactive && mounted) {
      await (_awaitingReturn ??= Completer<void>()).future;
    }
  }

  LocalHistoryEntry? _reviewEntry;
  String? _selectedId, _currency;

  /// 打开当前币种的核对详情，共享现有授权及开户草稿；系统返回和标题栏返回均回到账户概览。
  void _showReview() {
    if (_reviewEntry != null) return;
    final entry = LocalHistoryEntry(
      onRemove: () {
        if (mounted) setState(() => _reviewEntry = null);
      },
    );
    ModalRoute.of(context)!.addLocalHistoryEntry(entry);
    setState(() => _reviewEntry = entry);
  }

  TigerBinding? _draft;
  TigerFailure? _failure;
  String? _message;
  bool _working = false;

  /// 优先使用用户在本页选择或新建的账户，未选择时沿用进入详情页的账户。
  String? get _id => _selectedId ?? widget.accountId;

  /// 页面退出只丢弃尚未绑定的授权和开户草稿，不提交券商信息。
  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _awaitingReturn?.complete();
    _cancelled.complete();
    super.dispose();
  }

  /// 只接受此账本仍存在的证券账户，异步返回时再次调用以拒绝晚到的旧请求。
  Account? _account(VeriFinController c) => c.accounts
      .where(
        (a) =>
            a.bookId == widget.bookId &&
            a.type.supportsSecurities &&
            a.id == _id,
      )
      .firstOrNull;

  /// 账本恢复也可能复用原账户 ID；同时核对本机连接的代次，防止旧页面重建绑定。
  bool _current(VeriFinController c) =>
      mounted &&
      _originalGeneration == c.tigerBroker?.resetGeneration &&
      c.activeBook.id == widget.bookId &&
      c.activeBook.bookType == LedgerBookType.investment &&
      (_id == null || _account(c) != null);

  /// 统一管理按钮占用和可见错误；日志不记录授权 URL、账号或金额。
  Future<void> _run(Future<void> Function() work) async {
    if (_working) return;
    final c = VeriFinScope.of(context);
    setState(() {
      _working = true;
      _failure = null;
      _message = null;
    });
    try {
      await work();
    } catch (error) {
      if (!mounted) return;
      final failure = error is TigerFailure ? error : TigerFailure.data;
      c.logger?.warning('老虎账户操作失败，类别：${failure.name}', source: 'tiger-account');
      setState(() => _failure = failure);
    } finally {
      if (mounted) setState(() => _working = false);
    }
  }

  /// 用户在官方页面授予账户读取权限，再从返回的账号中选择一个。新建账户先保留为草稿。
  Future<void> _connect(
    VeriFinController c,
    TigerBrokerSync sync,
  ) => _run(() async {
    final l = AppLocalizations.of(context), a = _account(c);
    final prior = a == null ? null : sync.binding(c.tigerOwner(a));
    final grant = await sync.client.authorize(
      l.tigerBrowserDone,
      clientId: prior?.grant?.client,
      cancelled: _cancelled.future,
    );
    await _waitForReturn();
    if (!mounted || !_current(c)) return;
    final list = await sync.client.accounts(grant);
    await _waitForReturn();
    if (!mounted || !_current(c)) return;
    final candidates = list
        .where((item) => prior == null || item.id == prior.account.id)
        .toList();
    if (candidates.isEmpty) {
      setState(() => _message = l.tigerEmptyAccounts);
      return;
    }
    final selected = candidates.length == 1
        ? candidates.single
        : await showOptionSheet<TigerAccount>(
            context: context,
            title: l.tigerSelect,
            values: candidates,
            selected: candidates.first,
            showSelectedMarker: false,
            labelOf: (v) => '${v.masked}  ${v.type}',
          );
    if (!mounted || selected == null || !_current(c)) return;
    final snap = await sync.client.snapshot(grant, selected);
    await _waitForReturn();
    if (!mounted || !_current(c)) return;
    final draft = TigerBinding(selected, grant, snap);
    final existing = sync.boundOwner(widget.bookId, selected.id);
    final target =
        a ??
        (existing == null
            ? null
            : c.accounts.where((v) => c.tigerOwner(v) == existing).firstOrNull);
    if (target != null) {
      await sync.bind(
        widget.bookId,
        c.tigerOwner(target),
        selected,
        grant,
        snap,
      );
      if (!mounted || !_current(c)) return;
    }
    setState(() {
      _selectedId = target?.id;
      _draft = target == null ? draft : null;
      _currency = target?.currencyCode ?? snap.base;
    });
    if (target == null && (snap.cash.isNotEmpty || snap.positions.isNotEmpty)) {
      _showReview();
    }
  });

  /// 关联用户挑选的本地账户；已有持仓和现金始终只读，多个币种通过主账户共享连接。
  Future<void> _pickLocal(VeriFinController c, TigerBrokerSync sync) =>
      _run(() async {
        final choices = c.accounts
            .where((a) => a.type.supportsSecurities && !a.hidden)
            .toList();
        final account = await showAccountPickerSheet(
          context: context,
          title: AppLocalizations.of(context).tigerSelectLocal,
          accounts: choices,
          selectedId: null,
          balanceOf: c.accountBalance,
        );
        if (!mounted ||
            account == null ||
            !_current(c) ||
            !c.accounts.any((a) => a.id == account.id)) {
          return;
        }
        final draft = _draft;
        if (draft != null) {
          await sync.bind(
            widget.bookId,
            c.tigerOwner(account),
            draft.account,
            draft.grant!,
            draft.snapshot,
          );
        }
        if (!mounted || !_current(c)) return;
        setState(() {
          _selectedId = account.id;
          _currency = account.currencyCode;
          _draft = null;
        });
      });

  /// 仅当本币种现金与全部股票期权均可重建时提供开户；未知金额不会变成零持仓。
  List<InvestmentOpeningHolding>? _opening(
    TigerSnapshot snap,
    String currency,
  ) {
    if (!CurrencyCatalog.isSupported(currency) ||
        !snap.cash.containsKey(currency)) {
      return null;
    }
    final holdings = <InvestmentOpeningHolding>[];
    for (final p in snap.positions.where((v) => v.currency == currency)) {
      final opening = p.opening();
      if (opening == null) return null;
      holdings.add(opening);
    }
    return holdings;
  }

  /// 用户确认后通过已有 SQLite 事务建立本币种期初。密库失败时保留草稿，重试只补本机绑定。
  Future<void> _saveOpening(
    VeriFinController c,
    TigerBrokerSync sync,
    TigerBinding b,
    String currency,
    Account? anchor,
    Account? child,
  ) => _run(() async {
    final l = AppLocalizations.of(context),
        holdings = _opening(b.snapshot, currency);
    if (holdings == null || !_current(c)) throw TigerFailure.changed;
    // 旧账本建立外币实体前复用资产页的本位币确认；查看快照时无需修改账本。
    if (child == null &&
        currency != c.activeBook.baseCurrencyCode &&
        c.activeBook.currencySetupStatus ==
            CurrencySetupStatus.legacyUnconfirmed) {
      final ready = await confirmLegacyLedgerCurrency(
        context: context,
        book: c.activeBook,
      );
      if (!mounted || !ready || !_current(c)) return;
    }
    final confirmed = await showConfirmDialog(
      context,
      title: l.tigerOpeningTitle,
      message:
          '${l.tigerOpeningConfirm}\n\n$currency  ${b.snapshot.cash[currency]} · ${l.investPositions} ${holdings.length}',
      confirmLabel: l.tigerOpening,
    );
    if (!mounted || !confirmed || !_current(c)) return;
    if (child == null && anchor != null && anchor.creditAccountId == null) {
      throw TigerFailure.changed;
    }
    if (anchor != null &&
        !identical(
          (sync.binding(c.tigerOwner(anchor)) ?? _draft)?.snapshot,
          b.snapshot,
        )) {
      throw TigerFailure.changed;
    }
    final cash = b.snapshot.cash[currency]!;
    final financing =
        cash.startsWith('-') || holdings.any((h) => h.holding.short);
    if (child != null) {
      if (c.investmentFor(child.id) != null) throw TigerFailure.changed;
      final opening = composeInvestmentOpening(
        base: InvestmentPortfolio(
          bookId: widget.bookId,
          accountId: child.id,
          currencyCode: currency,
          openedAt: b.snapshot.at,
          openingCash: cash,
          allowFinancing: financing,
        ),
        holdings: holdings,
      );
      final ok = await c.enableInvestment(
        accountId: child.id,
        openingCash: cash,
        openedAt: b.snapshot.at,
        securities: opening.securities,
        openingHoldings: opening.openingHoldings,
        manualPrices: opening.manualPrices,
        allowFinancing: financing,
      );
      if (!ok) throw TigerFailure.changed;
    } else {
      if (anchor == null &&
          sync.boundOwner(widget.bookId, b.account.id) != null) {
        throw TigerFailure.duplicate;
      }
      final account = Account(
        id: 'tiger-${DateTime.now().microsecondsSinceEpoch}',
        bookId: widget.bookId,
        name: l.tigerTitle,
        type: AccountType.investment,
        groupId: 'ungrouped',
        initialBalance: 0,
        iconCode: 'investment',
        note: '',
        includeInAssets: true,
        hidden: false,
        currencyCode: currency,
        creditAccountId: anchor?.creditAccountId,
      );
      final ok = await c.createSecuritiesAccount(
        account: account,
        openedAt: b.snapshot.at,
        openingCash: cash,
        openingHoldings: holdings,
        allowFinancing: financing,
      );
      if (!ok) throw TigerFailure.changed;
      if (!mounted || !_current(c)) return;
      setState(() => _selectedId = account.id);
    }
    if (!mounted || !_current(c)) return;
    final target = _account(c);
    if (target == null) throw TigerFailure.changed;
    if (_draft != null) {
      try {
        await sync.bind(
          widget.bookId,
          c.tigerOwner(target),
          b.account,
          b.grant!,
          b.snapshot,
        );
      } catch (_) {
        // 期初已落库时返回可重试绑定的概览，从原入口反馈写入错误。
        if (mounted) _reviewEntry?.remove();
        rethrow;
      }
      if (!mounted) return;
      setState(() => _draft = null);
    }
    _reviewEntry?.remove();
    unawaited(
      VeriFeedbackHost.of(context).showMessage(message: l.tigerOpeningSaved),
    );
  });

  /// 断开仅删除本机连接。确认对话框明确说明手工账目和已确认的期初仍属于用户。
  Future<void> _disconnect(
    VeriFinController c,
    TigerBrokerSync sync,
    String owner,
  ) => _run(() async {
    final l = AppLocalizations.of(context);
    if (!await showConfirmDialog(
          context,
          title: l.tigerDisconnect,
          message: l.tigerDisconnectHint,
          destructive: true,
        ) ||
        !mounted ||
        !_current(c)) {
      return;
    }
    await sync.disconnect(owner);
  });

  /// 将有限的错误类别转为当前语言，技术响应不会直接显示或写入日志。
  String _errorLabel(AppLocalizations l, TigerFailure f) => switch (f) {
    TigerFailure.scope => l.tigerScopeError,
    TigerFailure.expired => l.tigerExpired,
    TigerFailure.storage => l.tigerStoreError,
    TigerFailure.duplicate => l.tigerDuplicate,
    TigerFailure.changed => l.entryBookUnavailable,
    TigerFailure.authorize => l.tigerAuthError,
    _ => l.tigerFailed,
  };

  /// 按真实币种格式化；境外未收入币种目录的金额仍原样展示，不回退为账本本位币。
  String _money(String? value, String? currency, AppLocalizations l) {
    if (value == null || currency == null) return l.tigerNoData;
    if (!CurrencyCatalog.isSupported(currency)) return '$currency $value';
    return formatUserMoney(
      InvestmentDecimal.parse(value).toDouble(),
      currency,
      forceUnit: true,
    );
  }

  /// 使用本地重放的真实持仓，股票、期权、市场及多空方向分别核对；基金不在本次查询内。
  Map<String, ({String code, InvestmentDecimal quantity})> _localPositions(
    VeriFinController c,
    Account? account,
  ) {
    final result = <String, ({String code, InvestmentDecimal quantity})>{};
    if (account == null) return result;
    final portfolio = c.investmentFor(account.id),
        projection = c.investmentProjection(account.id);
    if (portfolio == null || projection == null) return result;
    for (final p in projection.positions) {
      final s = portfolio.securities.firstWhere((v) => v.id == p.securityId);
      if (s.isFund || p.quantity.units == BigInt.zero) continue;
      final key =
          '${s.market.name.toUpperCase()}:${s.option == null ? 'STK' : 'OPT'}:${s.symbol.toUpperCase().replaceAll(' ', '')}:${p.short}';
      result[key] = (
        code: s.symbol,
        quantity: p.short ? -p.quantity : p.quantity,
      );
    }
    return result;
  }

  /// 当前币种及其兄弟账户统一从同一份快照读取；切换币种本身不会发请求。
  @override
  Widget build(BuildContext context) {
    final c = VeriFinScope.of(context),
        l = AppLocalizations.of(context),
        sync = c.tigerBroker;
    if (!_current(c) || sync == null) {
      return Scaffold(
        body: SafeArea(
          child: VeriPage(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
              children: [
                VeriHeader(title: l.tigerTitle, showBack: true),
                InvestmentHint(
                  sync == null ? l.tigerStoreError : l.entryBookUnavailable,
                ),
              ],
            ),
          ),
        ),
      );
    }
    return ListenableBuilder(
      listenable: sync,
      builder: (context, _) {
        final a = _account(c), owner = a == null ? null : c.tigerOwner(a);
        final saved = owner == null ? null : sync.binding(owner),
            b = saved ?? _draft;
        final currencies = <String>{
          ...?b?.snapshot.cash.keys,
          ...?b?.snapshot.positions.map((p) => p.currency),
          if (a != null) a.currencyCode,
        }.toList()..sort();
        final currency = currencies.contains(_currency)
            ? _currency!
            : currencies.contains(a?.currencyCode)
            ? a!.currencyCode
            : currencies.contains(c.activeBook.baseCurrencyCode)
            ? c.activeBook.baseCurrencyCode
            : currencies.firstOrNull;
        final child = owner == null
            ? null
            : c.accounts
                  .where(
                    (v) =>
                        c.tigerOwner(v) == owner && v.currencyCode == currency,
                  )
                  .firstOrNull;
        final error =
            _failure ??
            (owner == null ? null : sync.error(owner)) ??
            (sync.storageFailed ? TigerFailure.storage : null);
        final busy = _working || (owner != null && sync.busy(owner));
        final muted = Theme.of(context).colorScheme.onSurfaceVariant;
        final snap = b?.snapshot;
        if (_reviewEntry != null && b != null && currency != null) {
          return _buildReview(
            c,
            sync,
            b,
            a,
            child,
            currency,
            currencies,
            busy,
            error,
          );
        }
        return Scaffold(
          body: SafeArea(
            child: VeriPage(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
                children: [
                  VeriHeader(
                    title: l.tigerTitle,
                    subtitle: a?.name ?? c.activeBook.name,
                    showBack: true,
                  ),
                  const SizedBox(height: 10),
                  InvestmentSection(
                    title: b == null ? l.tigerAuthorization : b.account.masked,
                    children: [
                      if (b == null) ...[
                        InvestmentHint(l.tigerConsent),
                        const SizedBox(height: 12),
                      ] else ...[
                        Text(
                          saved == null ? l.tigerStage : l.tigerReadOnly,
                          style: TextStyle(color: muted),
                        ),
                        const SizedBox(height: 4),
                        DetailInfoRow(
                          inline: true,
                          label: l.tigerOffline,
                          value: formatQuoteTime(
                            context,
                            snap!.at,
                            compact: true,
                            showZone: false,
                          ),
                        ),
                      ],
                      if (b == null || b.grant == null)
                        FilledButton.icon(
                          onPressed: busy || sync.storageFailed
                              ? null
                              : () => _connect(c, sync),
                          icon: const Icon(Icons.link),
                          label: Text(
                            b == null ? l.tigerConnect : l.tigerReconnect,
                          ),
                        ),
                      if (saved != null && owner != null) ...[
                        CompactSwitchRow(
                          icon: Icons.autorenew,
                          title: Text(l.marketAutomatic),
                          value: saved.automatic,
                          onChanged: busy || saved.grant == null
                              ? null
                              : (v) => _run(() => sync.automatic(owner, v)),
                        ),
                        if (saved.grant != null)
                          OutlinedButton.icon(
                            onPressed: busy ? null : () => sync.refresh(owner),
                            icon: const Icon(Icons.refresh),
                            label: Text(l.tigerRefresh),
                          ),
                      ],
                      if (a == null &&
                          c.accounts.any(
                            (v) => v.type.supportsSecurities && !v.hidden,
                          ))
                        TextButton(
                          onPressed: busy ? null : () => _pickLocal(c, sync),
                          child: Text(l.tigerLinkExisting),
                        ),
                      if (a != null && saved == null && _draft != null)
                        FilledButton(
                          onPressed: busy
                              ? null
                              : () => _run(() async {
                                  final d = _draft!;
                                  await sync.bind(
                                    widget.bookId,
                                    owner!,
                                    d.account,
                                    d.grant!,
                                    d.snapshot,
                                  );
                                  if (mounted) setState(() => _draft = null);
                                }),
                          child: Text(l.tigerConnect),
                        ),
                      if (busy) ...[Text(l.tigerWaiting)],
                      if (error != null ||
                          _message != null ||
                          saved != null && saved.grant == null)
                        InvestmentHint(
                          _message ??
                              _errorLabel(l, error ?? TigerFailure.expired),
                        ),
                      if (sync.storageFailed)
                        TextButton(
                          onPressed: busy
                              ? null
                              : () => _run(() => sync.restore(c.tigerOwners())),
                          child: Text(l.tigerStorageRetry),
                        ),
                    ],
                  ),
                  if (snap != null) ...[
                    const SizedBox(height: 12),
                    InvestmentSection(
                      title: l.tigerAssets,
                      children: [
                        Text(l.tigerNet, style: TextStyle(color: muted)),
                        Text(
                          _money(snap.net, snap.base, l),
                          style: Theme.of(context).textTheme.headlineMedium
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const Divider(),
                        for (final item in snap.cash.entries)
                          DetailInfoRow(
                            inline: true,
                            label: '${l.investCash} · ${item.key}',
                            value: _money(item.value, item.key, l),
                          ),
                      ],
                    ),
                    if (currency != null) ...[
                      const SizedBox(height: 12),
                      VeriCard(
                        child: SettingsRow(
                          key: const Key('tiger-open-review'),
                          icon: Icons.format_list_bulleted_rounded,
                          title:
                              child == null || c.investmentFor(child.id) == null
                              ? l.tigerOpeningTitle
                              : l.tigerPositions,
                          trailing: currency,
                          trailingIcon: Icons.chevron_right,
                          onTap: busy ? null : _showReview,
                        ),
                      ),
                    ],
                    if (saved != null && owner != null)
                      TextButton(
                        onPressed: busy
                            ? null
                            : () => _disconnect(c, sync, owner),
                        child: Text(l.tigerDisconnect),
                      ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  /// 构建当前币种的核对视图。[binding] 提供券商快照，[child] 对应本币种的账本账户。
  /// 顶部固定币种入口，持仓可独立滚动；期初预览保留确认按钮，数据不全时禁用。
  Widget _buildReview(
    VeriFinController c,
    TigerBrokerSync sync,
    TigerBinding binding,
    Account? anchor,
    Account? child,
    String currency,
    List<String> currencies,
    bool busy,
    TigerFailure? error,
  ) {
    final l = AppLocalizations.of(context), snap = binding.snapshot;
    final updatedAt = formatQuoteTime(
      context,
      snap.at,
      compact: true,
      showZone: false,
    );
    final opening = child == null || c.investmentFor(child.id) == null;
    final remote = snap.cash[currency];
    final local = child == null
        ? null
        : c
              .accountBalance(child)
              .toStringAsFixed(CurrencyCatalog.require(currency).minorUnit);
    final difference = remote == null || local == null
        ? null
        : InvestmentDecimal.parse(remote) - InvestmentDecimal.parse(local);
    final differenceText = difference == null
        ? l.tigerNoData
        : formatSignedUserMoney(
            difference.toDouble(),
            currency,
            forceUnit: true,
          );
    final needsParent =
        child == null && anchor != null && anchor.creditAccountId == null;
    final canOpen = opening && !needsParent && _opening(snap, currency) != null;
    final openingHint = needsParent
        ? l.tigerNeedsParent
        : !canOpen
        ? l.tigerOpeningBlocked
        : l.tigerOpeningIntro;
    // 横屏的安全区或放大的字体会使较长的解释占满页脚。空间紧张时将说明放在
    // 可滚动内容内，让确认按钮保留触摸区域，也让无法建立期初的原因可以读完。
    final size = MediaQuery.sizeOf(context);
    final scaler = MediaQuery.textScalerOf(context);
    final shortOpening =
        opening &&
        (size.height - MediaQuery.paddingOf(context).vertical <
                scaler.scale(440) ||
            (scaler.scale(16) >= 24 && size.width < scaler.scale(280)));
    final subtitle =
        '${anchor?.name ?? l.tigerTitle} · ${binding.account.masked}';
    final positions = snap.positions
        .where((p) => p.currency == currency)
        .toList();
    final rows = _positionRows(c, child, positions, l, opening: opening);
    return Scaffold(
      body: SafeArea(
        child: VeriPage(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: VeriHeader(
                  title: opening ? l.tigerOpeningTitle : l.tigerPositions,
                  subtitle: subtitle,
                  showBack: true,
                  onBack: () => _reviewEntry?.remove(),
                  actions: [
                    Tooltip(
                      message: l.tigerChooseCurrency,
                      child: FilterPill(
                        key: const Key('tiger-review-currency'),
                        label: currency,
                        showChevron: currencies.length > 1,
                        onTap: busy || currencies.length == 1
                            ? null
                            : () async {
                                final next = await showOptionSheet<String>(
                                  context: context,
                                  title: l.tigerChooseCurrency,
                                  values: currencies,
                                  selected: currency,
                                  labelOf: (v) => v,
                                );
                                if (mounted && next != null) {
                                  setState(() => _currency = next);
                                }
                              },
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  key: PageStorageKey(('tiger-review', currency)),
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                  children: [
                    if (opening)
                      TigerReviewSummary.opening(
                        updatedAt: updatedAt,
                        cash: _money(remote, currency, l),
                        positionCount: positions.length,
                        ledgerCash: child == null
                            ? null
                            : _money(local, currency, l),
                        difference: child == null ? null : differenceText,
                      )
                    else
                      TigerReviewSummary.reconciliation(
                        updatedAt: updatedAt,
                        brokerCash: _money(remote, currency, l),
                        ledgerCash: _money(local, currency, l),
                        difference: differenceText,
                      ),
                    const SizedBox(height: 20),
                    SectionTitle(title: l.investPositions),
                    const SizedBox(height: 8),
                    ...rows.expand((row) => [row, const SizedBox(height: 8)]),
                    if (!opening) InvestmentHint(l.tigerLedgerHint),
                    if (error != null) InvestmentHint(_errorLabel(l, error)),
                    if (shortOpening) InvestmentHint(openingHint),
                  ],
                ),
              ),
              if (opening)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (!shortOpening) ...[
                        InvestmentHint(openingHint),
                        const SizedBox(height: 8),
                      ],
                      FilledButton(
                        onPressed: busy || !canOpen
                            ? null
                            : () => _saveOpening(
                                c,
                                sync,
                                binding,
                                currency,
                                anchor,
                                child,
                              ),
                        child: Text(l.tigerOpening),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// 对照券商和账本的方向数量；仅一边存在也显示，点开证券可核对成本、市值与浮盈。
  /// [positions] 已按当前币种筛选。[child] 决定是否有账本可比；
  /// [opening] 仅控制单项期初默认展开，已有账户也能同时核对数量差额。
  List<Widget> _positionRows(
    VeriFinController c,
    Account? child,
    List<TigerPosition> positions,
    AppLocalizations l, {
    required bool opening,
  }) {
    final local = _localPositions(c, child);
    final rows = <Widget>[];
    final uncertain = <TigerPosition>[];
    final occurrences = <(String, String, bool?), int>{};
    for (final p in positions) {
      final currency = p.currency;
      final qty = p.quantity;
      final q = qty == null ? null : InvestmentDecimal.parse(qty);
      final comparable = q != null && p.market.isNotEmpty && p.code.isNotEmpty;
      if (!comparable) uncertain.add(p);
      final found = !comparable
          ? null
          : local.remove('${p.identity}:${q.units.isNegative}');
      final balance = found?.quantity ?? InvestmentDecimal.zero;
      // 仅在同一证券、币种和方向内给重复记录编号。刷新改变其他证券的排列时，
      // 该证券仍可沿用原来的行与展开状态。
      final identity = (currency, p.identity, q?.units.isNegative);
      final occurrence = occurrences[identity] ?? 0;
      occurrences[identity] = occurrence + 1;
      rows.add(
        TigerPositionRow(
          key: ValueKey((identity, occurrence)),
          position: p,
          occurrence: occurrence,
          initiallyExpanded: opening && positions.length == 1,
          ledgerQuantity: child != null && comparable ? balance : null,
          difference: child != null && comparable ? q - balance : null,
          averageCost: _money(
            tigerNumber(p.data['averageCost'], round: true),
            currency,
            l,
          ),
          marketValue: _money(
            tigerNumber(p.data['marketValue'], round: true),
            currency,
            l,
          ),
          unrealizedPnl: _money(
            tigerNumber(p.data['unrealizedPnl'], round: true),
            currency,
            l,
          ),
        ),
      );
    }
    for (final entry in local.entries) {
      // 若券商省略了持仓身份或数量，不能断言本地单边记录的券商数量为零。
      final unknown = uncertain.any(
        (p) =>
            (p.market.isEmpty ||
                entry.key.startsWith('${p.market.toUpperCase()}:')) &&
            entry.key.contains(':${p.kind}:') &&
            (p.code.isEmpty ||
                entry.value.code.toUpperCase().replaceAll(' ', '') ==
                    p.code.toUpperCase().replaceAll(' ', '')),
      );
      rows.add(
        VeriCard(
          child: DetailInfoRow(
            inline: true,
            label:
                '${entry.value.code} · ${unknown ? l.tigerLocalQty : l.tigerLocalOnly}',
            value:
                '${l.tigerDifference}  ${unknown ? l.tigerNoData : -entry.value.quantity}',
          ),
        ),
      );
    }
    if (rows.isEmpty) {
      rows.add(VeriCard(child: InvestmentHint(l.tigerNoPositions)));
    }
    return rows;
  }
}
