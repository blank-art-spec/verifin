import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:verifin/app/auto_capture/capture_parser.dart';
import 'package:verifin/app/common_widgets.dart';
import 'package:verifin/app/models.dart';
import 'package:verifin/app/veri_fin_controller.dart';
import 'package:verifin/app/veri_fin_scope.dart';
import 'package:verifin/local_storage/local_storage.dart';
import 'package:verifin/main.dart';
import 'package:verifin/pages/auto_capture_page.dart';
import 'package:verifin/pages/credit_repayment_page.dart';
import 'package:verifin/pages/entry_detail_page.dart';

import 'support/in_memory_ledger_repository.dart';
import 'support/test_harness.dart';

Future<void> _openCaptureReview(
  WidgetTester tester,
  VeriFinController controller,
) async {
  await tester.pumpWidget(
    VeriFinScope(
      controller: controller,
      child: zhMaterialApp(home: const AutoCapturePage()),
    ),
  );
  await tester.pumpAndSettle();
  final review = find.text('复核记账');
  await tester.scrollUntilVisible(
    review,
    180,
    scrollable: firstVerticalScrollable(),
  );
  await Scrollable.ensureVisible(tester.element(review), alignment: 0.5);
  await tester.pumpAndSettle();
  await tester.tap(review);
  await tester.pumpAndSettle();
}

void main() {
  useTestDatabases();

  const card = Account(
    id: 'card',
    bookId: 'default',
    name: '银行信用卡',
    type: AccountType.creditCard,
    groupId: null,
    initialBalance: -100,
    iconCode: 'credit',
    note: '',
    includeInAssets: true,
    hidden: false,
    cardLast4: '4321',
  );
  final bank = card.copyWith(
    id: 'bank',
    name: '储蓄卡',
    type: AccountType.debitCard,
    initialBalance: 300,
    cardLast4: '5678',
  );
  Future<void> prepareCardBill(VeriFinController c) async {
    expect(await c.addAccountDraft(card), isTrue);
    expect(await c.addAccountDraft(bank), isTrue);
    expect(
      await c.createBillingStatement(
        account: card,
        statementDate: DateTime(2026, 10, 1),
        periodStart: DateTime(2026, 9),
        periodEnd: DateTime(2026, 9, 30),
        statementAmount: 100,
        minimumPayment: 0,
        dueDate: DateTime(2026, 10, 15),
        paidAmount: 0,
      ),
      isTrue,
    );
  }

  testWidgets('自动采集页展示权限开关、状态面板和空队列', (tester) async {
    final controller = await makeController();
    await tester.pumpWidget(
      VeriFinScope(
        controller: controller,
        child: zhMaterialApp(home: const AutoCapturePage()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('自动记账与智能识别'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('支付通知监听'),
      160,
      scrollable: firstVerticalScrollable(),
    );
    expect(find.text('支付通知监听'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('消费短信补充'),
      120,
      scrollable: firstVerticalScrollable(),
    );
    expect(find.text('消费短信补充'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('暂时没有待处理事件'),
      180,
      scrollable: firstVerticalScrollable(),
    );
    expect(find.text('暂时没有待处理事件'), findsOneWidget);
  });

  testWidgets('复核记账会解析已保存但尚无金额的掌上生活通知', (tester) async {
    final store = LocalKeyValueStore();
    store.write('verifin.locale.v1', 'zh');
    final repository = InMemoryLedgerRepository();
    final initial = await VeriFinController.create(
      store,
      repository: repository,
    );
    final bookId = initial.activeBook.id;
    initial.addLedgerBook('旅行账本');
    final targetBookId = initial.activeBook.id;
    initial.switchLedgerBook(bookId);
    await initial.waitForPendingWrites();
    initial.dispose();
    await repository.saveCaptureEvents(<CaptureEvent>[
      captureEventFromInput(
        id: 'cmb-unprocessed',
        bookId: bookId,
        input: RawCaptureInput(
          sourceKind: CaptureSourceKind.notification,
          sourceId: 'cmb-life',
          sourceLabel: '掌上生活',
          sourceEventId: 'cmb-unprocessed',
          rawText: '交易提醒\n您在财付通-遂小狮有一笔2.30人民币的消费已成功，点击查看详情',
          receivedAt: DateTime(2026, 10, 2, 18, 5),
        ),
      ),
    ]);
    final controller = await VeriFinController.create(
      store,
      repository: repository,
    );
    await tester.pumpWidget(
      VeriFinScope(
        controller: controller,
        child: zhMaterialApp(home: const AutoCapturePage()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('复核记账'),
      180,
      scrollable: firstVerticalScrollable(),
    );
    await tester.drag(firstVerticalScrollable(), const Offset(0, -180));
    await tester.pumpAndSettle();
    await tester.tap(find.text('复核记账'));
    await tester.pumpAndSettle();

    expect(controller.captureEvents.single.parsedAmount, 2.30);
    expect(find.byType(EntryDetailPage), findsOneWidget);
    expect(
      tester
          .widget<EntryDetailPage>(find.byType(EntryDetailPage))
          .captureEventId,
      'cmb-unprocessed',
    );
    await tester.tap(find.byKey(const Key('capture_review_book')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('旅行账本'));
    await tester.pumpAndSettle();
    expect(controller.activeBook.id, targetBookId);
    // 仅切换选择不搬移事件，也不创建交易；无目标账户时仍可记为无账户收支。
    expect((await repository.loadCaptureEvents()).single.bookId, bookId);
    expect(await repository.loadEntries(), isEmpty);
    await tester.tap(find.byKey(const Key('save_entry_button')));
    await tester.pumpAndSettle();
    expect(controller.entries.single.bookId, targetBookId);
    expect(controller.entries.single.amount, 2.30);
    expect(controller.entries.single.accountId, isEmpty);
    expect(controller.captureEvents.single.status, CaptureStatus.confirmed);
    expect(controller.captureEvents.single.bookId, targetBookId);
    expect(find.byType(EntryDetailPage), findsNothing);
  });

  testWidgets('复核取消账本选择不改状态，缺统计汇率仍可保存实际原币', (tester) async {
    final store = LocalKeyValueStore();
    store.write('verifin.locale.v1', 'zh');
    final repository = InMemoryLedgerRepository();
    var controller = await VeriFinController.create(
      store,
      repository: repository,
    );
    final sourceBookId = controller.activeBook.id;
    controller.addLedgerBook('美元账本', baseCurrencyCode: 'USD');
    final targetBookId = controller.activeBook.id;
    controller.switchLedgerBook(sourceBookId);
    await controller.waitForPendingWrites();
    final event =
        captureEventFromInput(
          id: 'review-missing-rate',
          bookId: sourceBookId,
          input: RawCaptureInput(
            sourceKind: CaptureSourceKind.notification,
            sourceId: 'test-bank',
            sourceEventId: 'review-missing-rate',
            rawText: '消费2.30人民币',
            receivedAt: DateTime(2026, 10, 2),
          ),
        ).copyWith(
          status: CaptureStatus.pendingReview,
          parsedAmount: 2.30,
          kind: CaptureTransactionKind.expense,
        );
    await repository.saveCaptureEvents([event]);
    controller.dispose();
    controller = await VeriFinController.create(store, repository: repository);
    final draft = controller.captureEntryDraft(event.id)!;
    await tester.pumpWidget(
      VeriFinScope(
        controller: controller,
        child: zhMaterialApp(
          home: EntryDetailPage(
            initialAmount: draft.amount,
            initialDraft: draft,
            captureEventId: event.id,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('capture_review_book')));
    await tester.pumpAndSettle();
    // 模拟系统返回关闭底部选择器，不离开复核页。
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(controller.activeBook.id, sourceBookId);
    await tester.tap(find.byKey(const Key('capture_review_book')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('美元账本'));
    await tester.pumpAndSettle();
    expect(controller.activeBook.id, targetBookId);
    expect(
      tester
          .widget<FilledButton>(find.byKey(const Key('save_entry_button')))
          .onPressed,
      isNotNull,
    );
    expect(await repository.loadEntries(), isEmpty);
    expect((await repository.loadCaptureEvents()).single.bookId, sourceBookId);
    await tester.ensureVisible(find.byKey(const Key('save_entry_button')));
    await tester.tap(find.byKey(const Key('save_entry_button')));
    await tester.pumpAndSettle();
    final saved = (await repository.loadEntries()).single;
    expect(saved.bookId, targetBookId);
    expect(saved.currencyCode, 'CNY');
    expect(saved.baseAmount, 0);
    expect(saved.referenceBaseAmount, isNull);
    expect((await repository.loadCaptureEvents()).single.bookId, targetBookId);
    await tester.pumpWidget(const SizedBox.shrink());
    controller.dispose();
  });

  testWidgets('信用卡到账通知直接复核还款金额，取消不落账，确认只冲抵对应币种账单', (tester) async {
    final store = LocalKeyValueStore();
    final c = await makeController(store);
    await prepareCardBill(c);
    final parentId = c.creditAccountForAccount(card)!.id;
    expect(
      await c.addAccountDraft(
        card.copyWith(
          id: 'usd-card',
          name: '美元',
          currencyCode: 'USD',
          creditAccountId: parentId,
        ),
      ),
      isTrue,
    );
    c.setDefaultAccountId(bank.id);
    final received = DateTime(2026, 10, 10, 14, 25);
    final input = RawCaptureInput(
      sourceKind: CaptureSourceKind.notification,
      sourceId: 'bank-app',
      sourceEventId: 'repayment-received',
      rawText: '尾号4321的信用卡还款到账35.80元',
      receivedAt: received,
    );
    expect(await c.ingestCaptureInputs([input]), 1);
    final event = c.captureEvents.single;
    expect(event.accountCandidateId, card.id);
    expect(event.toAccountCandidateId, isNull);
    await _openCaptureReview(tester, c);
    expect(find.byType(CreditRepaymentPage), findsOneWidget);
    expect(find.byKey(const Key('repay_amount_CNY')), findsOneWidget);
    expect(find.byKey(const Key('repay_amount_USD')), findsNothing);
    expect(find.text('无账户转账还款'), findsOneWidget);
    expect(c.entries, isEmpty);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(c.captureEvents.single.status, event.status);
    expect(c.billingStatements.single.paidAmount, 0);
    await _openCaptureReview(tester, c);
    await tester.tap(find.byKey(const Key('repay_from_account')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(ValueKey(bank.id)));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('保存'));
    await tester.pumpAndSettle();
    expect(find.byType(CreditRepaymentPage), findsNothing);
    await tester.pumpWidget(const SizedBox.shrink());
    c.dispose();
    final restarted = await makeController(store);
    addTearDown(restarted.dispose);
    final entry = restarted.entries.single;
    expect(entry.repaymentBatchId, isNotNull);
    expect(entry.type, EntryType.transfer);
    expect(entry.toAccountId, card.id);
    expect(entry.accountId, bank.id);
    expect(entry.occurredAt, received);
    expect(entry.toAccountAmount, 35.8);
    expect(entry.sourceRecords.single.fingerprint, event.fingerprint);
    expect(restarted.accountBalance(bank), closeTo(264.2, 0.001));
    expect(restarted.billingStatements.single.paidAmount, 35.8);
    expect(
      restarted.statementRepaymentAllocations.single.repaymentEntryId,
      entry.id,
    );
    expect(restarted.captureEvents.single.status, CaptureStatus.confirmed);
    expect(restarted.captureEvents.single.linkedEntryId, entry.id);
    expect(await restarted.ingestCaptureInputs([input]), 0);
  });

  testWidgets('已自动入账的还款原位复核，保留交易和分配且不二次扣款', (tester) async {
    final c = await makeController();
    addTearDown(c.dispose);
    await prepareCardBill(c);
    expect(
      await c.saveAutoCaptureRule(
        AutoCaptureRule(
          id: 'repayment',
          bookId: c.activeBook.id,
          name: '自动还款',
          priority: 1,
          matchKind: CaptureTransactionKind.creditRepayment,
          setAccountId: bank.id,
          setToAccountId: card.id,
          setCategoryId: c.categoriesForType(EntryType.transfer).first.id,
          setMerchant: '银行还款',
        ),
      ),
      isTrue,
    );
    expect(
      await c.ingestCaptureInputs([
        RawCaptureInput(
          sourceKind: CaptureSourceKind.sms,
          sourceId: 'bank',
          sourceEventId: 'posted-payment',
          rawText: '信用卡还款100元已到账',
          receivedAt: DateTime(2026, 10, 10),
        ),
      ]),
      1,
    );
    final event = c.captureEvents.single;
    final posted = c.entries.single;
    expect(event.status, CaptureStatus.autoPosted);
    expect(posted.repaymentBatchId, isNull);
    expect(
      await c.allocateRepaymentToStatements(
        repaymentEntryId: posted.id,
        creditAccountId: card.id,
        repaymentAmount: 100,
      ),
      100,
    );
    await _openCaptureReview(tester, c);
    expect(find.byType(CreditRepaymentPage), findsOneWidget);
    expect(c.captureEvents.single.status, CaptureStatus.autoPosted);
    await tester.tap(find.byTooltip('保存'));
    await tester.pumpAndSettle();
    expect(find.byType(CreditRepaymentPage), findsNothing);
    final saved = c.entries.single;
    expect(saved.id, posted.id);
    expect(saved.repaymentBatchId, isNotNull);
    expect(saved.sourceRecords.single.fingerprint, event.fingerprint);
    expect(c.accountBalance(bank), 200);
    expect(c.accountBalance(card), 0);
    expect(c.billingStatements.single.paidAmount, 100);
    expect(c.statementRepaymentAllocations.single.repaymentEntryId, posted.id);
    expect(c.captureEvents.single.status, CaptureStatus.confirmed);
    expect(c.captureEvents.single.linkedEntryId, posted.id);
  });

  testWidgets('跨币种还款复核将人民币通知金额填在扣款端，手填实际美元到账额', (tester) async {
    final c = await makeController();
    addTearDown(c.dispose);
    await prepareCardBill(c);
    final usd = card.copyWith(
      id: 'usd',
      name: '美元卡',
      currencyCode: 'USD',
      creditAccountId: c.creditAccountForAccount(card)!.id,
    );
    expect(await c.addAccountDraft(usd), isTrue);
    await c.ingestCaptureInputs([
      RawCaptureInput(
        sourceKind: CaptureSourceKind.notification,
        sourceId: 'bank',
        sourceEventId: 'fx-debit',
        rawText: '尾号5678的储蓄卡信用卡还款扣款70元',
        receivedAt: DateTime(2026, 10, 10),
      ),
    ]);
    await _openCaptureReview(tester, c);
    await tester.tap(find.byKey(const Key('repay_to_account')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(ValueKey(usd.id)));
    await tester.pumpAndSettle();
    expect(
      tester.widget<SaveHeaderAction>(find.byType(SaveHeaderAction)).onPressed,
      isNull,
    );
    await tester.tap(find.byKey(const Key('repay_amount_USD')));
    await tester.pumpAndSettle();
    for (final digit in ['C', '1', '0']) {
      await tester.tap(find.byKey(Key('number_key_$digit')));
    }
    await tester.tap(find.byKey(const Key('number_pad_ok')));
    await tester.pumpAndSettle();
    for (final target in [card, usd]) {
      await tester.tap(find.byKey(const Key('repay_to_account')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey(target.id)));
      await tester.pumpAndSettle();
    }
    await tester.tap(find.byTooltip('保存'));
    await tester.pumpAndSettle();
    final entry = c.entries.single;
    expect(entry.accountId, bank.id);
    expect(entry.accountAmount, 70);
    expect(entry.toAccountId, usd.id);
    expect(entry.toAccountAmount, 10);
  });

  testWidgets('花呗通知可在还款页切换账本，未匹配时手选还入信用账户', (tester) async {
    final c = await makeController();
    addTearDown(c.dispose);
    final sourceBookId = c.activeBook.id;
    c.addLedgerBook('家庭账本');
    final targetBookId = c.activeBook.id;
    final credit = Account(
      id: 'credit-line',
      bookId: targetBookId,
      name: '分期账户',
      type: AccountType.creditAccount,
      groupId: null,
      initialBalance: -50,
      iconCode: 'credit',
      note: '',
      includeInAssets: true,
      hidden: false,
    );
    expect(await c.addAccountDraft(credit), isTrue);
    c.switchLedgerBook(sourceBookId);
    expect(
      await c.ingestCaptureInputs([
        RawCaptureInput(
          sourceKind: CaptureSourceKind.notification,
          sourceId: 'pay',
          sourceEventId: 'line-payment',
          rawText: '花呗还款成功20元',
          receivedAt: DateTime(2026, 10, 10),
        ),
      ]),
      1,
    );
    final event = c.captureEvents.single;
    expect(event.kind, CaptureTransactionKind.creditLineRepayment);
    await _openCaptureReview(tester, c);
    expect(find.byType(CreditRepaymentPage), findsOneWidget);
    expect(find.textContaining('此账本没有可还款的信用账户'), findsOneWidget);
    expect(
      tester.widget<SaveHeaderAction>(find.byType(SaveHeaderAction)).onPressed,
      isNull,
    );
    await tester.tap(find.byKey(const Key('capture_review_book')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('家庭账本'));
    await tester.pumpAndSettle();
    expect(c.captureEvents, isEmpty);
    expect(c.entries, isEmpty);
    expect(
      tester.widget<SaveHeaderAction>(find.byType(SaveHeaderAction)).onPressed,
      isNull,
    );
    await tester.tap(find.byKey(const Key('repay_to_account')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(ValueKey(credit.id)));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('保存'));
    await tester.pumpAndSettle();
    final entry = c.entries.single;
    expect(entry.bookId, targetBookId);
    expect(entry.accountId, isEmpty);
    expect(entry.toAccountId, credit.id);
    expect(entry.toAccountAmount, 20);
    expect(c.captureEvents.single.linkedEntryId, entry.id);
    expect(c.captureEvents.single.id, event.id);
  });

  testWidgets('退款复核选择指定原消费后创建关联退款', (tester) async {
    final controller = await makeController();
    expect(
      await controller.saveAutoCaptureSettingsDraft(
        controller.autoCaptureSettings.copyWith(autoPostHighConfidence: false),
      ),
      isTrue,
    );
    const account = Account(
      id: 'refund-review-card',
      bookId: 'default',
      name: '中国银行信用卡',
      type: AccountType.creditCard,
      groupId: null,
      initialBalance: 0,
      iconCode: 'credit',
      note: '',
      includeInAssets: true,
      hidden: false,
      cardLast4: '6312',
    );
    expect(await controller.addAccountDraft(account), isTrue);
    final category = controller.categories.firstWhere(
      (item) => item.type == EntryType.expense,
    );
    final receivedAt = DateTime(2026, 10, 20, 17, 52);
    controller.addEntry(
      LedgerEntry(
        id: 'refund-review-first',
        bookId: controller.activeBook.id,
        type: EntryType.expense,
        amount: 180,
        categoryId: category.id,
        accountId: account.id,
        note: '第一笔候选消费',
        occurredAt: receivedAt.subtract(const Duration(days: 8)),
      ),
    );
    controller.addEntry(
      LedgerEntry(
        id: 'refund-review-target',
        bookId: controller.activeBook.id,
        type: EntryType.expense,
        amount: 260,
        categoryId: category.id,
        accountId: account.id,
        note: '需要关联的消费',
        occurredAt: receivedAt.subtract(const Duration(days: 2)),
      ),
    );
    await controller.waitForPendingWrites();
    expect(
      await controller.ingestCaptureInputs(<RawCaptureInput>[
        RawCaptureInput(
          sourceKind: CaptureSourceKind.notification,
          sourceId: 'bank-of-china',
          sourceEventId: 'refund-review-widget',
          rawText: '您的信用卡6312于2026年10月20日，在微信退货RMB100.00元。',
          receivedAt: receivedAt,
        ),
      ]),
      1,
    );
    await tester.pumpWidget(
      VeriFinScope(
        controller: controller,
        child: zhMaterialApp(home: const AutoCapturePage()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('复核记账'),
      180,
      scrollable: firstVerticalScrollable(),
    );
    await Scrollable.ensureVisible(
      tester.element(find.text('复核记账')),
      alignment: 0.5,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('复核记账'));
    await tester.pumpAndSettle();

    expect(find.text('选择原消费'), findsOneWidget);
    expect(find.text('第一笔候选消费'), findsOneWidget);
    expect(find.text('需要关联的消费'), findsOneWidget);
    await tester.tap(find.text('需要关联的消费'));
    await tester.pumpAndSettle();
    expect(find.textContaining('确认创建退款'), findsOneWidget);
    await tester.tap(find.text('确认'));
    await tester.pumpAndSettle();

    final refund = controller.entries.singleWhere(
      (entry) => entry.type == EntryType.refund,
    );
    expect(refund.refundOf, 'refund-review-target');
    expect(refund.amount, 100);
    expect(controller.captureEvents.single.status, CaptureStatus.confirmed);
  });

  testWidgets('冷启动会补解析已落库但尚未处理的通知', (tester) async {
    final store = LocalKeyValueStore();
    store.write('verifin.locale.v1', 'zh');
    final repository = InMemoryLedgerRepository();
    final initial = await VeriFinController.create(
      store,
      repository: repository,
    );
    final bookId = initial.activeBook.id;
    initial.dispose();
    await repository.saveCaptureEvents(<CaptureEvent>[
      captureEventFromInput(
        id: 'capture-before-crash',
        bookId: bookId,
        input: RawCaptureInput(
          sourceKind: CaptureSourceKind.notification,
          sourceId: 'cmb-life',
          sourceLabel: '掌上生活',
          sourceEventId: 'capture-before-crash',
          rawText: '您在财付通-遂小狮有一笔2.30人民币的消费已成功',
          receivedAt: DateTime(2026, 10, 2, 18, 5),
        ),
      ),
    ]);
    final controller = await VeriFinController.create(
      store,
      repository: repository,
    );

    await tester.pumpWidget(VeriFinApp(controller: controller));
    await tester.pumpAndSettle();

    final recovered = controller.captureEvents.single;
    expect(recovered.parsedAmount, 2.30);
    expect(recovered.kind, CaptureTransactionKind.expense);
    expect(recovered.processedAt, isNotNull);
  });
}
