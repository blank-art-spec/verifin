part of 'common_widgets.dart';

// 交易展示域：交易行、日期分组、交易列表卡。

/// 交易行和关键词搜索共用同一个状态。报销沿用本位币净额，普通消费按原币判断。
enum TransactionBadge {
  pendingReimbursement,
  reimbursed,
  partialRefund,
  fullRefund;

  static TransactionBadge? forEntry(
    LedgerEntry entry, {
    String? baseCurrencyCode,
    double? settledRefundAmount,
  }) {
    if (entry.type != EntryType.expense) return null;
    final baseCode = baseCurrencyCode ?? entry.currencyCode;
    if (entry.reimbursable) {
      if (!isZeroCurrencyAmount(entry.netBaseAmount, baseCode)) {
        return pendingReimbursement;
      }
      return entry.refundedBaseAmount > 0 ? reimbursed : null;
    }

    // 仅有历史汇总值的交易行仍可按本位币显示。两侧金额必须使用同一种货币。
    final refunded = settledRefundAmount ?? entry.refundedBaseAmount;
    if (refunded <= 0) return null;
    final currency = settledRefundAmount == null
        ? baseCode
        : entry.currencyCode;
    if (isZeroCurrencyAmount(refunded, currency)) return null;
    final original = settledRefundAmount == null
        ? entry.baseAmount
        : entry.amount;
    final remaining = original - refunded;
    return remaining <= 0 || isZeroCurrencyAmount(remaining, currency)
        ? fullRefund
        : partialRefund;
  }

  String label(AppLocalizations l10n) => switch (this) {
    pendingReimbursement => l10n.badgeReimbursable,
    reimbursed => l10n.badgeRefunded,
    partialRefund => l10n.badgePartialRefund,
    fullRefund => l10n.badgeFullRefund,
  };

  Color color(BuildContext context) => switch (this) {
    pendingReimbursement => veriRoyal,
    partialRefund => veriSemantic(context, veriBlue),
    reimbursed || fullRefund => veriSemantic(context, veriIncome),
  };
}

class TransactionTile extends StatelessWidget {
  const TransactionTile(
    this.entry, {
    super.key,
    required this.accounts,
    required this.categories,
    this.tags = const <Tag>[],
    this.onTap,
    this.onLongPress,
    this.selectionMode = false,
    this.selected = false,
    this.showDate = false,
    this.baseCurrencyCode,
    this.settledRefundAmount,
    this.runningBalance,
  });

  final LedgerEntry entry;
  final List<Account> accounts;
  final List<Category> categories;

  /// 用于把 [LedgerEntry.tagIds] 解析成标签名在副行展示；为空则不显示标签。
  final List<Tag> tags;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  /// 多选模式：行首展示勾选圈，命中项高亮。
  final bool selectionMode;
  final bool selected;

  /// 副行时间是否按「今天只给时间、其余带日期」智能展示（[formatEntryStamp]）。
  /// 仅平铺、无日期分组头的列表（如首页「最近交易」）需要开；带分组头的列表
  /// 日期已在头部，保持关（默认）。
  final bool showDate;
  final String? baseCurrencyCode;

  /// 该笔消费已到账的原币退款合计，独立于汇率和实际入账账户的币种。
  final double? settledRefundAmount;

  /// 该账户在这笔交易之后的余额（调用方按偏好决定是否传入）；为 null 时不显示。
  final double? runningBalance;

  /// 把 [LedgerEntry.tagIds] 按顺序解析成标签名（跳过找不到的）。
  List<String> _tagLabels() {
    if (tags.isEmpty || entry.tagIds.isEmpty) {
      return const <String>[];
    }
    final byId = <String, String>{for (final tag in tags) tag.id: tag.label};
    return entry.tagIds
        .map((id) => byId[id])
        .whereType<String>()
        .toList(growable: false);
  }

  /// 标签副行文案：最多展示前 2 个标签名（`#出差 #报销`），更多的收成 `+N`。
  /// 标签太长时整段会被 [TextOverflow.ellipsis] 截断，避免撑爆一行。
  static String _tagSuffix(List<String> labels) {
    const maxShown = 2;
    final shown = labels.take(maxShown).map((label) => '#$label').join(' ');
    final extra = labels.length - maxShown;
    return extra > 0 ? '$shown +$extra' : shown;
  }

  /// 将分类 [title] 与交易状态 [badge] 排在一起，[context] 提供标签文案和主题色。
  ///
  /// 退款标签紧跟实际分类宽度。长分类先省略，窄屏或大字号时才缩小标签，
  /// 为分类保留可读空间。报销状态仍沿用原有的换行规则。
  Widget _titleWithBadge(
    BuildContext context,
    Text title,
    TransactionBadge? badge,
  ) {
    if (badge == null) return title;
    final label = _EntryBadge(
      text: badge.label(AppLocalizations.of(context)),
      color: badge.color(context),
    );
    if (badge != TransactionBadge.partialRefund &&
        badge != TransactionBadge.fullRefund) {
      return Wrap(
        spacing: 6,
        runSpacing: 2,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [title, label],
      );
    }
    return LayoutBuilder(
      builder: (context, constraints) => Row(
        children: [
          Flexible(child: title),
          const SizedBox(width: 6),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: constraints.maxWidth * 0.6),
            child: FittedBox(fit: BoxFit.scaleDown, child: label),
          ),
        ],
      ),
    );
  }

  /// 判断时间与折算金额能否同行。[context] 提供文字方向和用户字号，
  /// [width] 是扣除图标后的实际宽度，[style] 与副行一致。[stamp] 和
  /// [conversion] 分别为已格式化的时间、金额，额外给账户至少留四个汉字的宽度。
  bool _fitsConversion({
    required BuildContext context,
    required double width,
    required TextStyle? style,
    required String stamp,
    required String conversion,
  }) {
    final painter = TextPainter(
      text: TextSpan(text: '$stamp · $conversion', style: style),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout();
    final accountSpace =
        MediaQuery.textScalerOf(context).scale(style?.fontSize ?? 12) * 4;
    final fits = painter.width + 6 + accountSpace <= width;
    painter.dispose();
    return fits;
  }

  /// 根据当前交易生成列表行，[context] 提供主题样式和本地化文案。
  @override
  Widget build(BuildContext context) {
    final category = categoryById(entry.categoryId, categories);
    final noneLabel = AppLocalizations.of(context).noAccountLabel;
    final amountColor = colorForType(context, entry.type);
    final badge = TransactionBadge.forEntry(
      entry,
      baseCurrencyCode: baseCurrencyCode,
      settledRefundAmount: settledRefundAmount,
    );
    final fromAccount = _accountByExactId(accounts, entry.accountId);
    final toAccount = _accountByExactId(accounts, entry.toAccountId ?? '');
    final amountText = switch (entry.type) {
      EntryType.expense => formatSignedUserMoney(
        -entry.amount,
        entry.currencyCode,
      ),
      EntryType.income => formatSignedUserMoney(
        entry.amount,
        entry.currencyCode,
      ),
      // 跨账户退款流水以到账账户的实际入账金额为主值；原币不同则在副行展示。
      EntryType.refund => formatSignedUserMoney(
        entry.accountAmount ?? entry.amount,
        fromAccount?.currencyCode ?? entry.currencyCode,
      ),
      EntryType.transfer => formatUserMoney(entry.amount, entry.currencyCode),
    };
    // 空 accountId / null toAccountId 表示「无账户」，不能用 accountById（会误回退首个账户）。
    final fromName = accountDisplayName(accounts, entry.accountId, noneLabel);
    final accountLabel = entry.type == EntryType.transfer
        ? '$fromName → ${accountDisplayName(accounts, entry.toAccountId ?? '', noneLabel)}'
        : fromName;
    final accountAmountText = entry.type == EntryType.transfer
        ? switch ((fromAccount, toAccount)) {
            (final from?, final to?)
                when entry.accountAmount != null &&
                    entry.toAccountAmount != null &&
                    // 同币种转账两端单位相同，整条换算副行都是重复信息
                    // （与下面非转账分支的 currencyCode 守卫同一口径）。
                    from.currencyCode != to.currencyCode =>
              '${formatUserMoney(entry.accountAmount!, from.currencyCode, forceUnit: true)} → ${formatUserMoney(entry.toAccountAmount!, to.currencyCode, forceUnit: true)}',
            _ => null,
          }
        : entry.type == EntryType.refund &&
              fromAccount != null &&
              fromAccount.currencyCode != entry.currencyCode
        ? formatUserMoney(entry.amount, entry.currencyCode, forceUnit: true)
        : fromAccount != null &&
              entry.accountAmount != null &&
              fromAccount.currencyCode != entry.currencyCode
        ? formatUserMoney(
            entry.accountAmount!,
            fromAccount.currencyCode,
            forceUnit: true,
          )
        : null;
    final baseAmountText =
        entry.type != EntryType.transfer &&
            baseCurrencyCode != null &&
            baseCurrencyCode != entry.currencyCode &&
            baseCurrencyCode != fromAccount?.currencyCode &&
            entry.referenceBaseAmount != null
        ? '≈ ${formatUserMoney(entry.referenceBaseAmount!, baseCurrencyCode!, forceUnit: true)}'
        : null;
    final conversionText = <String>[
      ?accountAmountText,
      ?baseAmountText,
    ].join(' · ');
    // 副行时间：平铺列表（showDate）按今天/今年/往年智能展示，否则只给时分。
    final stamp =
        showDate || entry.occurredAtPrecision == OccurredAtPrecision.date
        ? formatEntryStamp(
            entry.occurredAt,
            precision: entry.occurredAtPrecision,
          )
        : formatTime(entry.occurredAt);
    final tagLabels = _tagLabels();
    final runningBalanceText = runningBalance == null || fromAccount == null
        ? null
        : AppLocalizations.of(context).runningBalancePrefix(
            formatUserMoney(runningBalance!, fromAccount.currencyCode),
          );
    final subStyle = Theme.of(context).textTheme.bodySmall?.copyWith(
      color: Theme.of(context).colorScheme.onSurface.withValues(
        alpha: veriUnifiedDesignPreview ? 0.62 : 0.46,
      ),
    );
    final titleStyle = Theme.of(
      context,
    ).textTheme.titleLarge?.copyWith(fontSize: 13, fontWeight: FontWeight.w700);
    // 直接显示交易选中的分类，顶级和子分类共用同一规则，退款保留专用标题。
    final title = Text(
      entry.type == EntryType.refund
          ? AppLocalizations.of(context).entryTypeRefund
          : category.label,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: titleStyle,
    );

    return Material(
      color: selected ? veriRoyal.withValues(alpha: 0.08) : Colors.transparent,
      borderRadius: BorderRadius.circular(veriRadiusSm),
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        borderRadius: BorderRadius.circular(veriRadiusSm),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: veriUnifiedDesignPreview ? 12 : 8,
            horizontal: 4,
          ),
          child: Row(
            children: <Widget>[
              if (selectionMode) ...<Widget>[
                Icon(
                  selected ? Icons.check_circle : Icons.radio_button_unchecked,
                  size: 20,
                  color: selected
                      ? veriRoyal
                      : Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: 0.3),
                ),
                const SizedBox(width: 10),
              ],
              CategoryIconBox(
                iconCode: category.iconCode,
                color: amountColor,
                size: 28,
              ),
              const SizedBox(width: 10),
              // 各行分别分配宽度，长账户名和跨币种换算不再压缩首行分类。
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final width = constraints.maxWidth;
                    // 双币转账和同时包含入账、参考金额的记录需要整行，避免把数字缩得太小。
                    final separateConversion =
                        conversionText.isNotEmpty &&
                        (entry.type == EntryType.transfer ||
                            (accountAmountText != null &&
                                baseAmountText != null) ||
                            !_fitsConversion(
                              context: context,
                              width: width,
                              style: subStyle,
                              stamp: stamp,
                              conversion: conversionText,
                            ));
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: _titleWithBadge(context, title, badge),
                            ),
                            const SizedBox(width: 8),
                            ConstrainedBox(
                              constraints: BoxConstraints(
                                maxWidth: width * 0.55,
                              ),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  amountText,
                                  style: Theme.of(context).textTheme.titleLarge
                                      ?.copyWith(
                                        color: amountColor,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w800,
                                      ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 3),
                        // 时间与账户共用一行，只有参考折算使用约等号，实际入账金额保持原样。
                        Row(
                          children: [
                            ConstrainedBox(
                              constraints: BoxConstraints(
                                maxWidth: width * 0.46,
                              ),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(stamp, style: subStyle),
                              ),
                            ),
                            Text(' · ', style: subStyle),
                            Expanded(
                              child: Text(
                                accountLabel,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: subStyle,
                              ),
                            ),
                            if (conversionText.isNotEmpty &&
                                !separateConversion) ...[
                              const SizedBox(width: 6),
                              Text(conversionText, style: subStyle),
                            ],
                          ],
                        ),
                        if (separateConversion) ...[
                          const SizedBox(height: 3),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(conversionText, style: subStyle),
                          ),
                        ],
                        if (entry.note.isNotEmpty || tagLabels.isNotEmpty) ...[
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  entry.note,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: subStyle,
                                ),
                              ),
                              if (tagLabels.isNotEmpty) ...[
                                if (entry.note.isNotEmpty)
                                  const SizedBox(width: 6),
                                ConstrainedBox(
                                  constraints: BoxConstraints(
                                    maxWidth: entry.note.isEmpty
                                        ? width
                                        : width * 0.46,
                                  ),
                                  child: Text(
                                    _tagSuffix(tagLabels),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: subStyle?.copyWith(
                                      color: veriRoyal,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ],
                        if (runningBalanceText != null) ...[
                          const SizedBox(height: 3),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              runningBalanceText,
                              style: subStyle?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ],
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

/// 交易行上的报销或退款徽标。
class _EntryBadge extends StatelessWidget {
  const _EntryBadge({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

/// 同一天的交易分组（按日期倒序展示交易列表时用）。
class DateEntryGroup {
  const DateEntryGroup({required this.date, required this.entries});

  final DateTime date;
  final List<LedgerEntry> entries;
}

/// 把交易按「occurredAt 的日期」分组，日期从新到旧。
List<DateEntryGroup> groupEntriesByDate(List<LedgerEntry> entries) {
  final groups = <DateTime, List<LedgerEntry>>{};
  for (final entry in entries) {
    final date = DateTime(
      entry.occurredAt.year,
      entry.occurredAt.month,
      entry.occurredAt.day,
    );
    groups.putIfAbsent(date, () => <LedgerEntry>[]).add(entry);
  }
  return groups.entries
      .map((entry) => DateEntryGroup(date: entry.key, entries: entry.value))
      .toList()
    ..sort((a, b) => b.date.compareTo(a.date));
}

/// 相对今天的日期说明（今天 / 昨天，其余为空）。
String relativeDay(AppLocalizations l10n, DateTime date) {
  final diff = calendarDaysBetween(date, DateTime.now());
  if (diff == 0) {
    return l10n.todayLabel;
  }
  if (diff == 1) {
    return l10n.yesterdayLabel;
  }
  return '';
}

/// 交易列表的日期分组小标题（日期 + 今天/昨天 + 当日合计）。
class DateGroupHeader extends StatelessWidget {
  const DateGroupHeader({
    super.key,
    required this.date,
    required this.entries,
    this.baseCurrencyCode,
  });

  final DateTime date;
  final List<LedgerEntry> entries;
  final String? baseCurrencyCode;

  @override
  Widget build(BuildContext context) {
    final dayTotal = entries.fold<double>(
      0,
      (sum, entry) => sum + signedAmount(entry),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Text(
              '${AppLocalizations.of(context).dateMonthDay(date)}  ${relativeDay(AppLocalizations.of(context), date)}',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.42),
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Text(
            baseCurrencyCode == null
                ? formatSignedAmount(dayTotal)
                : formatSignedUserMoney(dayTotal, baseCurrencyCode!),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.35),
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class TransactionListCard extends StatelessWidget {
  const TransactionListCard({
    super.key,
    required this.entries,
    required this.accounts,
    required this.categories,
    this.tags = const <Tag>[],
    this.onEntryTap,
    this.onEntryLongPress,
    this.selectionMode = false,
    this.selectedIds = const <String>{},
    this.baseCurrencyCode,
    this.settledRefundAmounts = const <String, double>{},
    this.balanceAfterEntry,
  });

  final List<LedgerEntry> entries;
  final List<Account> accounts;
  final List<Category> categories;

  /// 透传给 [TransactionTile] 解析标签名；为空则不显示标签。
  final List<Tag> tags;
  final ValueChanged<LedgerEntry>? onEntryTap;
  final ValueChanged<LedgerEntry>? onEntryLongPress;
  final bool selectionMode;
  final Set<String> selectedIds;
  final String? baseCurrencyCode;
  final Map<String, double> settledRefundAmounts;

  /// 交易 id → 该账户在这笔之后的余额；为 null 时行内不显示逐笔结余。
  final Map<String, double>? balanceAfterEntry;

  @override
  Widget build(BuildContext context) {
    return VeriCard(
      child: Column(
        children: <Widget>[
          for (final item in entries.indexed) ...<Widget>[
            TransactionTile(
              item.$2,
              accounts: accounts,
              categories: categories,
              tags: tags,
              selectionMode: selectionMode && item.$2.type != EntryType.refund,
              selected: selectedIds.contains(item.$2.id),
              baseCurrencyCode: baseCurrencyCode,
              settledRefundAmount: settledRefundAmounts[item.$2.id],
              runningBalance: balanceAfterEntry?[item.$2.id],
              onTap: onEntryTap == null ? null : () => onEntryTap!(item.$2),
              onLongPress: onEntryLongPress == null
                  ? null
                  : () => onEntryLongPress!(item.$2),
            ),
            if (item.$1 != entries.length - 1)
              Divider(
                indent: 19,
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.06),
              ),
          ],
        ],
      ),
    );
  }
}

Account? _accountByExactId(List<Account> accounts, String id) {
  for (final account in accounts) {
    if (account.id == id) return account;
  }
  return null;
}
