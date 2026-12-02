import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:verifin/app/common_widgets.dart';
import 'package:verifin/app/currency_math.dart';
import 'package:verifin/app/models.dart';
import 'package:verifin/main.dart';
import 'package:verifin/pages/home_page.dart';

import 'support/test_harness.dart';

/// 创建首页摘要使用的信用卡。用 [id] 和 [bookId] 区分账户与账本，[name] 是展示名称。
/// [balance] 是原币 [currency] 的期初余额，[statementDay] 留空可模拟未设置账期。
Account _card(
  String id,
  String bookId, {
  required String name,
  double balance = 0,
  String currency = 'CNY',
  int? statementDay = 1,
}) => Account(
  id: id,
  bookId: bookId,
  name: name,
  type: AccountType.creditCard,
  groupId: null,
  initialBalance: balance,
  iconCode: 'credit',
  note: '',
  includeInAssets: true,
  hidden: false,
  currencyCode: currency,
  statementDay: statementDay,
  dueDay: 13,
);

/// 确认 [row] 中以 [label] 开头的指标显示 [amount]。在同一指标内找金额，
/// 即使两项数值都出现，测试也能发现净消费和待还金额被放在对方标题下的问题。
/// 本用例的账本本币为人民币，金额遵循首页当前的单位设置。
void _expectAmount(Finder row, String label, double amount) {
  final metric = find.descendant(
    of: row,
    matching: find.byWidgetPredicate(
      (widget) => widget is DetailInfoRow && widget.label.startsWith(label),
    ),
  );
  expect(
    find.descendant(
      of: metric,
      matching: find.text(formatUserMoney(amount, 'CNY')),
    ),
    findsOneWidget,
  );
}

void main() {
  useTestDatabases();

  testWidgets('首页先显示概览，再用可展开摘要容纳多张信用账户', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(393, 1400);
    addTearDown(tester.view.reset);
    final controller = await makeController();
    for (var index = 1; index <= 3; index++) {
      expect(
        await controller.addAccountDraft(
          _card(
            'credit-$index',
            controller.activeBook.id,
            name: '测试信用卡$index',
            balance: -index * 100,
            statementDay: 25,
          ),
        ),
        isTrue,
      );
    }
    await tester.pumpWidget(VeriFinApp(controller: controller));
    await tester.pumpAndSettle();

    expect(find.text('信用账户 · 3 个'), findsOneWidget);
    expect(find.text('测试信用卡1'), findsNothing);
    expect(find.byType(CreditAccountCycleCard), findsNothing);
    expect(
      tester.getRect(find.byType(HomeTrendPanel)).top,
      lessThan(tester.getRect(find.text('信用账户 · 3 个')).top),
    );

    await tester.tap(find.byKey(const Key('home_credit_show_all')));
    await tester.pumpAndSettle();
    expect(find.text('收起'), findsOneWidget);
    await tester.drag(firstVerticalScrollable(), const Offset(0, -250));
    await tester.pumpAndSettle();
    expect(find.text('测试信用卡1'), findsOneWidget);
    await tester.tap(find.text('测试信用卡1'));
    await tester.pumpAndSettle();
    final detail = find.byType(CreditAccountCycleCard);
    expect(detail, findsOneWidget);
    for (final label in ['本账期净消费', '已出账待还']) {
      expect(
        find.descendant(of: detail, matching: find.text(label)),
        findsOneWidget,
      );
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('收起的信用摘要同时显示上期待还与本期净消费，提前还款只减少欠款', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 852);
    addTearDown(tester.view.reset);
    final controller = await makeController();
    final now = DateTime.now();
    final card = _card(
      'summary',
      controller.activeBook.id,
      name: '测试信用卡',
      balance: -120.45,
    );
    expect(await controller.addAccountDraft(card), isTrue);
    // 每月 1 日出账。旧账单覆盖上月，今天的消费处于当前账期，执行月份不影响断言。
    expect(
      await controller.createBillingStatement(
        account: card,
        statementDate: DateTime(now.year, now.month),
        periodStart: DateTime(now.year, now.month - 1),
        periodEnd: DateTime(now.year, now.month, 0),
        statementAmount: 120.45,
        minimumPayment: 0,
        dueDate: DateTime(now.year, now.month, 13),
        paidAmount: 0,
      ),
      isTrue,
    );
    controller.addEntry(
      LedgerEntry(
        id: 'current-spending',
        bookId: card.bookId,
        accountId: card.id,
        categoryId: controller.categoriesForType(EntryType.expense).first.id,
        type: EntryType.expense,
        amount: 84.75,
        note: '',
        occurredAt: now,
      ),
    );
    await controller.waitForPendingWrites();
    await tester.pumpWidget(VeriFinApp(controller: controller));
    await tester.pumpAndSettle();
    final row = find.byKey(
      Key('home_credit_summary_${controller.creditAccounts.single.id}'),
    );
    await tester.ensureVisible(row);
    await tester.pumpAndSettle();
    expect(find.byType(CreditAccountCycleCard), findsNothing);
    expect(
      find.descendant(of: row, matching: find.textContaining('到期还款')),
      findsOneWidget,
    );
    _expectAmount(row, '已出账待还', 120.45);
    _expectAmount(row, '本账期净消费', 84.75);

    // 先还清上期 120.45，余下 20 元才抵减本期欠款。首页应直接更新且保留消费原额。
    final result = await controller.recordCreditRepayment(
      repaymentEntryId: 'summary-repayment',
      accountId: card.id,
      amount: 140.45,
      occurredAt: now,
    );
    expect(result.isSuccess, isTrue);
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: row, matching: find.textContaining('已出账待还')),
      findsNothing,
    );
    _expectAmount(row, '本账期当前欠款', 64.75);
    _expectAmount(row, '本账期净消费', 84.75);
    expect(tester.takeException(), isNull);
  });

  testWidgets('缺少账期规则或外币汇率时，信用摘要保留提示并隐藏不可计算的金额', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(393, 852);
    addTearDown(tester.view.reset);
    final controller = await makeController();
    final bookId = controller.activeBook.id;
    for (final card in [
      _card('no-rule', bookId, name: '未设账期卡', statementDay: null),
      _card('no-rate', bookId, name: '美元卡', currency: 'USD', balance: -100),
    ]) {
      expect(await controller.addAccountDraft(card), isTrue);
    }
    await tester.pumpWidget(VeriFinApp(controller: controller));
    await tester.pumpAndSettle();
    expect(find.text('设置账单日与还款规则后显示账期概览'), findsOneWidget);
    expect(find.text('部分子账户缺少汇率，合计暂不展示'), findsOneWidget);
    expect(find.text('本账期净消费'), findsNothing);
    expect(find.text('本账期当前欠款'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
