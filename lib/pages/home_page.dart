import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../app/app_theme.dart';
import '../app/chart_painters.dart';
import '../app/common_widgets.dart';
import '../app/credit_card.dart';
import '../app/currency_math.dart';
import '../app/home_metrics.dart';
import '../app/ledger_math.dart';
import '../app/models.dart';
import '../app/root_navigation.dart';
import '../app/series_math.dart';
import '../app/veri_fin_scope.dart';
import '../l10n/app_localizations.dart';
import 'budget_pages.dart';
import 'credit_account_detail_page.dart';
import 'home_metrics_settings_page.dart';
import 'panel_settings_page.dart';
import 'recurring_page.dart';
import 'transactions_pages.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  /// 读取当前账本的概览、信用账期、预算和最近交易；默认把概览置于信用摘要前，
  /// 面板管理页中的自定义面板相对顺序仍按 [PanelPageKind.home] 保存值渲染。
  @override
  Widget build(BuildContext context) {
    final controller = VeriFinScope.of(context);
    final entries = controller.statisticsEntries;
    final now = DateTime.now();
    final monthEntries = entries
        .where(
          (entry) =>
              entry.occurredAt.year == now.year &&
              entry.occurredAt.month == now.month,
        )
        .toList();
    final trendWindow = cumulativeWeekWindowFor(now);
    final trendEntries = entriesInWindow(monthEntries, trendWindow);
    final trendConfig = controller.homeTrendConfig;
    final accountValuation = controller.accountBalancesInBase(date: now);
    final metricContext = HomeMetricContext(
      entries: entries,
      accounts: controller.accounts,
      balanceOf: controller.accountBalance,
      assetAmountsInBaseOf: (a) =>
          accountValuation.assetsByAccountId[a.id] == null
          ? null
          : AccountAssetAmounts(
              accountValuation.assetsByAccountId[a.id]!,
              accountValuation.liabilitiesByAccountId[a.id]!,
            ),
      balanceInBaseOf: (account) =>
          accountValuation.amountsByAccountId[account.id],
      now: now,
    );
    final trendChartValues = trendSeriesValues(
      trendConfig.series,
      trendEntries,
      trendWindow,
    );
    // 退款条目在原支出上管理，不单独进时间线（净额已体现在支出行）。
    final recentEntries = entries
        .where((e) => e.type != EntryType.refund)
        .take(5)
        .toList();
    // 预算面板按预算周期取数（键月 + 周期窗口）；首页其余统计仍按自然月。
    final budgetKeyMonth = controller.budgetKeyMonthFor(now);
    final budgetWindow = controller.budgetWindow(budgetKeyMonth);
    final budgetEntries = entriesInWindow(entries, budgetWindow);
    final budgetExpense = sumByType(budgetEntries, EntryType.expense);
    final monthlyBudget = controller.monthlyBudget(budgetKeyMonth);
    final categoryBudgetSnapshots = computeCategoryBudgetSnapshots(
      controller: controller,
      month: budgetKeyMonth,
      monthEntries: budgetEntries,
    );
    final categoryBudgetRisk = topCategoryBudgetRisk(categoryBudgetSnapshots);
    final panelIds = controller.enabledPanelIds(PanelPageKind.home);
    final showTrendFirst = panelIds.isNotEmpty && panelIds.first == 'trend';
    final recurringMissingByRule = controller.dueRecurringMissingRates(now);
    final recurringMissingCodes =
        recurringMissingByRule.values.expand((codes) => codes).toSet().toList()
          ..sort();
    final visibleCreditAccounts = controller.creditAccounts
        .where(
          (creditAccount) =>
              controller.accountsForCreditAccount(creditAccount.id).isNotEmpty,
        )
        .toList(growable: false);
    final creditItems = <_HomeCreditItem>[
      for (final creditAccount in visibleCreditAccounts)
        _HomeCreditItem(
          account: controller.creditSummaryAccount(creditAccount),
          overview: !creditAccount.hasCompleteCycleRule
              ? null
              : controller.creditCycleOverview(
                  controller.creditSummaryAccount(creditAccount),
                  now: now,
                ),
          childAccounts: controller.accountsForCreditAccount(creditAccount.id),
        ),
    ];
    // 待还账单优先，其余按欠款高低排列；每行只显示自身币种，避免跨币种相加。
    creditItems.sort((a, b) {
      final aDue = a.overview?.billedOutstanding ?? 0;
      final bDue = b.overview?.billedOutstanding ?? 0;
      if ((aDue > 0) != (bDue > 0)) return aDue > 0 ? -1 : 1;
      if (aDue > 0 && bDue > 0) {
        final byDate = a.overview!.dueDate.compareTo(b.overview!.dueDate);
        if (byDate != 0) return byDate;
      }
      final byDebt = (b.overview?.totalDebt ?? 0).compareTo(
        a.overview?.totalDebt ?? 0,
      );
      return byDebt != 0 ? byDebt : a.account.name.compareTo(b.account.name);
    });

    // 面板 id 对应的卡片,渲染顺序与开关由面板管理页配置。
    Widget panelFor(String id) {
      switch (id) {
        case 'trend':
          return HomeTrendPanel(
            window: trendWindow,
            config: trendConfig,
            metricContext: metricContext,
            chartValues: trendChartValues,
            currencyCode: controller.activeBook.baseCurrencyCode,
            onTap: () {
              Navigator.of(context).push<void>(
                MaterialPageRoute<void>(
                  builder: (context) => const IncomeExpenseStatsPage(),
                ),
              );
            },
          );
        case 'recent':
          return VeriCard(
            compact: veriUnifiedDesignPreview,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SectionHeaderAction(
                  title: AppLocalizations.of(context).panelRecentLabel,
                  trailing: recentEntries.isEmpty
                      ? AppLocalizations.of(context).commonNone
                      : formatSignedAmount(
                          recentEntries.fold<double>(
                            0,
                            (sum, entry) => sum + signedAmount(entry),
                          ),
                        ),
                  onTap: () {
                    Navigator.of(context).push<void>(
                      MaterialPageRoute<void>(
                        builder: (context) => const TransactionsPage(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 8),
                if (recentEntries.isEmpty)
                  EmptyState(
                    icon: Icons.receipt_long_outlined,
                    title: AppLocalizations.of(context).homeNoEntriesTitle,
                    description: AppLocalizations.of(context).homeNoEntriesDesc,
                  )
                else
                  for (final item in recentEntries.indexed) ...<Widget>[
                    TransactionTile(
                      item.$2,
                      settledRefundAmount:
                          controller.settledRefundAmounts[item.$2.id],
                      accounts: controller.accounts,
                      categories: controller.categories,
                      tags: controller.tags,
                      showDate: true,
                      baseCurrencyCode: controller.activeBook.baseCurrencyCode,
                      onTap: () => openEntryDetail(context, item.$2),
                    ),
                    if (item.$1 != recentEntries.length - 1)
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
        case 'budget':
          return BudgetPanel(
            month: budgetKeyMonth,
            window: budgetWindow,
            expense: budgetExpense,
            budget: monthlyBudget,
            categoryRisk: categoryBudgetRisk,
            currencyCode: controller.activeBook.baseCurrencyCode,
            onTap: () {
              Navigator.of(context).push<void>(
                MaterialPageRoute<void>(
                  builder: (context) =>
                      BudgetOverviewPage(initialMonth: budgetKeyMonth),
                ),
              );
            },
          );
        case 'calendar':
          return CalendarPreview(
            entries: entries,
            currencyCode: controller.activeBook.baseCurrencyCode,
            onDayTap: (date) {
              Navigator.of(context).push<void>(
                MaterialPageRoute<void>(
                  builder: (context) => TransactionsPage(initialDate: date),
                ),
              );
            },
          );
        default:
          return const SizedBox.shrink();
      }
    }

    return VeriPage(
      missingCurrencies: VeriFinScope.of(context).missingStatisticsCurrencies,
      compact: veriUnifiedDesignPreview,
      child: ListView(
        padding: veriRootPageListPadding(context),
        children: <Widget>[
          PageHeader(
            compact: veriUnifiedDesignPreview,
            title: AppLocalizations.of(context).tabHome,
            subtitle: currencyUnitSubtitle(
              AppLocalizations.of(context),
              controller.activeBook.name,
              controller.activeBook.baseCurrencyCode,
            ),
          ),
          if (recurringMissingByRule.isNotEmpty) ...<Widget>[
            const SizedBox(height: 10),
            VeriCard(
              onTap: () => Navigator.of(context).push<void>(
                MaterialPageRoute<void>(
                  builder: (context) => const RecurringRulesPage(),
                ),
              ),
              child: Row(
                children: <Widget>[
                  VeriIconBox(
                    icon: Icons.event_repeat_rounded,
                    color: veriSemantic(context, veriWarning),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          AppLocalizations.of(context).homeRecurringRatePending(
                            recurringMissingByRule.length,
                          ),
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          AppLocalizations.of(
                            context,
                          ).homeRecurringRatePendingDesc(
                            recurringMissingCodes.join(', '),
                          ),
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurface.withValues(alpha: 0.58),
                              ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded),
                ],
              ),
            ),
          ],
          if (showTrendFirst) ...<Widget>[
            const SizedBox(height: 10),
            panelFor('trend'),
          ],
          if (creditItems.isNotEmpty) ...<Widget>[
            const SizedBox(height: 10),
            _HomeCreditAccountsPanel(items: creditItems),
          ],
          for (final id in panelIds.where(
            (id) => !showTrendFirst || id != 'trend',
          )) ...<Widget>[const SizedBox(height: 10), panelFor(id)],
          const SizedBox(height: 8),
          const PanelSettingsEntry(kind: PanelPageKind.home),
        ],
      ),
    );
  }
}

/// 首页信用账户摘要的数据项，保留账期快照及子账户，展开时复用原完整卡片。
class _HomeCreditItem {
  const _HomeCreditItem({
    required this.account,
    required this.overview,
    required this.childAccounts,
  });

  final CreditAccount account;
  final CreditCycleOverview? overview;
  final List<Account> childAccounts;
}

/// 将多个信用主体收在一张摘要卡中；点行查看完整四项指标，避免首页首屏被卡片淹没。
class _HomeCreditAccountsPanel extends StatefulWidget {
  const _HomeCreditAccountsPanel({required this.items});

  final List<_HomeCreditItem> items;

  /// 创建只持有展示展开状态的局部状态；[items] 的账本数据仍由控制器提供。
  @override
  State<_HomeCreditAccountsPanel> createState() =>
      _HomeCreditAccountsPanelState();
}

class _HomeCreditAccountsPanelState extends State<_HomeCreditAccountsPanel> {
  bool _showAll = false;
  String? _selectedId;

  /// 根据 [context] 的语言绘制信用账户卡片。默认展示两条，可计算净消费的行共用表头；
  /// 展开列表与账期详情只改变本组件的显示状态。
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final visible = _showAll ? widget.items : widget.items.take(2);
    final theme = Theme.of(context);
    final title = l10n.homeCreditAccountsCount(widget.items.length);
    final titleStyle = theme.textTheme.titleMedium!.copyWith(
      fontWeight: FontWeight.w800,
    );
    final selected = widget.items.where(
      (item) => item.account.id == _selectedId,
    );
    return Column(
      children: <Widget>[
        VeriCard(
          compact: veriUnifiedDesignPreview,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              if (visible.any(
                (item) => item.overview?.missingConversion == false,
              ))
                _summaryLine(
                  label: title,
                  labelStyle: titleStyle,
                  value: l10n.creditCycleNetSpending,
                  valueStyle: theme.textTheme.bodySmall!.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                )
              else
                Text(title, style: titleStyle),
              const SizedBox(height: 7),
              for (final item in visible) ...<Widget>[
                const Divider(height: 1),
                _summaryRow(context, item),
              ],
              if (widget.items.length > 2)
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    key: const Key('home_credit_show_all'),
                    onPressed: () => setState(() => _showAll = !_showAll),
                    child: Text(
                      _showAll
                          ? l10n.homeCreditCollapse
                          : l10n.homeCreditExpand,
                    ),
                  ),
                ),
            ],
          ),
        ),
        if (selected.isNotEmpty) ...<Widget>[
          const SizedBox(height: 8),
          CreditAccountCycleCard(
            creditAccount: selected.first.account,
            overview: selected.first.overview,
            childAccounts: selected.first.childAccounts,
            onTap: () => Navigator.of(context).push<void>(
              MaterialPageRoute<void>(
                builder: (context) => CreditAccountDetailPage(
                  parentId: selected.first.account.id,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  /// 显示 [item] 的账期摘要。首行净消费与卡名同字号。
  /// 次行金额与待还或欠款说明同字号，并在有已出账待还时附上到期日。
  ///
  /// 两项金额共用控制器算好的账期快照和展示币种。提前还款会降低欠款，
  /// 但不会减少净消费；缺少账期规则或汇率时只说明原因，避免把未知金额显示为零。
  /// [context] 提供主题和本地化文案，点击整行可展开或收起该账户的完整账期卡片。
  Widget _summaryRow(BuildContext context, _HomeCreditItem item) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final snapshot = item.overview;
    final hasBilled = (snapshot?.billedOutstanding ?? 0) > 0;
    // 缺少规则或汇率时不格式化部分合计；金额有效时遵循本账本的币种显示偏好。
    final spending = snapshot == null || snapshot.missingConversion
        ? null
        : formatUserMoney(snapshot.netSpending, item.account.currencyCode);
    final accountNameStyle = theme.textTheme.titleMedium!.copyWith(
      fontWeight: FontWeight.w700,
    );
    final captionStyle = theme.textTheme.bodySmall!.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return InkWell(
      key: Key('home_credit_summary_${item.account.id}'),
      onTap: () => setState(() {
        _selectedId = _selectedId == item.account.id ? null : item.account.id;
      }),
      child: Semantics(
        button: true,
        expanded: _selectedId == item.account.id,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              _summaryLine(
                label: item.account.name,
                labelStyle: accountNameStyle,
                value: spending ?? l10n.notSet,
                valueSemanticsLabel: spending == null
                    ? null
                    : '${l10n.creditCycleNetSpending} $spending',
                valueStyle: spending == null ? captionStyle : accountNameStyle,
              ),
              const SizedBox(height: 4),
              if (snapshot == null || snapshot.missingConversion)
                Text(
                  snapshot == null
                      ? l10n.creditCycleSetupHint
                      : l10n.creditCycleMissingRate,
                  style: captionStyle,
                )
              else
                _summaryLine(
                  label: hasBilled
                      ? l10n.homeCreditBilledDueOn(
                          l10n.dateMonthDay(snapshot.dueDate),
                        )
                      : l10n.creditCycleCurrentDebt,
                  labelStyle: captionStyle,
                  value: formatUserMoney(
                    hasBilled
                        ? snapshot.billedOutstanding
                        : snapshot.currentCycleDebt,
                    item.account.currencyCode,
                  ),
                  valueStyle: captionStyle.copyWith(
                    color: theme.colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// 排列摘要中的两段文字。[label] 是左侧标题、卡名或还款说明，[value] 是右侧文字或金额。
  /// 使用 [labelStyle]、[valueStyle] 和系统实际字号测量整行，放不下时将右侧文字
  /// 移到下一行并保持靠右。[valueSemanticsLabel] 可为读屏补上共享表头中的金额含义。
  Widget _summaryLine({
    required String label,
    required TextStyle labelStyle,
    required String value,
    required TextStyle valueStyle,
    String? valueSemanticsLabel,
  }) {
    const gap = 8.0;
    return LayoutBuilder(
      builder: (context, constraints) {
        final labelText = Text(label, style: labelStyle);
        final valueText = Text(
          value,
          style: valueStyle,
          textAlign: TextAlign.end,
          semanticsLabel: valueSemanticsLabel,
        );
        if (_homeTextWidth(context, label, labelStyle) +
                gap +
                _homeTextWidth(context, value, valueStyle) >
            constraints.maxWidth) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [labelText, valueText],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Expanded(child: labelText),
            const SizedBox(width: gap),
            valueText,
          ],
        );
      },
    );
  }
}

/// 首页信用主体账期概览卡。
///
/// 卡片刻意把“净消费”“当前账期欠款”“已出账待还”和“总欠款”拆成四个指标；
/// 提前还款只改变欠款，不改写消费，避免把上期还款误算成本期负消费。
class CreditAccountCycleCard extends StatelessWidget {
  const CreditAccountCycleCard({
    super.key,
    required this.creditAccount,
    required this.overview,
    required this.childAccounts,
    required this.onTap,
  });

  final CreditAccount creditAccount;
  final CreditCycleOverview? overview;
  final List<Account> childAccounts;
  final VoidCallback onTap;

  /// 渲染信用主体卡片；未设置账单日时展示明确配置入口，不用虚构账期日期。
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final snapshot = overview;
    final childCodes = childAccounts
        .map((item) => item.currencyCode)
        .toSet()
        .join(' · ');
    return VeriCard(
      key: Key('home_credit_cycle_${creditAccount.id}'),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      creditAccount.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      snapshot == null
                          ? l10n.creditCycleSetupHint
                          : l10n.creditCycleRange(
                              l10n.dateMonthDay(snapshot.cycle.start),
                              l10n.dateMonthDay(snapshot.cycle.end),
                            ),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: 0.56),
                      ),
                    ),
                  ],
                ),
              ),
              if (childCodes.isNotEmpty)
                Text(
                  childCodes,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.52),
                  ),
                ),
              const SizedBox(width: 6),
              const Icon(Icons.chevron_right_rounded),
            ],
          ),
          if (snapshot != null) ...<Widget>[
            const SizedBox(height: 12),
            if (snapshot.missingConversion)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(
                  l10n.creditCycleMissingRate,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: veriSemantic(context, veriWarning),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            Row(
              children: <Widget>[
                Expanded(
                  child: _CreditCycleMetric(
                    label: l10n.creditCycleNetSpending,
                    value: snapshot.missingConversion
                        ? l10n.notSet
                        : _money(snapshot.netSpending),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _CreditCycleMetric(
                    label: l10n.creditCycleCurrentDebt,
                    value: snapshot.missingConversion
                        ? l10n.notSet
                        : _money(snapshot.currentCycleDebt),
                    highlight: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: <Widget>[
                Expanded(
                  child: _CreditCycleMetric(
                    label: l10n.billedOutstandingLabel,
                    value: snapshot.missingConversion
                        ? l10n.notSet
                        : _money(snapshot.billedOutstanding),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _CreditCycleMetric(
                    label: l10n.creditCycleTotalDebt,
                    value: snapshot.missingConversion
                        ? l10n.notSet
                        : _money(snapshot.totalDebt),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    '${l10n.creditNextStatement}  ${l10n.dateMonthDay(snapshot.nextStatementDate)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                Text(
                  '${l10n.creditDueDateLabel}  ${l10n.dateMonthDay(snapshot.dueDate)}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            if (creditAccount.cycleBudget != null &&
                !snapshot.missingConversion) ...<Widget>[
              const SizedBox(height: 10),
              _CreditCycleBudgetProgress(
                spent: snapshot.netSpending,
                budget: creditAccount.cycleBudget!,
                currencyCode: creditAccount.currencyCode,
              ),
            ],
          ],
        ],
      ),
    );
  }

  /// 按主体币种格式化首页金额，避免多币种子账户各自显示一套不可比较的数字。
  String _money(double amount) =>
      formatUserMoney(amount, creditAccount.currencyCode);
}

/// 信用账期卡片内的单个指标方块。局部组件只服务这张卡，不扩张公共组件 API。
class _CreditCycleMetric extends StatelessWidget {
  const _CreditCycleMetric({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  final String label;
  final String value;
  final bool highlight;

  /// 使用不透明实色容器呈现指标层级，遵守统一设计中“不使用玻璃或渐变”的约定。
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(veriRadiusMd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.56),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleSmall?.copyWith(
              color: highlight
                  ? veriSemantic(context, veriBlue)
                  : theme.colorScheme.onSurface,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

/// 账期预算进度。支出超过预算后明确展示超额金额，而不是把进度条截断后失去信息。
class _CreditCycleBudgetProgress extends StatelessWidget {
  const _CreditCycleBudgetProgress({
    required this.spent,
    required this.budget,
    required this.currencyCode,
  });

  final double spent;
  final double budget;
  final String currencyCode;

  /// 根据支出/预算比绘制进度，并使用语义警告色标记超支。
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final over = spent > budget;
    final ratio = budget <= 0
        ? 0.0
        : (spent / budget).clamp(0.0, 1.0).toDouble();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                l10n.creditCycleBudgetProgress(
                  formatUserMoney(spent, currencyCode),
                  formatUserMoney(budget, currencyCode),
                ),
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
            if (over)
              Text(
                l10n.creditCycleBudgetOver(
                  formatUserMoney(spent - budget, currencyCode),
                ),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: veriSemantic(context, veriWarning),
                  fontWeight: FontWeight.w700,
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(veriRadiusSm),
          child: LinearProgressIndicator(
            value: ratio,
            minHeight: 7,
            backgroundColor: Theme.of(
              context,
            ).colorScheme.surfaceContainerHighest,
            color: over
                ? veriSemantic(context, veriWarning)
                : veriSemantic(context, veriBlue),
          ),
        ),
      ],
    );
  }
}

class SectionHeaderAction extends StatelessWidget {
  const SectionHeaderAction({
    super.key,
    required this.title,
    required this.trailing,
    required this.onTap,
  });

  final String title;
  final String trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(veriRadiusSm),
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Text(
                title,
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
            ),
            if (trailing.isNotEmpty) ...<Widget>[
              Text(
                trailing,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.52),
                ),
              ),
              const SizedBox(width: 6),
            ],
            const _CircleArrow(),
          ],
        ),
      ),
    );
  }
}

/// 走势曲线按所选序列取逐日值（结余=逐日收入−支出）。
List<double> trendSeriesValues(
  HomeTrendSeries series,
  List<LedgerEntry> entries,
  DateWindow window,
) {
  switch (series) {
    case HomeTrendSeries.expense:
      return valuesForTypeInWindow(entries, window, EntryType.expense);
    case HomeTrendSeries.income:
      return valuesForTypeInWindow(entries, window, EntryType.income);
    case HomeTrendSeries.net:
      final income = valuesForTypeInWindow(entries, window, EntryType.income);
      final expense = valuesForTypeInWindow(entries, window, EntryType.expense);
      return <double>[
        for (var i = 0; i < income.length; i++) income[i] - expense[i],
      ];
  }
}

Color _trendSeriesColor(HomeTrendSeries series, Brightness brightness) {
  switch (series) {
    case HomeTrendSeries.expense:
      return veriSemanticFor(brightness, veriExpense);
    case HomeTrendSeries.income:
      return veriSemanticFor(brightness, veriIncome);
    case HomeTrendSeries.net:
      return veriSemanticFor(brightness, veriBlue);
  }
}

/// 走势气泡里单日数值的文案：支出显示为负（`-x`）、收入为正（`+x`）、结余带正负号。
String _trendSeriesValueText(HomeTrendSeries series, double value) {
  switch (series) {
    case HomeTrendSeries.expense:
      return formatExpenseAmount(value);
    case HomeTrendSeries.income:
      return formatSignedAmount(value);
    case HomeTrendSeries.net:
      return formatSignedAmount(value);
  }
}

/// 测量 [text] 以 [style] 排成一行的宽度。概览和信用摘要都使用 [context] 的
/// 文字方向、语言与系统字号，避免用字符数量猜测金额是否能放下。
double _homeTextWidth(BuildContext context, String text, TextStyle style) {
  final painter = TextPainter(
    text: TextSpan(
      text: text,
      style: DefaultTextStyle.of(context).style.merge(style),
    ),
    textDirection: Directionality.of(context),
    textScaler: MediaQuery.textScalerOf(context),
    locale: Localizations.localeOf(context),
    maxLines: 1,
  )..layout();
  final width = painter.width;
  painter.dispose();
  return width;
}

class HomeTrendPanel extends StatelessWidget {
  const HomeTrendPanel({
    super.key,
    required this.window,
    required this.config,
    required this.metricContext,
    required this.chartValues,
    required this.currencyCode,
    required this.onTap,
  });

  final DateWindow window;
  final HomeTrendConfig config;
  final HomeMetricContext metricContext;
  final List<double> chartValues;
  final String currencyCode;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = Theme.of(context).colorScheme.onSurface;
    final mutedColor = textColor.withValues(
      alpha: veriUnifiedDesignPreview
          ? 0.68
          : isDark
          ? 0.62
          : 0.52,
    );

    final bigValue = computeHomeMetric(config.big, metricContext);
    final bigColor = homeMetricColor(
      config.big,
      bigValue,
      mutedColor,
      Theme.of(context).brightness,
    );
    final pillValue = computeHomeMetric(config.pill, metricContext);
    final pillColor = homeMetricColor(
      config.pill,
      pillValue,
      mutedColor,
      Theme.of(context).brightness,
    );

    final title = config.title.isEmpty ? l10n.trendDefaultTitle : config.title;
    final seriesColor = isZeroAmount(chartValues.fold<double>(0, math.max))
        ? mutedColor
        : _trendSeriesColor(config.series, Theme.of(context).brightness);
    final seriesLabel = homeTrendSeriesLabel(l10n, config.series);
    final bigText = formatHomeMetric(config.big, bigValue);
    final bigLabel = homeMetricLabel(l10n, config.big);
    final pillLabel = homeMetricLabel(l10n, config.pill);
    final pillText = formatHomeMetric(config.pill, pillValue);
    final labelStyle = Theme.of(context).textTheme.labelSmall!.copyWith(
      color: mutedColor,
      fontWeight: FontWeight.w700,
    );
    final bigStyle =
        (veriUnifiedDesignPreview
                ? Theme.of(context).textTheme.displayMedium!
                : Theme.of(context).textTheme.displaySmall!)
            .copyWith(color: bigColor, fontWeight: FontWeight.w800);
    final pillStyle = Theme.of(context).textTheme.labelSmall!.copyWith(
      color: pillColor,
      fontWeight: FontWeight.w800,
    );
    final tileStyle = Theme.of(
      context,
    ).textTheme.titleSmall!.copyWith(fontWeight: FontWeight.w800);
    final metrics = [config.card1, config.card2, config.card3];

    return VeriCard(
      compact: veriUnifiedDesignPreview,
      onTap: onTap,
      quietTap: true,
      padding: veriUnifiedDesignPreview
          ? const EdgeInsets.symmetric(horizontal: 14, vertical: 12)
          : const EdgeInsets.fromLTRB(14, 13, 14, 12),
      child: RepaintBoundary(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      if (!veriUnifiedDesignPreview)
                        Text(
                          window.label,
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(
                                color: mutedColor,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                      if (!veriUnifiedDesignPreview) const SizedBox(height: 2),
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                ),
                if (veriUnifiedDesignPreview)
                  Expanded(
                    child: Text(
                      window.label,
                      textAlign: TextAlign.right,
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: mutedColor),
                    ),
                  )
                else
                  Flexible(child: MoneyUnitLabel(currencyCode: currencyCode)),
                const SizedBox(width: 8),
                const _CircleArrow(),
              ],
            ),
            const SizedBox(height: 10),
            LayoutBuilder(
              builder: (context, constraints) {
                final primary = Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(bigLabel, style: labelStyle),
                    const SizedBox(height: 2),
                    SizedBox(
                      width: double.infinity,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          bigText,
                          key: const Key('home_primary_amount'),
                          maxLines: 1,
                          softWrap: false,
                          style: bigStyle,
                        ),
                      ),
                    ),
                  ],
                );
                final pill = ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: constraints.maxWidth),
                  child: Container(
                    key: const Key('home_summary_pill'),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: pillColor.withValues(alpha: isDark ? 0.16 : 0.10),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Wrap(
                      alignment: WrapAlignment.end,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 4,
                      runSpacing: 2,
                      children: [
                        Text(pillLabel, style: pillStyle),
                        ConstrainedBox(
                          constraints: BoxConstraints(
                            maxWidth: math.max(0, constraints.maxWidth - 16),
                          ),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerRight,
                            child: Text(
                              pillText,
                              key: const Key('home_summary_amount'),
                              maxLines: 1,
                              softWrap: false,
                              style: pillStyle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
                final primaryWidth = math.max(
                  _homeTextWidth(context, bigText, bigStyle),
                  _homeTextWidth(context, bigLabel, labelStyle),
                );
                final pillWidth =
                    _homeTextWidth(context, pillLabel, pillStyle) +
                    _homeTextWidth(context, pillText, pillStyle) +
                    20;
                // 先换行保留正常字号；特别长的金额再按整行宽度缩放，不省略小数。
                if (primaryWidth + pillWidth + 8 <= constraints.maxWidth) {
                  return Row(
                    key: const Key('home_primary_metrics'),
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(child: primary),
                      const SizedBox(width: 8),
                      pill,
                    ],
                  );
                }
                return Column(
                  key: const Key('home_primary_metrics'),
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    primary,
                    const SizedBox(height: 6),
                    Align(alignment: Alignment.centerRight, child: pill),
                  ],
                );
              },
            ),
            const SizedBox(height: 10),
            LayoutBuilder(
              builder: (context, constraints) {
                final minTileWidth = metrics.fold<double>(88, (width, metric) {
                  final text = formatHomeMetric(
                    metric,
                    computeHomeMetric(metric, metricContext),
                  );
                  return math.max(
                    width,
                    _homeTextWidth(context, text, tileStyle) + 18,
                  );
                });
                final columns =
                    ((constraints.maxWidth + 8) / (minTileWidth + 8))
                        .floor()
                        .clamp(1, metrics.length);
                return Column(
                  children: [
                    for (
                      var offset = 0;
                      offset < metrics.length;
                      offset += columns
                    ) ...[
                      if (offset != 0) const SizedBox(height: 8),
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            for (
                              var column = 0;
                              column < columns;
                              column++
                            ) ...[
                              if (column != 0) const SizedBox(width: 8),
                              Expanded(
                                child: offset + column < metrics.length
                                    ? _MetricTile(
                                        key: Key(
                                          'home_metric_${offset + column + 1}',
                                        ),
                                        metric: metrics[offset + column],
                                        metricContext: metricContext,
                                        dark: isDark,
                                        mutedColor: mutedColor,
                                      )
                                    : const SizedBox.shrink(),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: veriUnifiedDesignPreview ? 96 : 138,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(2, 6, 2, 0),
                // 图表区域自行响应点击展示数据,不触发卡片跳转。
                child: InteractiveTrendChart(
                  color: seriesColor,
                  values: chartValues,
                  xLabels: sparseLabelsForWindow(window),
                  yLabels: reportAxisLabels(
                    chartValues.map((v) => v.abs()).fold(0, math.max),
                  ),
                  labelColor: mutedColor,
                  glow: isDark && !veriUnifiedDesignPreview,
                  tooltipOf: (index) {
                    final day = window.days[index];
                    return ChartTooltip(
                      title: l10n.dateMonthDay(day),
                      lines: <ChartTooltipLine>[
                        ChartTooltipLine(
                          text:
                              '$seriesLabel ${_trendSeriesValueText(config.series, chartValues[index])}',
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 走势卡片里的一个可自定义小卡片：展示某个指标的名称与数值。
class _MetricTile extends StatelessWidget {
  const _MetricTile({
    super.key,
    required this.metric,
    required this.metricContext,
    required this.dark,
    required this.mutedColor,
  });

  final HomeMetric metric;
  final HomeMetricContext metricContext;
  final bool dark;
  final Color mutedColor;

  @override
  Widget build(BuildContext context) {
    final value = computeHomeMetric(metric, metricContext);
    final color = homeMetricColor(
      metric,
      value,
      mutedColor,
      Theme.of(context).brightness,
    );
    return _TrendMetric(
      label: homeMetricLabel(AppLocalizations.of(context), metric),
      value: formatHomeMetric(metric, value),
      color: color,
      dark: dark,
    );
  }
}

class _TrendMetric extends StatelessWidget {
  const _TrendMetric({
    required this.label,
    required this.value,
    required this.color,
    required this.dark,
  });

  final String label;
  final String value;
  final Color color;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
      decoration: BoxDecoration(
        color: dark
            ? color.withValues(alpha: 0.14)
            : color.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(veriRadiusSm),
        border: Border.all(
          color: dark
              ? color.withValues(alpha: 0.18)
              : color.withValues(alpha: 0.08),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: Theme.of(
                context,
              ).colorScheme.onSurface.withValues(alpha: 0.50),
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                maxLines: 1,
                softWrap: false,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: dark ? Colors.white.withValues(alpha: 0.86) : color,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BudgetPanel extends StatelessWidget {
  const BudgetPanel({
    super.key,
    required this.month,
    required this.window,
    required this.expense,
    required this.budget,
    required this.categoryRisk,
    required this.currencyCode,
    required this.onTap,
  });

  /// 预算周期的键月（预算存储键）。
  final DateTime month;

  /// 当期预算周期窗口（自然月时即该月），决定剩余天数与标题日期范围。
  final DateWindow window;

  final double expense;
  final double budget;
  final CategoryBudgetSnapshot? categoryRisk;
  final String currencyCode;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // 未设预算（budget<=0）显示 0；设了预算则超支时显示负数（与预算页口径一致）。
    final remaining = budget <= 0 ? 0.0 : budget - expense;
    final overspent = remaining < 0;
    final today = dateOnly(DateTime.now());
    final daysInCycle = window.days.length;
    final remainingDays = window.days
        .where((day) => !day.isBefore(today))
        .length
        .clamp(1, daysInCycle);
    final ratio = budget <= 0 ? 0.0 : (expense / budget).clamp(0, 1).toDouble();
    // 自定义预算周期时标题展示日期范围，避免「N月预算」误导。
    final cyclic = VeriFinScope.of(context).budgetCycleIsCustom;
    final title = cyclic
        ? AppLocalizations.of(
            context,
          ).budgetCycleRange(window.start, window.end)
        : AppLocalizations.of(context).monthBudgetTitle(month);

    return VeriCard(
      compact: veriUnifiedDesignPreview,
      onTap: onTap,
      quietTap: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              MoneyUnitLabel(currencyCode: currencyCode),
              const SizedBox(width: 8),
              const _CircleArrow(),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              Expanded(
                child: BudgetSideStat(
                  label: AppLocalizations.of(context).entryTypeExpense,
                  value: formatExpenseAmount(expense),
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
              SizedBox(
                width: 132,
                height: 132,
                child: Stack(
                  alignment: Alignment.center,
                  children: <Widget>[
                    SizedBox(
                      width: 116,
                      height: 116,
                      child: CustomPaint(
                        painter: BudgetRingPainter(
                          value: ratio,
                          trackColor: Theme.of(context)
                              .colorScheme
                              .surfaceContainerHighest
                              .withValues(alpha: 0.48),
                          progressColor: budgetProgressColor(
                            budget,
                            budget - expense,
                            ratio,
                            Theme.of(context).brightness,
                          ),
                        ),
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Text(
                          AppLocalizations.of(context).budgetRemaining,
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurface.withValues(alpha: 0.45),
                              ),
                        ),
                        Text(
                          formatAmount(remaining),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                fontWeight: FontWeight.w800,
                                color: overspent
                                    ? veriSemantic(context, veriExpense)
                                    : null,
                              ),
                        ),
                        Text(
                          '${(ratio * 100).toStringAsFixed(0)}%',
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurface.withValues(alpha: 0.45),
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Expanded(
                child: BudgetSideStat(
                  label: AppLocalizations.of(context).budgetDailyRemaining,
                  // 超支时可分配日均为 0（负的日均无实际意义）。
                  value: formatAmount(
                    (remaining < 0 ? 0.0 : remaining) / remainingDays,
                  ),
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Center(
            child: Text(
              AppLocalizations.of(
                context,
              ).budgetTotalLabel(formatAmount(budget)),
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.44),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          if (categoryRisk != null) ...<Widget>[
            const SizedBox(height: 8),
            _HomeBudgetRiskBanner(snapshot: categoryRisk!),
          ],
        ],
      ),
    );
  }
}

class _CircleArrow extends StatelessWidget {
  const _CircleArrow();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: veriRoyal.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: const Icon(Icons.chevron_right, size: 17, color: veriRoyal),
    );
  }
}

class IncomeExpenseStatsPage extends StatefulWidget {
  const IncomeExpenseStatsPage({super.key});

  @override
  State<IncomeExpenseStatsPage> createState() => _IncomeExpenseStatsPageState();
}

/// 收支统计的视图档位：周 / 月 / 季按天描点，年按 12 个月描点。
enum _StatPeriod { week, month, quarter, year }

class _IncomeExpenseStatsPageState extends State<IncomeExpenseStatsPage> {
  DateTime _focusDate = DateTime.now();
  EntryType _type = EntryType.expense;
  _StatPeriod _period = _StatPeriod.month;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final controller = VeriFinScope.of(context);
    final isYear = _period == _StatPeriod.year;
    // 年视图无「按天」窗口，用 12 个月聚合；其余按天窗口。
    final window = isYear ? null : _windowForPeriod();
    final scopedByType = controller.statisticsEntries
        .where((entry) => entry.type == _type)
        .toList();

    final List<LedgerEntry> rangeEntries;
    final List<double> chartValues;
    final List<String> chartXLabels;
    if (isYear) {
      rangeEntries = scopedByType
          .where((entry) => entry.occurredAt.year == _focusDate.year)
          .toList();
      chartValues = monthlyNetValuesForType(
        scopedByType,
        _focusDate.year,
        _type,
      );
      chartXLabels = List<String>.generate(12, (i) => '${i + 1}');
    } else {
      rangeEntries = entriesInWindow(scopedByType, window!);
      chartValues = valuesForTypeInWindow(rangeEntries, window, _type);
      chartXLabels = _period == _StatPeriod.week
          ? labelsForWindow(window)
          : sparseLabelsForWindow(
              window,
              interval: _period == _StatPeriod.quarter ? 15 : 5,
              anchorToWindowStart: _period == _StatPeriod.quarter,
            );
    }

    final total = sumByType(rangeEntries, _type);
    final statRows = isYear
        ? _monthlyStatRows(rangeEntries, _focusDate.year, total)
        : _periodDayRows(rangeEntries, window!, total);
    final mutedColor = Theme.of(
      context,
    ).colorScheme.onSurface.withValues(alpha: 0.52);
    final totalColor = isZeroAmount(total)
        ? mutedColor
        : colorForType(context, _type);
    final totalText = switch (_type) {
      EntryType.expense => formatExpenseAmount(total),
      EntryType.income => formatIncomeAmount(total),
      EntryType.transfer => formatAmount(total),
      EntryType.refund => formatIncomeAmount(total),
    };

    String amountTextOf(double value) => switch (_type) {
      EntryType.expense => formatExpenseAmount(value),
      EntryType.income => formatSignedAmount(value),
      EntryType.transfer => formatAmount(value),
      EntryType.refund => formatSignedAmount(value),
    };

    return Scaffold(
      body: SafeArea(
        child: VeriPage(
          missingCurrencies: VeriFinScope.of(
            context,
          ).missingStatisticsCurrencies,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(14, 8, 14, 28),
            children: <Widget>[
              VeriHeader(
                title: l10n.incomeExpenseTitle,
                subtitle: currencyUnitSubtitle(
                  l10n,
                  null,
                  controller.activeBook.baseCurrencyCode,
                ),
                showBack: true,
                actions: <Widget>[
                  HeaderAction(
                    key: const Key('trend_customize'),
                    icon: Icons.edit_outlined,
                    tooltip: l10n.trendCustomizeEntry,
                    onPressed: () {
                      Navigator.of(context).push<void>(
                        MaterialPageRoute<void>(
                          builder: (context) => const HomeMetricsSettingsPage(),
                        ),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 8),
              VeriSegmentedControl<_StatPeriod>(
                values: _StatPeriod.values,
                selected: _period,
                labelOf: (period) => switch (period) {
                  _StatPeriod.week => l10n.statPeriodWeek,
                  _StatPeriod.month => l10n.statPeriodMonth,
                  _StatPeriod.quarter => l10n.statPeriodQuarter,
                  _StatPeriod.year => l10n.statPeriodYear,
                },
                onChanged: (period) => setState(() => _period = period),
              ),
              const SizedBox(height: 8),
              Row(
                children: <Widget>[
                  // 季度等较长范围文案与右侧类型筛选同排时可能只差数像素溢出；
                  // 让日期切换器优先占剩余宽度，不压缩筛选按钮的可点击区域。
                  Flexible(
                    child: MonthSwitcher(
                      label: _rangeLabel(l10n, window),
                      onPrevious: () => _shiftFocus(-1),
                      onNext: () => _shiftFocus(1),
                    ),
                  ),
                  const SizedBox(width: 8),
                  VeriAnchoredChoice<EntryType>(
                    values: EntryType.userSelectable,
                    selected: _type,
                    idOf: (value) => 'stats_type_${value.name}',
                    labelOf: (value) => value.label(l10n),
                    iconOf: (value) => switch (value) {
                      EntryType.expense => Icons.arrow_upward_rounded,
                      EntryType.income => Icons.arrow_downward_rounded,
                      EntryType.transfer => Icons.swap_horiz_rounded,
                      EntryType.refund => Icons.undo_rounded,
                    },
                    onSelected: (value) => setState(() => _type = value),
                    semanticLabel: l10n.statTypeTitle,
                    builder: (context, openMenu, menuOpen) =>
                        FilterPill(label: _type.label(l10n), onTap: openMenu),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              VeriCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '${_rangeLabel(l10n, window)} ${_type.label(l10n)}',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      totalText,
                      style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: totalColor,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 180,
                      child: InteractiveTrendChart(
                        color: totalColor,
                        values: chartValues,
                        xLabels: chartXLabels,
                        yLabels: reportAxisLabels(
                          chartValues.fold(0, math.max),
                        ),
                        labelColor: Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: 0.50),
                        tooltipOf: (index) {
                          final value = chartValues[index];
                          final title = isYear
                              ? l10n.monthNumber(index + 1)
                              : l10n.dateMonthDay(window!.days[index]);
                          return ChartTooltip(
                            title: title,
                            lines: <ChartTooltipLine>[
                              ChartTooltipLine(
                                text:
                                    '${_type.label(l10n)} ${amountTextOf(value)}',
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              VeriCard(
                child: Column(
                  children: <Widget>[
                    if (statRows.isEmpty)
                      EmptyState(
                        icon: Icons.bar_chart_outlined,
                        title: l10n.homeNoStatsTitle,
                        description: l10n.homeNoStatsDesc,
                      )
                    else
                      for (final row in statRows.indexed) ...<Widget>[
                        _DailyStatTile(
                          row: row.$2,
                          type: _type,
                          onTap: () => _openStatRow(row.$2),
                        ),
                        if (row.$1 != statRows.length - 1) const Divider(),
                      ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  DateWindow _windowForPeriod() => switch (_period) {
    _StatPeriod.week => weekWindowFor(_focusDate),
    _StatPeriod.quarter => quarterWindowFor(_focusDate),
    _StatPeriod.year => monthWindowFor(_focusDate), // 年视图不用此窗口
    _StatPeriod.month => monthWindowFor(_focusDate),
  };

  /// 顶部前后翻页：按当前档位步进（周±7 天、月±1 月、季±3 月、年±1 年）。
  void _shiftFocus(int direction) {
    setState(() {
      _focusDate = switch (_period) {
        _StatPeriod.week => DateTime(
          _focusDate.year,
          _focusDate.month,
          _focusDate.day + direction * 7,
        ),
        _StatPeriod.month => DateTime(
          _focusDate.year,
          _focusDate.month + direction,
        ),
        _StatPeriod.quarter => DateTime(
          _focusDate.year,
          _focusDate.month + direction * 3,
        ),
        _StatPeriod.year => DateTime(
          _focusDate.year + direction,
          _focusDate.month,
        ),
      };
    });
  }

  String _rangeLabel(AppLocalizations l10n, DateWindow? window) =>
      switch (_period) {
        _StatPeriod.week => window!.label,
        _StatPeriod.month => l10n.yearMonth(_focusDate),
        _StatPeriod.quarter => l10n.statQuarterRange(
          _focusDate.year,
          quarterOfMonth(_focusDate.month),
        ),
        _StatPeriod.year => l10n.yearLabel(_focusDate.year),
      };

  /// 点统计行：按天视图点某天进当天交易明细；按月（年视图）点某月下钻到该月视图。
  void _openStatRow(_DailyStatRow row) {
    if (row.monthly) {
      setState(() {
        _period = _StatPeriod.month;
        _focusDate = DateTime(row.date.year, row.date.month);
      });
      return;
    }
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (context) => TransactionsPage(initialDate: row.date),
      ),
    );
  }
}

class _HomeBudgetRiskBanner extends StatelessWidget {
  const _HomeBudgetRiskBanner({required this.snapshot});

  final CategoryBudgetSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final color = snapshot.overBudget
        ? veriSemantic(context, veriExpense)
        : veriSemantic(context, veriWarning);
    final l10n = AppLocalizations.of(context);
    final text = snapshot.overBudget
        ? l10n.budgetCatOver(
            snapshot.category.label,
            formatAmount(snapshot.spent - snapshot.budget),
          )
        : l10n.budgetCatUsed(
            snapshot.category.label,
            (snapshot.ratio * 100).toStringAsFixed(0),
          );

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(veriRadiusSm),
        border: Border.all(color: color.withValues(alpha: 0.14)),
      ),
      child: Row(
        children: <Widget>[
          Icon(
            snapshot.overBudget
                ? Icons.warning_amber_rounded
                : Icons.error_outline,
            color: color,
            size: 17,
          ),
          const SizedBox(width: 7),
          Expanded(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: color,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DailyStatRow {
  const _DailyStatRow({
    required this.date,
    required this.amount,
    required this.percent,
    required this.count,
    this.monthly = false,
  });

  final DateTime date;
  final double amount;
  final double percent;
  final int count;

  /// true 为「按月」行（年视图），标题显示月份、点击下钻到该月；false 为「按天」行。
  final bool monthly;
}

class _DailyStatTile extends StatelessWidget {
  const _DailyStatTile({required this.row, required this.type, this.onTap});

  final _DailyStatRow row;
  final EntryType type;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final amountColor = colorForType(context, type);
    final amountText = switch (type) {
      EntryType.expense => formatExpenseAmount(row.amount),
      EntryType.income => formatSignedAmount(row.amount),
      EntryType.transfer => formatAmount(row.amount),
      EntryType.refund => formatSignedAmount(row.amount),
    };
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(veriRadiusSm),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 9),
        child: Row(
          children: <Widget>[
            VeriIconBox(
              icon: Icons.calendar_today_outlined,
              color: amountColor,
              size: 28,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    row.monthly
                        ? AppLocalizations.of(
                            context,
                          ).monthNumber(row.date.month)
                        : AppLocalizations.of(context).dateMonthDay(row.date),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${(row.percent * 100).toStringAsFixed(0)}%',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: 0.48),
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: <Widget>[
                Text(
                  amountText,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: amountColor,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  AppLocalizations.of(context).entriesCount(row.count),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.48),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// 按天统计行（周/月/季视图）：遍历窗口内每一天，聚合当天该类型的交易。
List<_DailyStatRow> _periodDayRows(
  List<LedgerEntry> entries,
  DateWindow window,
  double total,
) {
  final rows = <_DailyStatRow>[];
  for (final day in window.days) {
    final dayEntries = entries
        .where((entry) => DateUtils.isSameDay(entry.occurredAt, day))
        .toList();
    if (dayEntries.isEmpty) {
      continue;
    }
    final amount = dayEntries.fold<double>(
      0,
      (sum, entry) => sum + statAmountForEntry(entry),
    );
    rows.add(
      _DailyStatRow(
        date: day,
        amount: amount,
        percent: total <= 0 ? 0 : amount / total,
        count: dayEntries.length,
      ),
    );
  }
  return rows..sort((a, b) => b.date.compareTo(a.date));
}

/// 按月统计行（年视图）：聚合某年 12 个月里有记录的月份。
List<_DailyStatRow> _monthlyStatRows(
  List<LedgerEntry> entries,
  int year,
  double total,
) {
  final rows = <_DailyStatRow>[];
  for (var month = 1; month <= 12; month += 1) {
    final monthEntries = entries
        .where((entry) => entry.occurredAt.month == month)
        .toList();
    if (monthEntries.isEmpty) {
      continue;
    }
    final amount = monthEntries.fold<double>(
      0,
      (sum, entry) => sum + statAmountForEntry(entry),
    );
    rows.add(
      _DailyStatRow(
        date: DateTime(year, month, 1),
        amount: amount,
        percent: total <= 0 ? 0 : amount / total,
        count: monthEntries.length,
        monthly: true,
      ),
    );
  }
  return rows..sort((a, b) => b.date.compareTo(a.date));
}
