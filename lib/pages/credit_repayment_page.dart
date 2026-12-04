import 'dart:async';
import 'package:flutter/material.dart';
import '../app/common_widgets.dart';
import '../app/credit_hierarchy.dart';
import '../app/currency_math.dart';
import '../app/feedback.dart';
import '../app/ledger_math.dart';
import '../app/models.dart';
import '../app/veri_fin_controller.dart';
import '../app/veri_fin_scope.dart';
import '../l10n/app_localizations.dart';
import 'sheets.dart';
import 'transaction_detail_page.dart';

/// 父账户统一还款，各币种到账与扣款分摊一次原子保存。
class CreditRepaymentPage extends StatefulWidget {
  const CreditRepaymentPage({
    super.key,
    required Account this.account,
    this.batchId,
  }) : captureEvent = null,
       postedEntry = null;
  const CreditRepaymentPage.fromCapture({
    super.key,
    required CaptureEvent event,
    this.postedEntry,
  }) : captureEvent = event,
       account = null,
       batchId = null;

  final Account? account;
  final String? batchId;
  final CaptureEvent? captureEvent;
  final LedgerEntry? postedEntry;
  @override
  State<CreditRepaymentPage> createState() => _CreditRepaymentPageState();
}

class _CreditRepaymentPageState extends State<CreditRepaymentPage> {
  CreditRepaymentScope _scope = CreditRepaymentScope.current;
  final _amounts = <String, double>{};
  final _captureAmountsByCurrency = <String, double>{};
  final _debits = <String, double?>{};
  final _touched = <String>{};
  String _fromId = '';
  DateTime _date = DateTime.now();
  OccurredAtPrecision _timePrecision = OccurredAtPrecision.minute;
  final _note = TextEditingController();
  final _exit = EditorExitController();
  late final _batchId =
      widget.batchId ?? 'repayment-${DateTime.now().microsecondsSinceEpoch}';
  bool _initialized = false, _saving = false, _saved = false;
  String? _initial;
  Account? _target;
  String get _parentId {
    final account = _target;
    return account == null
        ? ''
        : VeriFinScope.of(context).creditAccountForAccount(account)?.id ?? '';
  }

  List<Account> _children(VeriFinController c) {
    final children = c.accountsForCreditAccount(_parentId);
    if (widget.captureEvent == null) return children;
    return children.where((a) => a.id == _target?.id && !a.hidden).toList();
  }

  List<Account> _captureTargets(VeriFinController c) {
    final parents = c.accountParents.map((parent) => parent.id).toSet();
    return c.accounts
        .where(
          (a) =>
              !a.hidden &&
              a.type.supportsCredit &&
              parents.contains(a.creditAccountId),
        )
        .toList();
  }

  List<Account> _sources(VeriFinController c) {
    final parentId = _parentId;
    return c.accounts
        .where((a) => !a.hidden && a.creditAccountId != parentId)
        .toList();
  }

  Account? _source(VeriFinController c) =>
      _sources(c).where((a) => a.id == _fromId).firstOrNull;
  List<CreditRepaymentLine> get _lines => [
    for (final e in _amounts.entries)
      CreditRepaymentLine(
        accountId: e.key,
        amount: e.value,
        sourceAmount: _debits[e.key],
        conversionSource: _touched.contains(e.key)
            ? ConversionSource.manual
            : ConversionSource.rateTable,
      ),
  ];
  String get _signature =>
      '$_scope|$_fromId|${_date.toIso8601String()}|$_timePrecision|${_note.text}|$_amounts|$_debits';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    final c = VeriFinScope.of(context);
    _target = widget.account;
    final capture = widget.captureEvent;
    _note.text = AppLocalizations.of(context).creditRepayDefaultNote;
    final posted = widget.postedEntry;
    final old = posted != null
        ? [posted]
        : c.entries
              .where(
                (e) =>
                    e.repaymentBatchId == widget.batchId &&
                    widget.batchId != null,
              )
              .toList();
    if (old.isNotEmpty) {
      if (posted != null) {
        _target = _captureTargets(
          c,
        ).where((a) => a.id == posted.toAccountId).firstOrNull;
      }
      _fromId = old.first.accountId;
      _date = old.first.occurredAt;
      _timePrecision = old.first.occurredAtPrecision;
      _note.text = old.first.note;
      for (final a in _children(c)) {
        _amounts[a.id] = 0;
      }
      for (final e in old) {
        if (!_amounts.containsKey(e.toAccountId)) continue;
        _amounts[e.toAccountId!] = e.toAccountAmount ?? e.amount;
        _debits[e.toAccountId!] = e.accountAmount ?? e.amount;
        _touched.add(e.toAccountId!);
      }
    } else if (capture != null) {
      _date = capture.receivedAt;
      if (capture.merchant.isNotEmpty) _note.text = capture.merchant;
      _matchCaptureAccounts(c, capture);
    } else {
      _date = DateTime(
        _date.year,
        _date.month,
        _date.day,
        _date.hour,
        _date.minute,
      );
      _fromId =
          _sources(
            c,
          ).where((a) => a.id == c.defaultAccountId).firstOrNull?.id ??
          _sources(c).firstOrNull?.id ??
          '';
      _prefill(c);
    }
    _resolve(c);
    _initial = _signature;
  }

  void _matchCaptureAccounts(VeriFinController c, CaptureEvent event) {
    // 规则可以同时指定两端。银行到账通知也可能只在主候选中识别出收款信用卡。
    final targetId = event.toAccountCandidateId ?? event.accountCandidateId;
    final target = _captureTargets(
      c,
    ).where((a) => a.id == targetId).firstOrNull;
    _fromId = event.accountCandidateId ?? '';
    _setCaptureTarget(c, target);
  }

  void _setCaptureTarget(VeriFinController c, Account? target) {
    final event = widget.captureEvent!;
    final previous = _target;
    if (previous != null && _amounts.containsKey(previous.id)) {
      _captureAmountsByCurrency[previous.currencyCode] = _amounts[previous.id]!;
    }
    _target = target;
    if (_source(c) == null) _fromId = '';
    _amounts.clear();
    _debits.clear();
    _touched.clear();
    if (target != null) {
      _amounts[target.id] =
          _captureAmountsByCurrency[target.currencyCode] ??
          (target.currencyCode == event.currencyCode
              ? normalizeCurrencyAmount(
                  event.parsedAmount ?? 0,
                  target.currencyCode,
                )
              : 0);
    }
    _resolve(c);
  }

  Future<void> _pickCaptureBook() async {
    final c = VeriFinScope.of(context);
    final selected = await showLedgerBookPickerSheet(
      context: context,
      selectedBook: c.activeBook,
    );
    if (!mounted || selected == null || selected.id == c.activeBook.id) return;
    final capture = widget.captureEvent!;
    final preview = c.captureEventForReview(
      capture.id,
      sourceBookId: capture.bookId,
      targetBookId: selected.id,
    );
    if (preview == null) return;
    c.switchLedgerBook(selected.id);
    setState(() => _matchCaptureAccounts(c, preview));
  }

  Future<void> _pickCaptureTarget(List<Account> targets) async {
    final c = VeriFinScope.of(context);
    final selected = await showAccountPickerSheet(
      context: context,
      title: AppLocalizations.of(context).creditRepayToAccount,
      accounts: targets,
      selectedId: _target?.id,
      balanceOf: c.accountBalance,
    );
    if (!mounted || selected == null || selected.id == _target?.id) return;
    setState(() => _setCaptureTarget(c, selected));
  }

  void _prefill(VeriFinController c) {
    _amounts.clear();
    _debits.clear();
    _touched.clear();
    for (final l in c.creditRepaymentDefaults(_parentId, _scope)) {
      _amounts[l.accountId] = l.amount;
    }
  }

  void _resolve(VeriFinController c) {
    final source = _source(c);
    for (final a in _children(c)) {
      final amount = _amounts[a.id] ?? 0;
      if (source == null) {
        _debits[a.id] = null;
        continue;
      }
      if (source.currencyCode == a.currencyCode) {
        _debits[a.id] = amount;
        continue;
      }
      if (_touched.contains(a.id)) continue;
      final capture = widget.captureEvent;
      if (capture != null &&
          capture.currencyCode == source.currencyCode &&
          capture.parsedAmount != null) {
        _debits[a.id] = normalizeCurrencyAmount(
          capture.parsedAmount!,
          source.currencyCode,
        );
        _touched.add(a.id);
        continue;
      }
      final converted = c.convertAmount(
        amount: amount,
        sourceCurrencyCode: a.currencyCode,
        targetCurrencyCode: source.currencyCode,
        date: _date,
      );
      _debits[a.id] = converted is ConvertedCurrencyAmount
          ? converted.amount
          : null;
    }
  }

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = VeriFinScope.of(context), l = AppLocalizations.of(context);
    final capture = widget.captureEvent;
    final targets = capture == null ? const <Account>[] : _captureTargets(c);
    final children = _children(c);
    final source = _source(c);
    _resolve(c);
    final missing = c.repaymentDraftMissingReferences(
      _parentId,
      _lines,
      batchId: widget.batchId,
      postedEntryId: widget.postedEntry?.id,
    );
    final canSave =
        !_saving &&
        !_saved &&
        children.isNotEmpty &&
        _amounts.values.any((v) => v > 0) &&
        (_fromId.isEmpty ||
            source != null &&
                _amounts.entries
                    .where((v) => v.value > 0)
                    .every((v) => (_debits[v.key] ?? 0) > 0));
    return UnsavedChangesGuard(
      isDirty: !_saved && _signature != _initial,
      onSave: _save,
      exitController: _exit,
      child: Scaffold(
        body: SafeArea(
          child: VeriPage(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(14, 8, 14, 28),
              children: [
                VeriHeader(
                  title: l.creditRepayTitle,
                  subtitle: capture != null
                      ? [
                          if (capture.sourceLabel.isNotEmpty)
                            capture.sourceLabel,
                          if (capture.parsedAmount != null)
                            formatUserMoney(
                              capture.parsedAmount!,
                              capture.currencyCode,
                              forceUnit: true,
                            ),
                        ].join(' · ')
                      : c.creditAccountForAccount(widget.account!)?.name ??
                            widget.account!.name,
                  showBack: true,
                  actions: [
                    if (widget.batchId != null)
                      HeaderAction(
                        icon: Icons.delete_outline,
                        tooltip: l.commonDelete,
                        onPressed: _saving
                            ? null
                            : () async {
                                final confirmed = await showConfirmDialog(
                                  context,
                                  title: l.commonDelete,
                                  message: l.creditDeleteBatch,
                                  destructive: true,
                                );
                                if (!mounted || !confirmed) return;
                                final entry = c.entries
                                    .where(
                                      (e) =>
                                          e.repaymentBatchId == widget.batchId,
                                    )
                                    .firstOrNull;
                                if (entry == null) return;
                                final success = await c.deleteEntry(entry.id);
                                if (!mounted || !success) return;
                                setState(() => _saved = true);
                                _exit.exit();
                              },
                      ),
                    SaveHeaderAction(
                      onPressed: canSave
                          ? () async {
                              if (await _save() && mounted) _exit.exit();
                            }
                          : null,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                if (widget.batchId != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Text(l.creditRepaymentEditBatch),
                  ),
                if (capture != null) ...[
                  if (widget.postedEntry == null) ...[
                    SelectField(
                      key: const Key('capture_review_book'),
                      label: l.ledgerLabel,
                      value: c.activeBook.name,
                      icon: Icons.menu_book_outlined,
                      onTap: _saving ? null : _pickCaptureBook,
                    ),
                    const SizedBox(height: 10),
                  ],
                  SelectField(
                    key: const Key('repay_to_account'),
                    label: l.creditRepayToAccount,
                    value: children.isNotEmpty
                        ? '${children.single.name} · ${children.single.currencyCode}'
                        : l.pleaseSelect,
                    icon: Icons.credit_card,
                    onTap: _saving || targets.isEmpty
                        ? null
                        : () => _pickCaptureTarget(targets),
                  ),
                  if (targets.isEmpty) Text(l.autoCaptureNoRepaymentAccount),
                ] else
                  VeriAnchoredChoice<CreditRepaymentScope>(
                    values: CreditRepaymentScope.values,
                    selected: _scope,
                    idOf: (v) => v.name,
                    labelOf: (v) => v == CreditRepaymentScope.current
                        ? l.creditRepaymentCurrent
                        : l.creditRepaymentAll,
                    onSelected: (v) {
                      if (_saving) return;
                      setState(() {
                        _scope = v;
                        _prefill(c);
                        _resolve(c);
                      });
                    },
                    semanticLabel: l.creditRepaymentScope,
                    builder: (context, open, opened) => SelectField(
                      key: const Key('repay_scope'),
                      label: l.creditRepaymentScope,
                      value: _scope == CreditRepaymentScope.current
                          ? l.creditRepaymentCurrent
                          : l.creditRepaymentAll,
                      icon: Icons.receipt_long_outlined,
                      onTap: _saving ? null : open,
                    ),
                  ),
                const SizedBox(height: 10),
                SelectField(
                  key: const Key('repay_from_account'),
                  label: l.creditRepayFromAccount,
                  value: source?.name ?? l.creditRepayNoAccountLabel,
                  icon: Icons.account_balance_wallet_outlined,
                  onTap: _saving
                      ? null
                      : () async {
                          final selected = await showAccountPickerSheet(
                            context: context,
                            title: l.creditRepayFromAccount,
                            accounts: _sources(c),
                            selectedId: _fromId,
                            balanceOf: c.accountBalance,
                            noneLabel: l.creditRepayNoAccountLabel,
                            noneHint: l.creditRepayNoAccountHint,
                          );
                          if (!mounted || selected == null) return;
                          setState(() {
                            _fromId = selected.id;
                            _touched.clear();
                            _resolve(c);
                          });
                        },
                ),
                for (final a in children) ...[
                  const SizedBox(height: 10),
                  SelectField(
                    key: Key('repay_amount_${a.currencyCode}'),
                    label: children.length == 1
                        ? l.creditRepayAmountLabel
                        : l.creditChildAmount(a.currencyCode),
                    value: formatUserMoney(_amounts[a.id] ?? 0, a.currencyCode),
                    icon: Icons.payments_outlined,
                    onTap: _saving
                        ? null
                        : () async {
                            final value = await showNumberPadSheet(
                              context,
                              title: l.creditChildAmount(a.currencyCode),
                              initialAmount: _amounts[a.id],
                              currencyCode: a.currencyCode,
                              allowZero: true,
                            );
                            if (!mounted || value == null) return;
                            setState(() {
                              _amounts[a.id] = normalizeCurrencyAmount(
                                value,
                                a.currencyCode,
                              );
                              _touched.remove(a.id);
                              _resolve(c);
                            });
                          },
                  ),
                  if (source != null &&
                      source.currencyCode != a.currencyCode &&
                      (_amounts[a.id] ?? 0) > 0)
                    SelectField(
                      key: children.length == 1
                          ? const Key('repay_from_amount')
                          : Key('repay_debit_${a.currencyCode}'),
                      label: '${l.entryTransferOutAmount} · ${a.currencyCode}',
                      value: _debits[a.id] == null
                          ? l.exchangeRateNotSet
                          : formatUserMoney(
                              _debits[a.id]!,
                              source.currencyCode,
                            ),
                      icon: Icons.currency_exchange,
                      onTap: _saving
                          ? null
                          : () async {
                              final value = await showNumberPadSheet(
                                context,
                                title: l.entryTransferOutAmount,
                                initialAmount: _debits[a.id],
                                currencyCode: source.currencyCode,
                              );
                              if (!mounted || value == null) return;
                              setState(() {
                                _debits[a.id] = normalizeCurrencyAmount(
                                  value,
                                  source.currencyCode,
                                );
                                _touched.add(a.id);
                              });
                            },
                    ),
                ],
                if (source != null)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Text(
                      '${l.creditSourceTotal}：${_amounts.entries.where((e) => e.value > 0).any((e) => _debits[e.key] == null) ? l.exchangeRateNotSet : formatUserMoney(_amounts.entries.where((e) => e.value > 0).fold<double>(0, (s, e) => s + (_debits[e.key] ?? 0)), source.currencyCode)}',
                    ),
                  ),
                if (missing.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Text(l.creditRepaymentReferenceRequired),
                  for (final e in missing)
                    Material(
                      type: MaterialType.transparency,
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          '${formatUserMoney(e.amount, e.currencyCode)} · ${l.dateMonthDay(e.occurredAt)}',
                        ),
                        subtitle: Text(l.creditFillReference),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () async {
                          await Navigator.of(context).push<void>(
                            MaterialPageRoute(
                              builder: (_) =>
                                  TransactionDetailPage(entryId: e.id),
                            ),
                          );
                          if (mounted) setState(() {});
                        },
                      ),
                    ),
                ],
                const SizedBox(height: 10),
                SelectField(
                  key: const Key('repay_date'),
                  label: l.dateLabel,
                  value: l.dateMonthDay(_date),
                  icon: Icons.event_outlined,
                  onTap: _saving
                      ? null
                      : () async {
                          final date = await showEntryDatePicker(
                            context: context,
                            initialDateTime: _date,
                          );
                          if (!mounted || date == null) return;
                          setState(() {
                            _date = date;
                            _resolve(c);
                          });
                        },
                ),
                const SizedBox(height: 10),
                SelectField(
                  key: const Key('repay_time'),
                  label: l.timeLabel,
                  value: _timePrecision == OccurredAtPrecision.date
                      ? l.commonNoneShort
                      : formatTime(_date),
                  icon: Icons.schedule_outlined,
                  onTap: _saving
                      ? null
                      : () async {
                          final time = await showEntryTimePicker(
                            context: context,
                            initialDateTime: _date,
                          );
                          if (!mounted || time == null) return;
                          setState(() {
                            _date = time;
                            _timePrecision = OccurredAtPrecision.minute;
                            _resolve(c);
                          });
                        },
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _note,
                  enabled: !_saving,
                  decoration: InputDecoration(labelText: l.commonNote),
                  onChanged: (_) => setState(() {}),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<bool> _save() async {
    if (_saved) return true;
    if (_saving) return false;
    final c = VeriFinScope.of(context), l = AppLocalizations.of(context);
    if (c
        .repaymentDraftMissingReferences(
          _parentId,
          _lines,
          batchId: widget.batchId,
          postedEntryId: widget.postedEntry?.id,
        )
        .isNotEmpty) {
      unawaited(
        VeriFeedbackHost.of(context).showMessage(
          message: l.creditRepaymentReferenceRequired,
          tone: VeriFeedbackTone.warning,
          duration: VeriFeedbackDuration.long,
        ),
      );
      return false;
    }
    setState(() => _saving = true);
    final result = await c.recordCreditRepaymentBatch(
      batchId: _batchId,
      parentId: _parentId,
      lines: _lines,
      occurredAt: _date,
      occurredAtPrecision: _timePrecision,
      fromAccountId: _fromId,
      note: _note.text,
      replace: widget.batchId != null,
      captureEvent: widget.captureEvent,
      postedEntry: widget.postedEntry,
    );
    if (!mounted) return result.isSuccess;
    setState(() {
      _saving = false;
      _saved = result.isSuccess;
    });
    if (result is EntrySaveValidationFailure) {
      unawaited(
        VeriFeedbackHost.of(context).showMessage(
          message: l.entrySaveValidationFailed,
          tone: VeriFeedbackTone.warning,
        ),
      );
    }
    if (result.isSuccess) {
      unawaited(
        VeriFeedbackHost.of(context).showMessage(
          message: l.creditRepaySuccess,
          tone: VeriFeedbackTone.success,
        ),
      );
    }
    return result.isSuccess;
  }
}
