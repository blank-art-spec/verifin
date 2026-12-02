import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:verifin/app/app_theme.dart';
import 'package:verifin/app/currency_math.dart';
import 'package:verifin/app/models.dart';
import 'package:verifin/app/veri_fin_scope.dart';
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

/// 由 [tester] 找到 [text] 对应的排版对象，返回继承文字样式和系统缩放后使用的字号。
double _renderedFontSize(WidgetTester tester, Finder text) {
  final richText = find.descendant(of: text, matching: find.byType(RichText));
  final paragraph = tester.renderObject<RenderParagraph>(richText);
  return paragraph.textScaler.scale(paragraph.text.style!.fontSize!);
}

/// 用 [tester] 检查 [row] 内属于 [name] 的净消费 [spending] 与次要金额 [debt]。
/// [status] 是已出账或本期欠款的可见标签；两项金额都必须完整显示，
/// 首排净消费另外提供读屏标签，避免只读出数字而无法区分账务含义。
void _expectSummaryAmounts(
  WidgetTester tester,
  Finder row, {
  required String name,
  required double spending,
  required String status,
  required double debt,
}) {
  final spendingText = formatUserMoney(spending, 'CNY');
  final primary = find.descendant(of: row, matching: find.text(spendingText));
  final secondary = find.descendant(
    of: row,
    matching: find.textContaining(formatUserMoney(debt, 'CNY')),
  );
  expect(primary, findsOneWidget);
  expect(secondary, findsOneWidget);
  // 首排的金额要与同一账户名称等大，次排的欠款金额仍沿用正文样式。
  final nameText = find.descendant(of: row, matching: find.text(name));
  expect(
    _renderedFontSize(tester, primary),
    _renderedFontSize(tester, nameText),
  );
  final textTheme = Theme.of(tester.element(primary)).textTheme;
  expect(
    tester.widget<Text>(secondary).style?.fontSize,
    textTheme.bodyMedium!.fontSize,
  );
  expect(
    tester.widget<Text>(primary).semanticsLabel,
    allOf(contains('本账期净消费'), contains(spendingText)),
  );
  final statusText = find.descendant(
    of: row,
    matching: find.textContaining(status),
  );
  expect(statusText, findsOneWidget);
  expect(tester.getRect(nameText).overlaps(tester.getRect(primary)), isFalse);
  expect(
    tester.getBottomRight(primary).dy,
    lessThanOrEqualTo(tester.getTopLeft(statusText).dy + 0.5),
  );
  expect(
    tester.getBottomRight(primary).dy,
    lessThanOrEqualTo(tester.getTopLeft(secondary).dy + 0.5),
  );
  final bounds = tester.getRect(row);
  for (final amount in [primary, secondary]) {
    final richText = find.descendant(
      of: amount,
      matching: find.byType(RichText),
    );
    final paragraph = tester.renderObject<RenderParagraph>(richText);
    expect(paragraph.didExceedMaxLines, isFalse);
    final rect = tester.getRect(richText);
    expect(rect.left, greaterThanOrEqualTo(bounds.left - 0.5));
    expect(rect.right, lessThanOrEqualTo(bounds.right + 0.5));
  }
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
    final header = find.text('本账期净消费');
    expect(header, findsOneWidget);
    final countRect = tester.getRect(find.text('信用账户 · 3 个'));
    final headerRect = tester.getRect(header);
    expect(countRect.right, lessThanOrEqualTo(headerRect.left));
    expect(
      headerRect.center.dy,
      inInclusiveRange(countRect.top, countRect.bottom),
    );
    expect(find.text('测试信用卡1'), findsNothing);
    expect(find.byType(CreditAccountCycleCard), findsNothing);
    expect(
      tester.getRect(find.byType(HomeTrendPanel)).top,
      lessThan(tester.getRect(find.text('信用账户 · 3 个')).top),
    );

    await tester.tap(find.byKey(const Key('home_credit_show_all')));
    await tester.pumpAndSettle();
    expect(find.text('收起'), findsOneWidget);
    expect(header, findsOneWidget);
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

  for (final largeText in [false, true]) {
    testWidgets('收起的信用摘要同时显示上期待还与本期净消费，提前还款只减少欠款（大字号 $largeText）', (
      tester,
    ) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(largeText ? 360 : 393, 852);
      addTearDown(tester.view.reset);
      tester.platformDispatcher.textScaleFactorTestValue = largeText ? 1.6 : 1;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final controller = await makeController();
      if (largeText) {
        // 最近交易另有自己的行布局；用面板设置关闭它，让超长金额的断言只针对信用摘要。
        expect(
          controller.setPanelEnabled(PanelPageKind.home, 'recent', false),
          isTrue,
        );
      }
      controller.setMoneyDisplayPreferences(
        unitStyle: MoneyUnitStyle.code,
        hideInSingleCurrency: false,
      );
      final now = DateTime.now();
      final spending = largeText ? 1234567.75 : 84.75;
      final card = _card(
        'summary',
        controller.activeBook.id,
        name: largeText ? '测试银行个人外币旅行白金主信用账户' : '测试信用卡',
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
          amount: spending,
          note: '',
          occurredAt: now,
        ),
      );
      await controller.waitForPendingWrites();
      // 大字号用例单独挂载真实首页，避免根导航预加载的相邻资产页参与本次布局检查。
      // 常规字号仍从完整应用进入，两种情况均保留真实主题、语言和控制器通知。
      await tester.pumpWidget(
        largeText
            ? VeriFinScope(
                controller: controller,
                child: zhMaterialApp(
                  theme: buildVeriFinTheme(Brightness.light),
                  home: const Scaffold(body: SafeArea(child: HomePage())),
                ),
              )
            : VeriFinApp(controller: controller),
      );
      await tester.pumpAndSettle();
      final row = find.byKey(
        Key('home_credit_summary_${controller.creditAccounts.single.id}'),
      );
      await tester.ensureVisible(row);
      await tester.pumpAndSettle();
      expect(find.byType(CreditAccountCycleCard), findsNothing);
      expect(
        find.descendant(
          of: row,
          matching: find.text('已出账待还 · ${now.month}月13日到期'),
        ),
        findsOneWidget,
      );
      _expectSummaryAmounts(
        tester,
        row,
        name: card.name,
        spending: spending,
        status: '已出账待还',
        debt: 120.45,
      );
      if (!largeText) {
        final nameRect = tester.getRect(
          find.descendant(of: row, matching: find.text(card.name)),
        );
        final amountRect = tester.getRect(
          find.descendant(
            of: row,
            matching: find.text(formatUserMoney(spending, 'CNY')),
          ),
        );
        expect(
          amountRect.center.dy,
          inInclusiveRange(nameRect.top, nameRect.bottom),
        );
        expect(nameRect.right, lessThanOrEqualTo(amountRect.left));
      }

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
      _expectSummaryAmounts(
        tester,
        row,
        name: card.name,
        spending: spending,
        status: '本账期当前欠款',
        debt: spending - 20,
      );
      expect(tester.takeException(), isNull);
    });
  }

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
