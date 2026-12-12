import 'dart:async';

import 'package:flutter/material.dart';

import '../app/app_theme.dart';
import '../app/common_widgets.dart';
import '../app/currency_catalog.dart';
import '../app/currency_math.dart';
import '../app/icon_catalog.dart';
import '../app/entry_sheets.dart';
import '../app/feedback.dart';
import '../app/ledger_math.dart';
import '../app/models.dart';
import '../app/net_security.dart';
import '../app/veri_fin_controller.dart';
import '../app/veri_fin_scope.dart';
import '../l10n/app_localizations.dart';
import 'account_icon_picker.dart';

/// 交易与还款共用的日期选择；只改日历日，保留已有时间和精度。
/// 可选字段传入 [onClear]，点击清除后关闭弹窗并通知调用方；取消仍返回 null。
Future<DateTime?> showEntryDatePicker({
  required BuildContext context,
  required DateTime initialDateTime,
  VoidCallback? onClear,
}) async {
  final date = await showDatePicker(
    context: context,
    initialDate: initialDateTime,
    firstDate: DateTime(2020),
    lastDate: DateTime(2100),
    builder: onClear == null
        ? null
        : (context, child) => _entryPickerClearAction(
            context: context,
            child: child!,
            onClear: onClear,
          ),
  );
  if (date == null) return null;
  return DateTime(
    date.year,
    date.month,
    date.day,
    initialDateTime.hour,
    initialDateTime.minute,
    initialDateTime.second,
    initialDateTime.millisecond,
    initialDateTime.microsecond,
  );
}

/// 交易与还款共用的时间选择；确认后精确到分钟，取消不改草稿。
/// [onClear] 由调用方负责降为日期精度，和取消的 null 结果分开处理。
Future<DateTime?> showEntryTimePicker({
  required BuildContext context,
  required DateTime initialDateTime,
  VoidCallback? onClear,
}) async {
  final time = await showTimeOfDayPicker(
    context: context,
    initialTime: TimeOfDay.fromDateTime(initialDateTime),
    onClear: onClear,
  );
  if (time == null) return null;
  return DateTime(
    initialDateTime.year,
    initialDateTime.month,
    initialDateTime.day,
    time.hour,
    time.minute,
  );
}

/// 选择独立的本地时分。[context] 提供主题和语言，[initialTime] 是当前值，
/// [helpText] 可指定弹窗标题。确认返回时分，取消返回 null；[onClear] 非空时另外
/// 显示清除操作，由调用方处理恢复逻辑，[clearLabel] 可为该操作指定本地化名称。
Future<TimeOfDay?> showTimeOfDayPicker({
  required BuildContext context,
  required TimeOfDay initialTime,
  String? helpText,
  VoidCallback? onClear,
  String? clearLabel,
}) => showTimePicker(
  context: context,
  initialTime: initialTime,
  helpText: helpText,
  builder: onClear == null
      ? null
      : (context, child) => _entryPickerClearAction(
          context: context,
          child: child!,
          onClear: onClear,
          clearLabel: clearLabel,
        ),
);

/// 局部扩展系统选择器的取消区，保留原生日历、表盘、输入校验和模式切换。
/// 系统未提供额外 action 插槽；使用公开按钮主题组合清除按钮与原取消内容，
/// 子按钮保留独立语义与焦点，窄屏/大字时允许换行，不按弹窗坐标覆盖控件。
/// [context] 和 [child] 来自原弹窗；[onClear] 在退出后执行，[clearLabel] 为空用通用文案。
Widget _entryPickerClearAction({
  required BuildContext context,
  required Widget child,
  required VoidCallback onClear,
  String? clearLabel,
}) {
  final theme = Theme.of(context);
  ButtonStyle withClear(ButtonStyle? original) {
    final style = original ?? const ButtonStyle();
    return style.copyWith(
      backgroundBuilder: (context, states, cancel) => Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        children: [
          TextButton(
            key: const Key('entry_picker_clear'),
            style: style.merge(
              TextButton.styleFrom(
                foregroundColor: veriSemantic(context, veriExpense),
              ),
            ),
            onPressed: () {
              Navigator.of(context).pop();
              onClear();
            },
            child: Text(clearLabel ?? AppLocalizations.of(context).commonClear),
          ),
          ?cancel,
        ],
      ),
    );
  }

  return Theme(
    data: theme.copyWith(
      datePickerTheme: theme.datePickerTheme.copyWith(
        cancelButtonStyle: withClear(theme.datePickerTheme.cancelButtonStyle),
      ),
      timePickerTheme: theme.timePickerTheme.copyWith(
        cancelButtonStyle: withClear(theme.timePickerTheme.cancelButtonStyle),
      ),
    ),
    child: child,
  );
}

/// 统一底部弹层外壳；[enableDrag] 控制下拉关闭，异步提交表单可关闭以防绕过返回保护。
Future<T?> _showVeriModalSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool? showDragHandle,
  bool isScrollControlled = false,
  bool enableDrag = true,
  Color? backgroundColor,
  ShapeBorder? shape,
}) => showModalBottomSheet<T>(
  context: context,
  // 拖拽把手在内容内部渲染（见下方 Column），与弹层表面成一体。
  showDragHandle: false,
  isScrollControlled: isScrollControlled,
  enableDrag: enableDrag,
  backgroundColor: backgroundColor,
  shape: shape,
  builder: (context) => Material(
    // 底部弹窗只圆顶部两个角，左下/右下保持直角，避免方块机上观感怪异。
    borderRadius: BorderRadius.vertical(top: Radius.circular(veriRadiusXl)),
    clipBehavior: Clip.antiAlias,
    color: backgroundColor,
    child: Stack(
      alignment: Alignment.topCenter,
      children: <Widget>[
        Padding(
          padding: EdgeInsets.only(
            top: showDragHandle == true ? _VeriSheetDragHandle.height : 0,
          ),
          child: builder(context),
        ),
        if (showDragHandle == true)
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: _VeriSheetDragHandle(),
          ),
      ],
    ),
  ),
);

/// 为需要自定义内容的页面提供统一底部弹层外壳。
///
/// [builder] 只负责业务内容；实色表面、顶部圆角和拖拽把手由这里统一处理。简单
/// 单选仍应优先使用 [showOptionSheet]，不要为了一个选项列表自行拼内容。
Future<T?> showVeriContentSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool isScrollControlled = false,
}) {
  return _showVeriModalSheet<T>(
    context: context,
    showDragHandle: true,
    isScrollControlled: isScrollControlled,
    backgroundColor: Theme.of(context).colorScheme.surface,
    builder: builder,
  );
}

/// 展示单条外部来源证据，供交易详情解释某个字段为何采用当前值。
///
/// [context] 提供语言与主题，[record] 是已存入交易的来源快照，[title] 指明用户
/// 正在核对的字段；此弹层完全只读，不会触发核准或账目修改。
Future<void> showEntrySourceEvidenceSheet({
  required BuildContext context,
  required EntrySourceRecord record,
  required String title,
}) async {
  await showVeriContentSheet<void>(
    context: context,
    builder: (sheetContext) {
      final l10n = AppLocalizations.of(sheetContext);
      return SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(title, style: Theme.of(sheetContext).textTheme.titleLarge),
              const SizedBox(height: 12),
              DetailInfoRow(
                label: l10n.sourceEvidenceSourceId,
                value: record.sourceId,
              ),
              if (record.sourceTransactionId.isNotEmpty)
                DetailInfoRow(
                  label: l10n.sourceEvidenceTransactionId,
                  value: record.sourceTransactionId,
                ),
              DetailInfoRow(
                label: l10n.sourceEvidenceTransactionDate,
                value: formatEntryStamp(
                  record.transactionDate,
                  precision: record.transactionDatePrecision,
                ),
              ),
              if (record.postedDate != null)
                DetailInfoRow(
                  label: l10n.sourceEvidencePostingDate,
                  value: formatEntryStamp(
                    record.postedDate!,
                    precision: OccurredAtPrecision.date,
                  ),
                ),
              DetailInfoRow(
                label: l10n.sourceEvidenceAmount,
                value: formatUserMoney(record.amount, record.currencyCode),
              ),
              if (record.merchant.isNotEmpty)
                DetailInfoRow(
                  label: l10n.sourceEvidenceMerchant,
                  value: record.merchant,
                ),
            ],
          ),
        ),
      );
    },
  );
}

/// 底部弹窗内嵌的拖拽把手：与内容连成一体。
class _VeriSheetDragHandle extends StatelessWidget {
  const _VeriSheetDragHandle();

  /// 把手占用的垂直高度（含上下留白），内容区据此在顶部让位。
  static const double height = 24;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onSurfaceVariant;
    return SizedBox(
      height: height,
      child: Center(
        child: Container(
          width: 32,
          height: 4,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ),
    );
  }
}

/// 若 [url] 会以明文 http 把凭证发往公网主机，弹确认对话框让用户知情后再继续；
/// 非风险地址（https / 本机 / 内网）直接返回 true。用户取消返回 false。
Future<bool> confirmCleartextIfRisky(BuildContext context, String url) async {
  if (!isCleartextCredentialRisk(url)) return true;
  final l10n = AppLocalizations.of(context);
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.cleartextWarnTitle),
      content: Text(l10n.cleartextWarnBody),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.commonCancel),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(l10n.cleartextWarnContinue),
        ),
      ],
    ),
  );
  return confirmed == true;
}

/// 选择复核记账的目标账本，仅返回选择，不写交易或切换全局账本。
/// [context] 提供主题和语言；[selectedBook] 表示当前选择，取消返回 null。
/// 账本数量动态变化，因此复用通用列表选择器，而不是静态枚举菜单。
Future<LedgerBook?> showLedgerBookPickerSheet({
  required BuildContext context,
  required LedgerBook selectedBook,
}) => showOptionSheet<LedgerBook>(
  context: context,
  title: AppLocalizations.of(context).ledgerLabel,
  values: VeriFinScope.of(context).ledgerBooks,
  selected: selectedBook,
  labelOf: (book) => book.name,
);

/// 选择自动采集退款要关联的原消费。只返回选择，不写入交易。
Future<LedgerEntry?> showRefundExpensePickerSheet({
  required BuildContext context,
  required List<LedgerEntry> candidates,
  required List<Account> accounts,
  required List<Category> categories,
  required String baseCurrencyCode,
}) {
  final l10n = AppLocalizations.of(context);
  final controller = VeriFinScope.of(context);
  final bookId = candidates.firstOrNull?.bookId;
  final settledRefundAmounts =
      bookId == null || bookId == controller.activeBook.id
      ? controller.settledRefundAmounts
      : settledRefundAmountsByExpense(controller.entriesForBook(bookId));
  return _showVeriModalSheet<LedgerEntry>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(veriRadiusLg)),
    ),
    builder: (context) {
      final maxHeight = MediaQuery.sizeOf(context).height * 0.78;
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxHeight),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l10n.autoCaptureSelectRefundExpenseTitle,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.autoCaptureSelectRefundExpenseHint,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 12),
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: candidates.length,
                    separatorBuilder: (_, _) => Divider(
                      indent: 19,
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: 0.06),
                    ),
                    itemBuilder: (context, index) {
                      final entry = candidates[index];
                      return TransactionTile(
                        entry,
                        settledRefundAmount: settledRefundAmounts[entry.id],
                        key: ValueKey<String>(
                          'capture_refund_candidate_${entry.id}',
                        ),
                        accounts: accounts,
                        categories: categories,
                        showDate: true,
                        baseCurrencyCode: baseCurrencyCode,
                        onTap: () => Navigator.of(context).pop(entry),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

/// 通用单选底部弹窗。[sectionOf] 非空时按其返回的分区标题给选项加小标题分组
/// （相邻同分区归为一组、分区变化处插入小标题），供筛选场景把「快捷项」与
/// 「具体项」分区展示（如标签筛选的「快捷筛选 / 标签」两组）。
Future<T?> showOptionSheet<T>({
  required BuildContext context,
  required String title,
  required List<T> values,
  required T selected,
  required String Function(T value) labelOf,
  bool showSelectedMarker = true,
  String Function(T value)? sectionOf,
}) {
  return _showVeriModalSheet<T>(
    context: context,
    showDragHandle: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(veriRadiusLg)),
    ),
    builder: (context) {
      final maxHeight = MediaQuery.sizeOf(context).height * 0.72;
      final headerColor = Theme.of(context).colorScheme.onSurfaceVariant;
      final children = <Widget>[];
      String? currentSection;
      for (final value in values) {
        if (sectionOf != null) {
          final section = sectionOf(value);
          if (section != currentSection) {
            currentSection = section;
            children.add(
              Padding(
                padding: EdgeInsets.only(
                  left: 10,
                  right: 10,
                  top: children.isEmpty ? 2 : 12,
                  bottom: 4,
                ),
                child: Text(
                  section,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: headerColor,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.4,
                  ),
                ),
              ),
            );
          }
        }
        children.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Material(
              color: showSelectedMarker && value == selected
                  ? veriRoyal.withValues(alpha: 0.12)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(veriRadiusSm),
              child: ListTile(
                minTileHeight: 44,
                dense: true,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(veriRadiusSm),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                title: Text(
                  labelOf(value),
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: showSelectedMarker && value == selected
                        ? FontWeight.w800
                        : FontWeight.w600,
                  ),
                ),
                trailing: showSelectedMarker && value == selected
                    ? const Icon(Icons.check, color: veriRoyal, size: 18)
                    : null,
                onTap: () => Navigator.of(context).pop(value),
              ),
            ),
          ),
        );
      }
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxHeight),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                Flexible(child: ListView(shrinkWrap: true, children: children)),
              ],
            ),
          ),
        ),
      );
    },
  );
}

/// 可搜索的离线 ISO 4217 法定货币选择器。列表按常用币种、调用方提供的
/// [preferredCodes] 与代码顺序排列；取消返回 null。
Future<CurrencyDefinition?> showCurrencyPickerSheet({
  required BuildContext context,
  required String title,
  String? selectedCode,
  Iterable<String> preferredCodes = const <String>[],
  Iterable<String> excludedCodes = const <String>[],
}) {
  return _showVeriModalSheet<CurrencyDefinition>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(veriRadiusLg)),
    ),
    builder: (context) => _CurrencyPickerSheet(
      title: title,
      selectedCode: selectedCode?.toUpperCase(),
      preferredCodes: preferredCodes
          .map((code) => code.toUpperCase())
          .toSet()
          .toList(),
      excludedCodes: excludedCodes.map((code) => code.toUpperCase()).toSet(),
    ),
  );
}

class _CurrencyPickerSheet extends StatefulWidget {
  const _CurrencyPickerSheet({
    required this.title,
    required this.selectedCode,
    required this.preferredCodes,
    required this.excludedCodes,
  });

  final String title;
  final String? selectedCode;
  final List<String> preferredCodes;
  final Set<String> excludedCodes;

  @override
  State<_CurrencyPickerSheet> createState() => _CurrencyPickerSheetState();
}

class _CurrencyPickerSheetState extends State<_CurrencyPickerSheet> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<CurrencyDefinition> get _currencies {
    final result = CurrencyCatalog.search(
      _query,
    ).where((item) => !widget.excludedCodes.contains(item.code)).toList();
    if (_query.trim().isNotEmpty || widget.preferredCodes.isEmpty) {
      return result;
    }
    final preferredRank = <String, int>{
      for (final item in widget.preferredCodes.indexed) item.$2: item.$1,
    };
    result.sort((a, b) {
      final aRank = preferredRank[a.code];
      final bRank = preferredRank[b.code];
      if (aRank != null || bRank != null) {
        return (aRank ?? preferredRank.length).compareTo(
          bRank ?? preferredRank.length,
        );
      }
      final aCommon = CurrencyCatalog.commonCodes.indexOf(a.code);
      final bCommon = CurrencyCatalog.commonCodes.indexOf(b.code);
      if (aCommon != -1 || bCommon != -1) {
        return (aCommon == -1 ? CurrencyCatalog.commonCodes.length : aCommon)
            .compareTo(
              bCommon == -1 ? CurrencyCatalog.commonCodes.length : bCommon,
            );
      }
      return a.code.compareTo(b.code);
    });
    return result;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final localeName = Localizations.localeOf(context).toLanguageTag();
    final currencies = _currencies;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          14,
          14,
          14,
          16 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.76,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                widget.title,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 10),
              TextField(
                key: const Key('currency_search_field'),
                controller: _searchController,
                autofocus: false,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: l10n.currencySearchHint,
                  suffixIcon: _query.isEmpty
                      ? null
                      : IconButton(
                          tooltip: l10n.commonClear,
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _query = '');
                          },
                          icon: const Icon(Icons.close),
                        ),
                ),
                onChanged: (value) => setState(() => _query = value),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: currencies.isEmpty
                    ? EmptyState(
                        icon: Icons.search_off,
                        title: l10n.currencySearchEmpty,
                        description: l10n.currencySearchEmptyDesc,
                      )
                    : ListView.separated(
                        itemCount: currencies.length,
                        separatorBuilder: (_, _) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final currency = currencies[index];
                          final selected = currency.code == widget.selectedCode;
                          return ListTile(
                            key: Key('currency_option_${currency.code}'),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 8,
                            ),
                            leading: SizedBox(
                              width: 48,
                              child: Text(
                                currency.code,
                                style: Theme.of(context).textTheme.titleSmall
                                    ?.copyWith(fontWeight: FontWeight.w800),
                              ),
                            ),
                            title: Text(currency.nameForLocale(localeName)),
                            subtitle: Text(
                              l10n.currencyPickerMeta(
                                currency.symbol,
                                currency.minorUnit,
                              ),
                            ),
                            trailing: selected
                                ? const Icon(
                                    Icons.check_circle,
                                    color: veriRoyal,
                                  )
                                : null,
                            onTap: () => Navigator.of(context).pop(currency),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 新建账本表单，同时收集名称、本位币和录入类型。
/// [initialCurrencyCode] 为初始本位币；[onSave] 可等待 Controller 保存，
/// 返回 false 时保留草稿和弹层，未提供时仅返回草稿供旧调用方使用。
Future<({String name, String currencyCode, LedgerBookType bookType})?>
showLedgerBookEditorSheet({
  required BuildContext context,
  required String initialCurrencyCode,
  Future<bool> Function(
    ({String name, String currencyCode, LedgerBookType bookType}) draft,
  )?
  onSave,
}) {
  return _showVeriModalSheet<
    ({String name, String currencyCode, LedgerBookType bookType})
  >(
    context: context,
    // 下拉关闭会绕过 PopScope；异步提交表单改用返回或遮罩取消。
    showDragHandle: false,
    enableDrag: false,
    isScrollControlled: true,
    builder: (context) => _LedgerBookEditorSheet(
      initialCurrencyCode: initialCurrencyCode,
      onSave: onSave,
    ),
  );
}

class _LedgerBookEditorSheet extends StatefulWidget {
  const _LedgerBookEditorSheet({
    required this.initialCurrencyCode,
    this.onSave,
  });

  final String initialCurrencyCode;
  final Future<bool> Function(
    ({String name, String currencyCode, LedgerBookType bookType}) draft,
  )?
  onSave;

  @override
  /// 创建独立草稿状态，退出弹层时未提交输入自然丢弃。
  State<_LedgerBookEditorSheet> createState() => _LedgerBookEditorSheetState();
}

class _LedgerBookEditorSheetState extends State<_LedgerBookEditorSheet> {
  final TextEditingController _nameController = TextEditingController();
  late String _currencyCode = widget.initialCurrencyCode;
  LedgerBookType _bookType = LedgerBookType.normal;
  bool _saving = false;

  /// 监听名称变化，以便在输入为空时禁用保存。
  @override
  void initState() {
    super.initState();
    _nameController.addListener(_handleChanged);
  }

  /// 释放当前弹层拥有的名称控制器，不保留隐式跨会话草稿。
  @override
  void dispose() {
    _nameController
      ..removeListener(_handleChanged)
      ..dispose();
    super.dispose();
  }

  /// 名称编辑只刷新保存按钮，不提交任何账本资料。
  void _handleChanged() => setState(() {});

  /// 提交本地草稿；保存失败仍保留全部输入，避免关闭弹层后无法重试。
  Future<void> _save() async {
    if (_saving || _nameController.text.trim().isEmpty) return;
    final draft = (
      name: _nameController.text.trim(),
      currencyCode: _currencyCode,
      bookType: _bookType,
    );
    final save = widget.onSave;
    if (save != null) {
      setState(() => _saving = true);
      final saved = await save(draft);
      if (!mounted) return;
      setState(() => _saving = false);
      if (!saved) return;
    }
    if (!mounted) return;
    Navigator.of(context).pop(draft);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final currency = CurrencyCatalog.require(_currencyCode);
    return PopScope(
      canPop: !_saving,
      child: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              14,
              14,
              14,
              16 + MediaQuery.viewInsetsOf(context).bottom,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l10n.bookAdd,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  key: const Key('ledger_book_name_field'),
                  controller: _nameController,
                  enabled: !_saving,
                  autofocus: true,
                  decoration: InputDecoration(labelText: l10n.bookNameLabel),
                ),
                const SizedBox(height: 10),
                _LedgerBookTypeField(
                  value: _bookType,
                  onChanged: _saving
                      ? null
                      : (value) => setState(() => _bookType = value),
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.ledgerBookTypeHelp,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 10),
                SelectField(
                  label: l10n.ledgerBaseCurrency,
                  value:
                      '${currency.code} · ${currency.nameForLocale(Localizations.localeOf(context).toLanguageTag())}',
                  icon: Icons.currency_exchange,
                  onTap: _saving ? null : _pickCurrency,
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.ledgerBaseCurrencyDesc,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.55),
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    key: const Key('ledger_book_save_button'),
                    onPressed: _saving || _nameController.text.trim().isEmpty
                        ? null
                        : _save,
                    child: Text(l10n.commonConfirm),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// 打开本位币选择器，只修改当前草稿；[mounted] 检查防止异步返回后访问失效页面。
  Future<void> _pickCurrency() async {
    final selected = await showCurrencyPickerSheet(
      context: context,
      title: AppLocalizations.of(context).selectBaseCurrency,
      selectedCode: _currencyCode,
    );
    if (selected != null && mounted) {
      setState(() => _currencyCode = selected.code);
    }
  }
}

/// 修改账本类型的统一编辑弹层。[initialType] 为已保存值，
/// [onSave] 负责真正落库；保存失败保留选择，取消返回 null。
Future<LedgerBookType?> showLedgerBookTypeEditorSheet({
  required BuildContext context,
  required LedgerBookType initialType,
  required Future<bool> Function(LedgerBookType value) onSave,
}) => _showVeriModalSheet<LedgerBookType>(
  context: context,
  showDragHandle: false,
  enableDrag: false,
  builder: (context) =>
      _LedgerBookTypeEditorSheet(initialType: initialType, onSave: onSave),
);

class _LedgerBookTypeEditorSheet extends StatefulWidget {
  const _LedgerBookTypeEditorSheet({
    required this.initialType,
    required this.onSave,
  });
  final LedgerBookType initialType;
  final Future<bool> Function(LedgerBookType value) onSave;

  @override
  /// 每次编辑使用已保存类型作为草稿起点，不在选择时落库。
  State<_LedgerBookTypeEditorSheet> createState() =>
      _LedgerBookTypeEditorSheetState();
}

class _LedgerBookTypeEditorSheetState
    extends State<_LedgerBookTypeEditorSheet> {
  late LedgerBookType _value = widget.initialType;
  bool _saving = false;

  /// 等待类型落库，只有成功才关闭；父页面提供统一错误反馈。
  Future<void> _save() async {
    if (_saving) return;
    setState(() => _saving = true);
    final saved = await widget.onSave(_value);
    if (!mounted) return;
    setState(() => _saving = false);
    if (saved) Navigator.of(context).pop(_value);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return PopScope(
      canPop: !_saving,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.ledgerBookType,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              _LedgerBookTypeField(
                value: _value,
                onChanged: _saving
                    ? null
                    : (value) => setState(() => _value = value),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.ledgerBookTypeHelp,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  key: const Key('ledger_book_type_save'),
                  onPressed: _saving ? null : _save,
                  child: Text(l10n.commonSave),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 两处账本编辑共用的短单选字段，只改变调用方草稿，不直接访问持久化。
class _LedgerBookTypeField extends StatelessWidget {
  const _LedgerBookTypeField({required this.value, required this.onChanged});
  final LedgerBookType value;
  final ValueChanged<LedgerBookType>? onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return VeriAnchoredChoice<LedgerBookType>(
      values: LedgerBookType.values,
      selected: value,
      idOf: (value) => 'ledger_book_type_${value.name}',
      labelOf: (value) => value.label(l10n),
      semanticLabel: l10n.ledgerBookType,
      onSelected: (value) => onChanged?.call(value),
      builder: (context, openMenu, menuOpen) => SelectField(
        key: const Key('ledger_book_type_field'),
        label: l10n.ledgerBookType,
        value: value.label(l10n),
        icon: Icons.book_outlined,
        onTap: onChanged == null ? null : openMenu,
      ),
    );
  }
}

enum _LegacyCurrencyAction { confirmCurrent, chooseAnother }

/// 旧单币种账本的一次性确认流程。返回 true 表示账本已完成确认；取消或失败返回 false。
Future<bool> confirmLegacyLedgerCurrency({
  required BuildContext context,
  required LedgerBook book,
}) async {
  if (book.currencySetupStatus == CurrencySetupStatus.confirmed) return true;
  final l10n = AppLocalizations.of(context);
  final action = await showOptionSheet<_LegacyCurrencyAction>(
    context: context,
    title: l10n.legacyCurrencySetupTitle,
    values: _LegacyCurrencyAction.values,
    selected: _LegacyCurrencyAction.confirmCurrent,
    showSelectedMarker: false,
    labelOf: (value) => switch (value) {
      _LegacyCurrencyAction.confirmCurrent => l10n.legacyCurrencyConfirmCurrent(
        book.baseCurrencyCode,
      ),
      _LegacyCurrencyAction.chooseAnother => l10n.legacyCurrencyChooseAnother,
    },
  );
  if (!context.mounted || action == null) return false;

  var code = book.baseCurrencyCode;
  if (action == _LegacyCurrencyAction.chooseAnother) {
    final selected = await showCurrencyPickerSheet(
      context: context,
      title: l10n.selectBaseCurrency,
      selectedCode: code,
    );
    if (!context.mounted || selected == null) return false;
    code = selected.code;
  }

  final controller = VeriFinScope.of(context);
  final impact = controller.currencyReinterpretImpact(book.id);
  final confirmed = await showConfirmDialog(
    context,
    title: l10n.legacyCurrencyConfirmTitle(code),
    message: l10n.legacyCurrencyConfirmMessage(
      impact.accounts,
      impact.entries,
      impact.recurringRules,
      impact.budgetSettings,
      code,
    ),
    confirmLabel: l10n.legacyCurrencyApply,
  );
  if (!context.mounted || !confirmed) return false;
  final saved = await controller.reinterpretLegacyLedgerBookCurrency(
    book.id,
    code,
  );
  if (!context.mounted) return saved;
  unawaited(
    VeriFeedbackHost.of(context).showMessage(
      message: saved ? l10n.legacyCurrencySaved(code) : l10n.saveFailed,
      tone: saved ? VeriFeedbackTone.success : VeriFeedbackTone.error,
      duration: saved
          ? VeriFeedbackDuration.standard
          : VeriFeedbackDuration.long,
      priority: saved ? VeriFeedbackPriority.normal : VeriFeedbackPriority.high,
      dedupeKey: saved ? null : 'legacy-currency-save',
    ),
  );
  return saved;
}

enum _BudgetOverrideAction { edit, clear }

/// 总预算的单期覆盖入口。默认值在预算设置页管理；此处只修改或清除所选键月的
/// 覆盖值。自然月显示「本月」，自定义预算周期显示「本期」。
Future<void> showMonthlyBudgetOverrideSheet({
  required BuildContext context,
  required DateTime month,
}) async {
  final controller = VeriFinScope.of(context);
  await _showBudgetOverrideSheet(
    context: context,
    month: month,
    subject: AppLocalizations.of(context).budgetTitle,
    isOverride: controller.monthlyBudgetIsOverride(month),
    defaultBudget: controller.defaultMonthlyBudget,
    currentBudget: controller.monthlyBudget(month),
    setOverride: (amount) => controller.setMonthlyBudget(month, amount),
    clearOverride: () => controller.clearMonthlyBudgetOverride(month),
  );
}

/// 总预算与分类预算共用的单期覆盖流程，统一动作菜单、周期文案和数字键盘。
Future<void> _showBudgetOverrideSheet({
  required BuildContext context,
  required DateTime month,
  required String subject,
  required bool isOverride,
  required double defaultBudget,
  required double currentBudget,
  required ValueChanged<double> setOverride,
  required VoidCallback clearOverride,
}) async {
  final controller = VeriFinScope.of(context);
  final l10n = AppLocalizations.of(context);
  final customPeriod = controller.budgetCycleIsCustom;
  final scope = customPeriod
      ? l10n.budgetOverrideScopePeriod
      : l10n.budgetOverrideScopeMonth;
  final window = controller.budgetWindow(month);
  final periodLabel = customPeriod
      ? l10n.budgetCycleRange(window.start, window.end)
      : l10n.yearMonth(month);
  final actions = <_BudgetOverrideAction>[
    _BudgetOverrideAction.edit,
    if (isOverride) _BudgetOverrideAction.clear,
  ];

  final action = await showOptionSheet<_BudgetOverrideAction>(
    context: context,
    title: l10n.budgetOverrideSheetTitle(subject, periodLabel),
    values: actions,
    selected: _BudgetOverrideAction.edit,
    showSelectedMarker: false,
    labelOf: (value) => switch (value) {
      _BudgetOverrideAction.edit =>
        isOverride
            ? l10n.budgetOverrideAdjustAmount(scope)
            : l10n.budgetOverrideSetAmount(scope),
      _BudgetOverrideAction.clear =>
        defaultBudget > 0
            ? l10n.budgetOverrideRestore(formatAmount(defaultBudget))
            : l10n.budgetOverrideClear(scope),
    },
  );
  if (!context.mounted || action == null) {
    return;
  }
  if (action == _BudgetOverrideAction.clear) {
    clearOverride();
    return;
  }

  final amount = await showNumberPadSheet(
    context,
    title: l10n.budgetOverrideAmountTitle(scope),
    initialAmount: currentBudget > 0 ? currentBudget : null,
    allowZero: true,
    currencyCode: VeriFinScope.of(context).activeBook.baseCurrencyCode,
  );
  if (amount != null && context.mounted) {
    setOverride(amount);
  }
}

/// 数字键盘弹窗:统一的金额输入入口(四则算式 + 结果预览)。触感偏好由内部从
/// [VeriFinScope] 取,调用方不用手传。返回所输金额;取消返回 null。
/// [allowNegative] 允许负数,[allowZero] 允许 0(如清除预算 / 手续费)。
Future<double?> showNumberPadSheet(
  BuildContext context, {
  required String title,
  double? initialAmount,
  bool allowNegative = false,
  bool allowZero = false,
  double? maxAmount,
  int? maxFractionDigits,
  String? currencyCode,
  bool showTitle = true,
}) {
  final hapticsEnabled = VeriFinScope.of(context).hapticsEnabled;
  final resolvedFractionDigits =
      maxFractionDigits ??
      (currencyCode == null
          ? 2
          : CurrencyCatalog.require(currencyCode).minorUnit);
  return _showVeriModalSheet<double>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (_) => NumberPadSheet(
      title: title,
      initialAmount: initialAmount,
      allowNegative: allowNegative,
      allowZero: allowZero,
      hapticsEnabled: hapticsEnabled,
      maxAmount: maxAmount,
      maxFractionDigits: resolvedFractionDigits,
      currencyCode: currencyCode,
      layout: VeriFinScope.of(context).numberPadLayout,
      showTitle: showTitle,
    ),
  );
}

/// 多级分类选择弹窗:统一的分类选择入口(带图标、可折叠父子层级)。返回所选分类
/// id;取消返回 null。[allLabel] 非空时顶部加「全部」项(筛选用)→ 返回
/// [categoryPickerAll];[topLevelLabel] 非空时加「移到顶级」→ 返回
/// [categoryPickerTopLevel]。[categories] 由调用方按类型过滤后传入(筛选场景可传全部)。
Future<String?> showCategoryPickerSheet(
  BuildContext context, {
  required List<Category> categories,
  required String selectedId,
  String? title,
  String? topLevelLabel,
  String? allLabel,
}) {
  return _showVeriModalSheet<String>(
    context: context,
    showDragHandle: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(veriRadiusLg)),
    ),
    builder: (_) => CategoryPickerSheet(
      categories: categories,
      selectedId: selectedId,
      title: title,
      topLevelLabel: topLevelLabel,
      allLabel: allLabel,
    ),
  );
}

/// 选「全部账户」（筛选场景）时返回的哨兵 [Account]，其 id 为 [accountPickerAllId]。
const String accountPickerAllId = '__account_picker_all__';

/// 仅选择器返回的父账户哨兵，记账页必须先解析真实币种子账户。
const String creditParentPickerPrefix = '__credit_parent__:';
const Account _accountPickerAllSentinel = Account(
  id: accountPickerAllId,
  bookId: '',
  name: '',
  type: AccountType.cash,
  groupId: null,
  initialBalance: 0,
  iconCode: 'wallet',
  note: '',
  includeInAssets: false,
  hidden: false,
);

/// 账户选择弹窗:与资产页账户列表一致,展示账户图标、名称(含卡号后四位)和余额,并
/// **按当前资产视图模式分区**（类型视图→按账户类型；分组视图→按用户分组+未分组），
/// 分区顺序与区内账户顺序都与资产页一致。返回所选账户；用户取消返回 null。
/// 传入 [noneLabel] 时，列表顶部额外提供「无账户」选项，选它返回 id 为空串的
/// 哨兵 [Account]（调用方用 `selected.id.isEmpty` 判别「只记金额、不计入账户」）。
/// 传入 [allLabel] 时（筛选场景），列首额外提供「全部」项，选它返回 id 为
/// [accountPickerAllId] 的哨兵 [Account]（调用方用 `selected.id == accountPickerAllId` 判别）。
/// [includeCreditParents] 为 true 时，信用、银行和证券主体只展示主账户，隐藏已被代表的
/// 币种子账户；参数和哨兵沿用历史名称。没有有效主体的临时账户仍保留。
/// [showCreditChildren] 仅在父账户模式下生效，供「入账账户」次级入口同时展示
/// 自动匹配的父账户与具体币种子账户；普通记账无需开启，转账保持默认的具体账户模式。
/// [parentHint] 可覆盖父行说明，例如统计筛选显示合并全部币种；默认沿用记账自动匹配说明。
Future<Account?> showAccountPickerSheet({
  required BuildContext context,
  required String title,
  required List<Account> accounts,
  required String? selectedId,
  required double Function(Account account) balanceOf,
  String? noneLabel,
  String? noneHint,
  String? allLabel,
  bool includeCreditParents = false,
  bool showCreditChildren = false,
  String? parentHint,
}) {
  return _showVeriModalSheet<Account>(
    context: context,
    showDragHandle: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(veriRadiusLg)),
    ),
    builder: (context) {
      final controller = VeriFinScope.of(context);
      final l10n = AppLocalizations.of(context);
      final parents = includeCreditParents
          ? controller.accountParents
                .where(
                  (parent) =>
                      accounts.any((a) => a.creditAccountId == parent.id),
                )
                .toList()
          : <CreditAccount>[];
      final parentIds = parents.map((parent) => parent.id).toSet();
      final sections = _accountPickerSections(
        controller,
        l10n,
        accounts
            .where(
              (account) =>
                  showCreditChildren ||
                  !parentIds.contains(account.creditAccountId),
            )
            .toList(),
      );
      final headerColor = Theme.of(context).colorScheme.onSurfaceVariant;
      final maxHeight = MediaQuery.sizeOf(context).height * 0.72;

      final children = <Widget>[];
      if (noneLabel != null) {
        children.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: _NoneAccountRow(
              label: noneLabel,
              hint: noneHint,
              selected: (selectedId ?? '').isEmpty,
            ),
          ),
        );
      }
      if (allLabel != null) {
        children.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: _AllAccountsRow(
              label: allLabel,
              selected: selectedId == accountPickerAllId,
            ),
          ),
        );
      }
      for (final parent in parents) {
        final child = accounts.firstWhere(
          (a) => a.creditAccountId == parent.id,
        );
        final parentPickerId = '$creditParentPickerPrefix${parent.id}';
        // 父账户和普通账户复用同一行：统一图标、文字起点、字号与选中标记。
        // 父主体不直接落账，也不能拿某一个子账户余额冒充父主体的合计余额。
        children.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: _AccountPickerRow(
              key: ValueKey(parentPickerId),
              account: child.copyWith(
                id: parentPickerId,
                name: parent.name,
                cardLast4: parent.cardLast4,
              ),
              balance: null,
              subtitle: parentHint ?? l10n.creditParentPick,
              selected:
                  selectedId == parentPickerId ||
                  (!showCreditChildren &&
                      accounts.any(
                        (a) =>
                            a.id == selectedId &&
                            a.creditAccountId == parent.id,
                      )),
            ),
          ),
        );
      }
      for (var s = 0; s < sections.length; s++) {
        final section = sections[s];
        children.add(
          Padding(
            padding: EdgeInsets.only(
              left: 10,
              right: 10,
              top: s == 0 && children.isEmpty ? 2 : 12,
              bottom: 4,
            ),
            child: Text(
              section.title,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: headerColor,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.4,
              ),
            ),
          ),
        );
        for (final account in section.accounts) {
          children.add(
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: _AccountPickerRow(
                key: ValueKey(account.id),
                account: account,
                balance: balanceOf(account),
                selected: account.id == selectedId,
                subtitle: includeCreditParents && showCreditChildren
                    ? account.currencyCode
                    : null,
              ),
            ),
          );
        }
      }

      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxHeight),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                Flexible(child: ListView(shrinkWrap: true, children: children)),
              ],
            ),
          ),
        ),
      );
    },
  );
}

/// 账户选择器分区：按当前资产视图模式（类型/分组）把 [accounts] 分区并排序，顺序与
/// 资产页完全一致——复用 controller 的 `sortedAssetSections` / `sortedAccountsForAssetSection`
/// （这两处排序偏好随备份还原，见导出的 `assetAccountOrders`/`assetSectionOrders`）。空区剔除。
List<({String title, List<Account> accounts})> _accountPickerSections(
  VeriFinController controller,
  AppLocalizations l10n,
  List<Account> accounts,
) {
  final mode = controller.assetAccountViewMode;
  final result = <({String title, List<Account> accounts})>[];
  if (mode == AssetAccountViewMode.group) {
    final ordered = controller.sortedAssetSections<AccountGroup>(
      mode: mode,
      sections: <AccountGroup>[
        ...controller.accountGroups,
        AccountGroup(
          id: 'ungrouped',
          bookId: controller.activeBook.id,
          name: l10n.assetsUngrouped,
          sortOrder: 999,
        ),
      ],
      idOf: (group) => group.id,
    );
    for (final group in ordered) {
      final inGroup = controller.sortedAccountsForAssetSection(
        mode: mode,
        sectionId: group.id,
        accounts: accounts.where(
          (account) => (account.groupId ?? 'ungrouped') == group.id,
        ),
      );
      if (inGroup.isNotEmpty) {
        result.add((title: group.name, accounts: inGroup));
      }
    }
  } else {
    final ordered = controller.sortedAssetSections<AccountType>(
      mode: mode,
      sections: AccountType.values,
      idOf: (type) => type.name,
    );
    for (final type in ordered) {
      final inType = controller.sortedAccountsForAssetSection(
        mode: mode,
        sectionId: type.name,
        accounts: accounts.where((account) => account.type == type),
      );
      if (inType.isNotEmpty) {
        result.add((title: type.label(l10n), accounts: inType));
      }
    }
  }
  return result;
}

class _AccountPickerRow extends StatelessWidget {
  /// 绘制统一的账户候选行；[account] 也可为父账户选择哨兵。
  /// [balance] 为空时不显示余额，[subtitle] 可说明自动匹配方式或具体入账币种。
  /// [selected] 决定背景、字重与对勾，点击只返回候选，不执行账务操作。
  const _AccountPickerRow({
    super.key,
    required this.account,
    required this.balance,
    required this.selected,
    this.subtitle,
  });

  final Account account;
  final double? balance;
  final bool selected;
  final String? subtitle;

  /// 使用相同的紧凑列表参数，保证父账户、普通账户与「无账户」横向对齐。
  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? veriRoyal.withValues(alpha: 0.12) : Colors.transparent,
      borderRadius: BorderRadius.circular(veriRadiusSm),
      child: ListTile(
        minTileHeight: 48,
        dense: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(veriRadiusSm),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10),
        leading: AccountIconBox(iconCode: account.iconCode, size: 32),
        title: Text.rich(
          TextSpan(
            text: account.name,
            children: <TextSpan>[
              if (account.cardLast4.isNotEmpty &&
                  account.type.supportsCardLast4)
                TextSpan(
                  text: ' (${account.cardLast4})',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.42),
                    fontWeight: FontWeight.w700,
                  ),
                ),
            ],
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
          ),
        ),
        subtitle: subtitle == null
            ? null
            : Text(subtitle!, style: Theme.of(context).textTheme.bodySmall),
        trailing: balance == null && !selected
            ? null
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  if (balance != null)
                    Text(
                      formatUserMoney(balance!, account.currencyCode),
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: accountBalanceColor(context, account, balance!),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  if (selected) ...<Widget>[
                    if (balance != null) const SizedBox(width: 6),
                    const Icon(Icons.check, color: veriRoyal, size: 18),
                  ],
                ],
              ),
        onTap: () => Navigator.of(context).pop(account),
      ),
    );
  }
}

/// 「无账户」选项：选它记一笔纯金额、不计入任何账户余额。返回 id 为空的哨兵账户。
class _NoneAccountRow extends StatelessWidget {
  const _NoneAccountRow({
    required this.label,
    required this.hint,
    required this.selected,
  });

  final String label;
  final String? hint;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? veriRoyal.withValues(alpha: 0.12) : Colors.transparent,
      borderRadius: BorderRadius.circular(veriRadiusSm),
      child: ListTile(
        minTileHeight: 48,
        dense: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(veriRadiusSm),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10),
        leading: VeriIconBox(
          icon: Icons.money_off_csred_outlined,
          color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
          size: 32,
        ),
        title: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
          ),
        ),
        subtitle: hint == null
            ? null
            : Text(
                hint!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall,
              ),
        trailing: selected
            ? const Icon(Icons.check, color: veriRoyal, size: 18)
            : null,
        onTap: () => Navigator.of(context).pop(
          const Account(
            id: '',
            bookId: '',
            name: '',
            type: AccountType.cash,
            groupId: null,
            initialBalance: 0,
            iconCode: 'wallet',
            note: '',
            includeInAssets: false,
            hidden: false,
          ),
        ),
      ),
    );
  }
}

/// 「全部账户」选项（筛选场景）：中性图标、选中返回 [_accountPickerAllSentinel]。
class _AllAccountsRow extends StatelessWidget {
  const _AllAccountsRow({required this.label, required this.selected});

  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? veriRoyal.withValues(alpha: 0.12) : Colors.transparent,
      borderRadius: BorderRadius.circular(veriRadiusSm),
      child: ListTile(
        minTileHeight: 48,
        dense: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(veriRadiusSm),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 10),
        leading: VeriIconBox(
          icon: Icons.select_all,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          size: 32,
        ),
        title: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
          ),
        ),
        trailing: selected
            ? const Icon(Icons.check, color: veriRoyal, size: 18)
            : null,
        onTap: () => Navigator.of(context).pop(_accountPickerAllSentinel),
      ),
    );
  }
}

/// 账户图标选择器稳定入口；具体分组、搜索与网格实现在
/// `account_icon_picker.dart`，页面仍只从 `sheets.dart` 调用。
Future<String?> showAccountIconSheet({
  required BuildContext context,
  required String selected,
}) {
  return showAccountIconPickerSheet(context: context, selected: selected);
}

/// 分类图标常用 emoji 快选（覆盖餐饮/出行/居家/娱乐/人情/理财等常见分类）。
const List<String> categoryEmojiChoices = <String>[
  '🍜',
  '🍔',
  '🍚',
  '🥗',
  '🍎',
  '☕',
  '🍺',
  '🍷',
  '🧋',
  '🍰',
  '🍦',
  '🛒',
  '🛍️',
  '👕',
  '👗',
  '👟',
  '💄',
  '✂️',
  '🚌',
  '🚗',
  '🚕',
  '⛽',
  '🚉',
  '✈️',
  '🅿️',
  '🚲',
  '🏠',
  '🔑',
  '💡',
  '💧',
  '📱',
  '📶',
  '🔧',
  '🛋️',
  '🧺',
  '🎮',
  '🎬',
  '🎵',
  '⚽',
  '🏋️',
  '📚',
  '🎓',
  '🐱',
  '🐶',
  '🍼',
  '🎁',
  '🧧',
  '❤️',
  '💊',
  '🏥',
  '💰',
  '💵',
  '💳',
  '🧾',
  '📈',
  '💼',
  '🎉',
  '⭐',
  '🔥',
  '🏦',
];

/// 分类图标选择器：内置图标网格 + 常用 emoji 快选 + 自由输入 emoji。
/// 返回选中的 iconCode（内置 code 或 `emoji:` 前缀的自定义 emoji）；取消返回 null。
Future<String?> showCategoryIconPickerSheet({
  required BuildContext context,
  required String selected,
}) {
  return _showVeriModalSheet<String>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(veriRadiusLg)),
    ),
    builder: (context) => _CategoryIconPickerBody(selected: selected),
  );
}

class _CategoryIconPickerBody extends StatefulWidget {
  const _CategoryIconPickerBody({required this.selected});

  final String selected;

  @override
  State<_CategoryIconPickerBody> createState() =>
      _CategoryIconPickerBodyState();
}

class _CategoryIconPickerBodyState extends State<_CategoryIconPickerBody> {
  final TextEditingController _emojiController = TextEditingController();

  @override
  void dispose() {
    _emojiController.dispose();
    super.dispose();
  }

  void _submitEmoji() {
    final text = _emojiController.text.trim();
    if (text.isEmpty) {
      return;
    }
    // 取首个字形簇，兼容多码位 emoji（如带肤色/ZWJ 的组合）。
    Navigator.of(context).pop(emojiIconCode(text.characters.first));
  }

  /// 自适应列数的图标网格：按可用宽度均匀铺满，避免右侧留白不均。
  Widget _iconGrid(List<Widget> cells) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 56,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 1,
      ),
      itemCount: cells.length,
      itemBuilder: (context, index) => cells[index],
    );
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 6, bottom: 8),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: Theme.of(
            context,
          ).colorScheme.onSurface.withValues(alpha: 0.55),
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final maxHeight = MediaQuery.sizeOf(context).height * 0.8;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          16 + MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxHeight: maxHeight),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                l10n.pickIconTitle,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 6),
              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      _sectionTitle(l10n.iconSectionBuiltin),
                      _iconGrid(<Widget>[
                        for (final code in categoryIconCodes)
                          _IconChoiceCell(
                            selected: widget.selected == code,
                            onTap: () => Navigator.of(context).pop(code),
                            child: CategoryIconBox(iconCode: code, size: 36),
                          ),
                      ]),
                      _sectionTitle(l10n.iconSectionEmoji),
                      _iconGrid(<Widget>[
                        for (final emoji in categoryEmojiChoices)
                          _IconChoiceCell(
                            selected: widget.selected == emojiIconCode(emoji),
                            onTap: () =>
                                Navigator.of(context).pop(emojiIconCode(emoji)),
                            child: CategoryIconBox(
                              iconCode: emojiIconCode(emoji),
                              size: 36,
                            ),
                          ),
                      ]),
                      const SizedBox(height: 12),
                      Row(
                        children: <Widget>[
                          Expanded(
                            child: TextField(
                              controller: _emojiController,
                              decoration: InputDecoration(
                                hintText: l10n.iconEmojiHint,
                                isDense: true,
                              ),
                              onSubmitted: (_) => _submitEmoji(),
                            ),
                          ),
                          const SizedBox(width: 8),
                          FilledButton(
                            onPressed: _submitEmoji,
                            child: Text(l10n.iconEmojiUse),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 图标选择格子：统一尺寸 + 选中态描边。
class _IconChoiceCell extends StatelessWidget {
  const _IconChoiceCell({
    required this.child,
    required this.selected,
    required this.onTap,
  });

  final Widget child;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(veriRadiusMd),
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(veriRadiusMd),
          border: Border.all(
            color: selected
                ? veriRoyal
                : Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.10),
            width: selected ? 2 : 1,
          ),
        ),
        child: child,
      ),
    );
  }
}

/// 预览并确认删除当前账户的一只证券，或只删除指定方向的已保存期初持仓。
/// [accountId] 为真实币种账户，[securityId] 为该账户的证券；[openingOnly] 为 true
/// 时仅删除 [short] 指定方向的期初记录，不提交页面上尚未保存的成本草稿。
/// 确认前展示准确范围及现金前后值；取消无写入，命令用预览依据拒绝过期确认。
Future<bool> showInvestmentHoldingRemovalConfirmation({
  required BuildContext context,
  required String accountId,
  required String securityId,
  bool openingOnly = false,
  bool short = false,
}) async {
  final c = VeriFinScope.of(context), l = AppLocalizations.of(context);
  final feedback = VeriFeedbackHost.of(context);
  final preview = c.previewInvestmentHoldingRemoval(
    accountId: accountId,
    securityId: securityId,
    openingOnly: openingOnly,
    short: short,
  );
  if (preview == null || !preview.canRemove) {
    final message = switch (preview?.issue) {
      InvestmentHoldingRemovalIssue.transfer => l.investRemoveTransferBlocked,
      InvestmentHoldingRemovalIssue.physicalSettlement =>
        l.investRemoveSettlementBlocked,
      InvestmentHoldingRemovalIssue.invalidHistory =>
        l.investRemoveHistoryBlocked,
      null => l.investHoldingRemoveFailed,
    };
    unawaited(
      feedback.showMessage(message: message, tone: VeriFeedbackTone.error),
    );
    return false;
  }
  final security = preview.original.securities.firstWhere(
    (s) => s.id == securityId,
  );
  final name = '${security.name} · ${security.symbol}';
  final currency = preview.original.currencyCode;
  final before = formatUserMoney(preview.cashBefore, currency);
  final after = formatUserMoney(preview.cashAfter!, currency);
  final confirmed = await showConfirmDialog(
    context,
    title: openingOnly ? l.investDeleteOpeningHolding : l.investClearHolding,
    message: openingOnly
        ? l.investDeleteOpeningConfirm(
            name,
            short ? l.investShortPosition : l.investLong,
            preview.openingCount,
            before,
            after,
          )
        : l.investClearHoldingConfirm(
            name,
            preview.openingCount,
            preview.eventCount,
            preview.subscriptionCount,
            before,
            after,
          ),
    confirmLabel: openingOnly ? l.commonDelete : l.investClearHolding,
    destructive: true,
    scrollable: true,
  );
  if (!context.mounted || !confirmed) return false;
  final ok = await runWithLoadingDialog(
    context: context,
    task: () => c.removeInvestmentHolding(preview),
  );
  // 成功后持仓卡可能已从树中移除；使用确认前取得的根反馈控制器，不再访问旧 context。
  unawaited(
    feedback.showMessage(
      message: ok ? l.investHoldingRemoved : l.investHoldingRemoveFailed,
      tone: ok ? VeriFeedbackTone.success : VeriFeedbackTone.error,
    ),
  );
  return ok;
}

Future<String?> showTextInputDialog({
  required BuildContext context,
  required String title,
  required String label,
  String initialValue = '',
  bool allowEmpty = false,
  TextInputType? keyboardType,
}) async {
  final controller = TextEditingController(text: initialValue);
  final result = await showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: TextField(
        controller: controller,
        autofocus: true,
        keyboardType: keyboardType,
        decoration: InputDecoration(labelText: label),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(AppLocalizations.of(context).commonCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(controller.text),
          child: Text(AppLocalizations.of(context).commonConfirm),
        ),
      ],
    ),
  );
  WidgetsBinding.instance.addPostFrameCallback((_) => controller.dispose());
  final trimmed = result?.trim();
  if (trimmed == null || (!allowEmpty && trimmed.isEmpty)) {
    return null;
  }
  return trimmed;
}

/// 编辑完整卡号 + 后四位（含「后四位跟随卡号」开关）。确认返回归一化后的两值与开关态，
/// 取消返回 null。开关态由调用方持久化（`Account.cardLast4Follows`），不再靠反推。
Future<({String number, String last4, bool follows})?> showCardNumberDialog({
  required BuildContext context,
  required String initialNumber,
  required String initialLast4,
  required bool initialFollows,
}) async {
  final numberController = TextEditingController(text: initialNumber);
  final last4Controller = TextEditingController(text: initialLast4);
  var follows = initialFollows;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setState) => AlertDialog(
        title: Text(AppLocalizations.of(context).cardNumberTitle),
        content: SingleChildScrollView(
          child: CardNumberFields(
            numberController: numberController,
            last4Controller: last4Controller,
            follows: follows,
            onFollowsChanged: (value) => setState(() => follows = value),
          ),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(AppLocalizations.of(context).commonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(AppLocalizations.of(context).commonConfirm),
          ),
        ],
      ),
    ),
  );
  final number = numberController.text.trim();
  final last4 = cardLast4Of(last4Controller.text);
  WidgetsBinding.instance.addPostFrameCallback((_) {
    numberController.dispose();
    last4Controller.dispose();
  });
  if (confirmed != true) {
    return null;
  }
  return (number: number, last4: last4, follows: follows);
}

/// 「初始化所有数据」的两步破坏性确认：两步都确认才返回 true，任一步取消返回 false。
/// 只负责确认；清空数据与收尾由调用方处理（设置页与锁屏页的后续动作不同）。
Future<bool> confirmResetAllData(BuildContext context) async {
  final l10n = AppLocalizations.of(context);
  final firstConfirmed = await showConfirmDialog(
    context,
    title: l10n.resetAllTitle,
    message: l10n.resetAllMessage,
    confirmLabel: l10n.continueLabel,
    destructive: true,
  );
  if (!firstConfirmed || !context.mounted) {
    return false;
  }
  final secondConfirmed = await showConfirmDialog(
    context,
    title: l10n.resetConfirmTitle,
    message: l10n.resetConfirmMessage,
    confirmLabel: l10n.resetConfirmAction,
    destructive: true,
  );
  return secondConfirmed;
}

/// Executes the explicit hide/delete command and returns whether the account
/// detail editor should exit. The caller owns page navigation so an unsaved
/// changes guard cannot reinterpret this completed command as a back action.
Future<bool> confirmDeleteAccount(
  BuildContext context,
  Account account,
  List<LedgerEntry> entries,
) async {
  final controller = VeriFinScope.of(context);
  final l10n = AppLocalizations.of(context);
  // 弹层随后会 pop，提前抓住根级反馈控制器，确保路由退出后仍能提示被停用的规则。
  // 用于删账户后提示被停用的周期规则。
  final feedback = VeriFeedbackHost.of(context);
  void notifyDisabledRules(int affected) {
    if (affected > 0) {
      unawaited(
        feedback.showMessage(
          message: l10n.accountRecurringRulesDisabled(affected),
          tone: VeriFeedbackTone.warning,
          duration: VeriFeedbackDuration.long,
        ),
      );
    }
  }

  if (entries.isNotEmpty) {
    final action = await showDialog<AccountDeleteAction>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.accountHandleTitle),
        content: Text(l10n.accountHandleMessage(account.name, entries.length)),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.commonCancel),
          ),
          TextButton(
            onPressed: () =>
                Navigator.of(context).pop(AccountDeleteAction.hide),
            child: Text(l10n.accountHide),
          ),
          FilledButton(
            onPressed: () =>
                Navigator.of(context).pop(AccountDeleteAction.delete),
            style: FilledButton.styleFrom(
              backgroundColor: veriSemantic(context, veriExpense),
            ),
            child: Text(l10n.accountDeleteWithEntries),
          ),
        ],
      ),
    );
    if (!context.mounted || action == null) {
      return false;
    }
    if (action == AccountDeleteAction.hide) {
      return controller.saveAccountDraft(account.copyWith(hidden: true));
    }
    final affected = await controller.deleteAccountAndRelatedEntries(
      account.id,
    );
    if (!context.mounted || affected == null) {
      return false;
    }
    notifyDisabledRules(affected);
    return true;
  }

  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.accountDeleteTitle),
      content: Text(l10n.accountDeleteMessage(account.name)),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.commonCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(l10n.commonDelete),
        ),
      ],
    ),
  );
  if (!context.mounted || confirmed != true) {
    return false;
  }
  final affected = await controller.deleteAccount(account.id);
  if (!context.mounted || affected == null) {
    return false;
  }
  notifyDisabledRules(affected);
  return true;
}

enum AccountDeleteAction { hide, delete }

/// 打开按维度分组的标签弹窗，返回全部选定的标签 id（取消返回 null）。
/// [groupId] 非空时仅展示这一维度，其他维度的已选 id 原样保留。
/// [templatesOnly] 为 true 时只显示标签模板，供记账页独立的模板入口使用。
/// 新建标签直接写入 controller（标签全局共享，即时生效）。
Future<List<String>?> pickEntryTags({
  required BuildContext context,
  required List<String> selectedIds,
  List<Tag> extraTags = const <Tag>[],
  String? groupId,
  bool templatesOnly = false,
}) {
  final controller = VeriFinScope.of(context);
  // 合并 controller 已落库标签与临时标签（导入草稿待新建、尚未落库），临时标签
  // 排在后面、去重按 id，保证草稿里既能看到又能勾选它们。
  final existingIds = controller.tags.map((tag) => tag.id).toSet();
  final tags = <Tag>[
    ...controller.tags,
    ...extraTags.where((tag) => !existingIds.contains(tag.id)),
  ];
  return _showVeriModalSheet<List<String>>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(veriRadiusLg)),
    ),
    builder: (sheetContext) => SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.6,
        ),
        child: TagSelectorSheet(
          tags: tags,
          groups: templatesOnly
              ? const <TagGroup>[]
              : groupId == null
              ? controller.tagGroups
              : controller.tagGroups
                    .where((group) => group.id == groupId)
                    .toList(),
          selectedIds: selectedIds
              .map((id) => controller.tagById(id)?.id ?? id)
              .toSet()
              .toList(),
          templates: groupId == null
              ? controller.tagTemplates
              : const <TagTemplate>[],
          onApplyTemplate: controller.resolveTagSelection,
          templatesOnly: templatesOnly,
          onSaveTemplate: groupId == null
              ? (ids) async {
                  final name = await showTextInputDialog(
                    context: sheetContext,
                    title: AppLocalizations.of(sheetContext).tagTemplateSave,
                    label: AppLocalizations.of(sheetContext).tagTemplateName,
                  );
                  if (name == null) return null;
                  return controller.saveTagTemplate(name, ids);
                }
              : null,
          onDeleteTemplate: groupId == null
              ? controller.deleteTagTemplate
              : null,
          onCreateTag: (groupId) async {
            final l10n = AppLocalizations.of(sheetContext);
            final label = await showTextInputDialog(
              context: sheetContext,
              title: l10n.tagCreateTitle,
              label: l10n.tagNameLabel,
            );
            if (label == null) {
              return null;
            }
            final id = controller.addTag(label, groupId: groupId);
            return id == null ? null : controller.tagById(id);
          },
        ),
      ),
    ),
  );
}
