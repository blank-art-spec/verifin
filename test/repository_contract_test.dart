import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:verifin/app/models.dart';
import 'package:verifin/app/auto_capture/capture_parser.dart';
import 'package:verifin/app/credit_hierarchy.dart';
import 'package:verifin/app/veri_fin_controller.dart';
import 'package:verifin/data/app_database.dart';
import 'package:verifin/data/ledger_repository.dart';
import 'package:verifin/local_storage/local_storage.dart';

import 'support/in_memory_ledger_repository.dart';
import 'support/investment_fixture.dart';

/// 仓储契约测试：同一组行为断言对 InMemory 与 SQLite 两个实现各跑一遍，
/// 保证「widget 测试注入的内存实现」与「生产的 SQLite 实现」不会悄悄分叉
/// （分叉的后果是测试全绿、真机行为不同）。
///
/// 契约内容 = [LedgerRepository] 接口的语义承诺：saveX 落库后该表内容 ==
/// 传入列表；replaceAllLedgerData 多表整替且不破坏后续 saveX 的正确性。
/// 实现自由（差分还是整表覆盖）不在契约内，不作断言。
///
/// 约定内的前提（两实现都依赖、由 controller 保证）：entries 传入时已按
/// occurred_at 倒序；categories 无 (label,type,parentId) 重复。
void main() {
  setUpAll(sqfliteFfiInit);

  final opened = <AppDatabase>[];
  tearDown(() async {
    for (final db in opened) {
      await db.close();
    }
    opened.clear();
  });

  _runContract('InMemoryLedgerRepository', () async {
    return InMemoryLedgerRepository();
  });

  _runContract('SqliteLedgerRepository', () async {
    final db = await AppDatabase.open(
      factory: databaseFactoryFfi,
      path: inMemoryDatabasePath,
    );
    opened.add(db);
    return SqliteLedgerRepository(db);
  });

  test('SQLite 还款复核失败时整笔回滚，重试和并发确认只抵扣一次', () async {
    final db = await AppDatabase.open(
      factory: databaseFactoryFfi,
      path: inMemoryDatabasePath,
    );
    opened.add(db);
    final repo = SqliteLedgerRepository(db);
    final c = await VeriFinController.create(
      LocalKeyValueStore(),
      repository: repo,
    );
    addTearDown(c.dispose);
    const card = Account(
      id: 'card',
      bookId: 'default',
      name: '信用卡',
      type: AccountType.creditCard,
      groupId: null,
      initialBalance: -60,
      iconCode: 'credit',
      note: '',
      hidden: false,
      includeInAssets: true,
    );
    expect(await c.addAccountDraft(card), isTrue);
    final date = DateTime(2026, 10, 10);
    expect(
      await c.createBillingStatement(
        account: card,
        statementDate: DateTime(2026, 10, 1),
        periodStart: DateTime(2026, 9),
        periodEnd: DateTime(2026, 9, 30),
        statementAmount: 60,
        minimumPayment: 0,
        paidAmount: 0,
        dueDate: date,
      ),
      isTrue,
    );
    await c.ingestCaptureInputs([
      RawCaptureInput(
        sourceKind: CaptureSourceKind.notification,
        sourceId: 'bank',
        sourceEventId: 'payment',
        rawText: '信用卡还款到账30元',
        receivedAt: date,
      ),
    ]);
    final event = c.captureEvents.single;
    Future<EntrySaveResult> save(String batchId) =>
        c.recordCreditRepaymentBatch(
          batchId: batchId,
          parentId: c.accounts.single.creditAccountId!,
          lines: [CreditRepaymentLine(accountId: card.id, amount: 30)],
          occurredAt: date,
          captureEvent: event,
        );
    await db.db.execute(
      "CREATE TRIGGER reject_capture_confirmation BEFORE INSERT ON capture_events "
      "WHEN NEW.status = 'confirmed' BEGIN SELECT RAISE(ABORT, 'fail confirmation'); END",
    );
    expect(await save('repayment'), isA<EntrySavePersistenceFailure>());
    expect(c.entries, isEmpty);
    expect(c.captureEvents.single.status, event.status);
    expect(await repo.loadEntries(), isEmpty);
    expect(await repo.loadStatementRepaymentAllocations(), isEmpty);
    expect((await repo.loadBillingStatements()).single.paidAmount, 0);
    expect((await repo.loadCaptureEvents()).single.linkedEntryId, isNull);
    await db.db.execute('DROP TRIGGER reject_capture_confirmation');
    final results = await Future.wait([save('repayment'), save('other-page')]);
    expect(results.first.isSuccess, isTrue);
    expect(results.last, isA<EntrySaveValidationFailure>());
    final saved = (await repo.loadEntries()).single;
    expect(saved.sourceRecords.single.fingerprint, event.fingerprint);
    expect((await repo.loadCaptureEvents()).single.linkedEntryId, saved.id);
    expect((await repo.loadBillingStatements()).single.paidAmount, 30);
    expect((await repo.loadStatementRepaymentAllocations()).single.amount, 30);
  });

  test('SQLite 证券开户中途失败回滚全部表，后续差分和重试仍正确', () async {
    final db = await AppDatabase.open(
      factory: databaseFactoryFfi,
      path: inMemoryDatabasePath,
    );
    opened.add(db);
    final repo = SqliteLedgerRepository(db);
    final account = investmentAccountFixture();
    final portfolio = portfolioFixture();
    await repo.saveSecuritiesAccountAggregate(
      creditAccounts: const [],
      accounts: [account],
      investmentPortfolios: [portfolio],
    );
    await db.db.execute(
      "CREATE TRIGGER reject_securities_opening BEFORE INSERT ON investment_portfolios "
      "BEGIN SELECT RAISE(ABORT, '证券开户失败测试'); END",
    );
    final newAccount = account.copyWith(name: '未保存的新名称');
    final newPortfolio = portfolio.copyWith(
      manualPrices: {avgoFixture.id: '88'},
    );
    await expectLater(
      repo.saveSecuritiesAccountAggregate(
        creditAccounts: const [],
        accounts: [newAccount],
        investmentPortfolios: [newPortfolio],
      ),
      throwsA(isA<DatabaseException>()),
    );
    // 不先读取重建基线，直接执行后续差分，才能发现错误更新的失败快照。
    await db.db.execute('DROP TRIGGER reject_securities_opening');
    expect((await db.db.query('accounts')).single['name'], account.name);
    await repo.saveAccounts([newAccount]);
    await repo.saveInvestmentPortfolios([newPortfolio]);
    expect((await repo.loadAccounts()).single.name, newAccount.name);
    expect(
      (await repo.loadInvestmentPortfolios()).single.manualPrices[avgoFixture
          .id],
      '88',
    );
  });
}

LedgerEntry _entry(String id, DateTime occurredAt, {String note = ''}) {
  return LedgerEntry(
    id: id,
    bookId: 'default',
    type: EntryType.expense,
    amount: 10,
    categoryId: 'cat-1',
    accountId: 'acc-1',
    note: note,
    occurredAt: occurredAt,
  );
}

List<Map<String, Object?>> _jsonOf(Iterable<dynamic> items) => items
    .map((item) => (item as dynamic).toJson() as Map<String, Object?>)
    .toList();

void _runContract(String name, Future<LedgerRepository> Function() openRepo) {
  group('仓储契约 · $name', () {
    test('期权交割及保证金作为完整聚合一次保存，原样读取与清理', () async {
      final repo = await openRepo(), s = optionFixture();
      final p = optionPortfolioFixture(
        s,
        events: [
          optionEventFixture(s, StockEventKind.optionSellOpen, margin: '1000'),
        ],
      );
      await repo.saveInvestmentPortfolios([p]);
      expect(
        (await repo.loadInvestmentPortfolios()).single.toJson(),
        p.toJson(),
      );
      await repo.saveInvestmentPortfolios([]);
      expect(await repo.loadInvestmentPortfolios(), isEmpty);
    });
    test('投资聚合原子整替、读取隔离及失败后的差分基线一致', () async {
      final repo = await openRepo();
      expect(await repo.loadInvestmentPortfolios(), isEmpty);
      final first = portfolioFixture(
        events: [
          stockEventFixture(
            'buy',
            StockEventKind.buy,
            '0.125',
            '80',
            fee: '0.01',
          ),
        ],
      );
      await repo.saveInvestmentPortfolios([
        first,
        portfolioFixture(accountId: 'second'),
      ]);
      final loaded = await repo.loadInvestmentPortfolios();
      expect(loaded.map((p) => p.accountId).toSet(), {
        first.accountId,
        'second',
      });
      expect(
        loaded.firstWhere((p) => p.accountId == first.accountId).toJson(),
        first.toJson(),
      );
      loaded.clear();
      expect(await repo.loadInvestmentPortfolios(), hasLength(2));
      final updated = first.copyWith(
        manualPrices: {avgoFixture.id: '88.00000001'},
      );
      await repo.saveInvestmentPortfolios([updated]);
      expect(
        (await repo.loadInvestmentPortfolios()).single.toJson(),
        updated.toJson(),
      );
      await repo.saveInvestmentPortfolios([]);
      expect(await repo.loadInvestmentPortfolios(), isEmpty);
    });
    test('新库为空且 hasAnyData=false', () async {
      final repo = await openRepo();
      expect(await repo.hasAnyData(), isFalse);
      expect(await repo.loadEntries(), isEmpty);
      expect(await repo.loadCaptureEvents(), isEmpty);
      expect(await repo.loadAutoCaptureRules(), isEmpty);
      expect(await repo.loadBooks(), isEmpty);
      expect(await repo.loadAccounts(), isEmpty);
      expect(await repo.loadCreditAccounts(), isEmpty);
      expect(await repo.loadAccountGroups(), isEmpty);
      expect(await repo.loadCategories(), isEmpty);
      expect(await repo.loadTags(), isEmpty);
      expect(await repo.loadProjects(), isEmpty);
      expect(await repo.loadTagTemplates(), isEmpty);
      expect(await repo.loadAttachments(), isEmpty);
      expect(await repo.loadRecurringRules(), isEmpty);
      expect(await repo.loadExchangeRates(), isEmpty);
      expect(await repo.loadMonthlyBudgets(), isEmpty);
      expect(await repo.loadCategoryBudgets(), isEmpty);
      expect(await repo.loadDailyBudgets(), isEmpty);
    });

    test('各表 save 后 load 内容与顺序原样读回', () async {
      final repo = await openRepo();
      final entries = <LedgerEntry>[
        _entry('e2', DateTime(2026, 2, 1, 9), note: '较新'),
        _entry('e1', DateTime(2026, 1, 1, 8), note: '较旧'),
      ];
      final books = <LedgerBook>[
        LedgerBook(
          id: 'default',
          name: '日常账本',
          createdAt: DateTime(2026, 1, 1),
          isDefault: true,
        ),
        LedgerBook(
          id: 'travel',
          name: '旅行账本',
          createdAt: DateTime(2026, 2, 1),
          isDefault: false,
          bookType: LedgerBookType.investment,
        ),
      ];
      const accounts = <Account>[
        Account(
          id: 'acc-1',
          bookId: 'default',
          name: '现金',
          type: AccountType.cash,
          groupId: null,
          initialBalance: 100,
          iconCode: 'wallet',
          note: '',
          includeInAssets: true,
          hidden: false,
        ),
      ];
      const creditAccounts = <CreditAccount>[
        CreditAccount(
          id: 'credit-1',
          bookId: 'default',
          name: '招商信用卡 4185',
          institution: '招商银行',
          cardLast4: '4185',
          currencyCode: 'CNY',
          creditLimit: 50000,
          statementDay: 25,
          dueRuleType: CreditDueRuleType.fixedDay,
          dueDay: 13,
          daysAfterStatement: null,
          cycleBudget: 4000,
        ),
      ];
      const groups = <AccountGroup>[
        AccountGroup(id: 'grp-1', bookId: 'default', name: '资金', sortOrder: 0),
      ];
      const categories = <Category>[
        Category(
          id: 'cat-1',
          label: '餐饮',
          type: EntryType.expense,
          iconCode: 'dining',
        ),
        Category(
          id: 'cat-2',
          label: '早餐',
          type: EntryType.expense,
          iconCode: 'dining',
          parentId: 'cat-1',
        ),
      ];
      const tags = <Tag>[
        Tag(
          id: 'tag-1',
          groupId: 'project',
          label: '出差',
          aliases: <String>['旅行'],
        ),
      ];
      final projects = <Project>[
        Project(
          id: 'project-1',
          bookId: 'default',
          tagId: 'tag-1',
          name: '出差',
          budget: 2500,
          startDate: DateTime(2026, 2, 1),
        ),
      ];
      const tagTemplates = <TagTemplate>[
        TagTemplate(
          id: 'template-1',
          bookId: 'default',
          name: '出差',
          tagIds: <String>['tag-1'],
        ),
      ];
      const attachments = <Attachment>[
        Attachment(
          id: 'att-1',
          entryId: 'e1',
          dataUrl: 'data:image/jpeg;base64,QUJD',
        ),
      ];
      final rules = <RecurringRule>[
        RecurringRule(
          id: 'rule-1',
          bookId: 'default',
          type: EntryType.expense,
          amount: 30,
          categoryId: 'cat-1',
          accountId: 'acc-1',
          note: '房租',
          frequency: RecurringFrequency.monthly,
          startDate: DateTime(2026, 1, 1),
          nextRunDate: DateTime(2026, 2, 1),
        ),
      ];
      final rates = <ExchangeRate>[
        ExchangeRate(
          id: 'rate-1',
          bookId: 'default',
          baseCurrencyCode: 'CNY',
          currencyCode: 'USD',
          effectiveDate: DateTime(2026, 2, 1),
          rateToBase: 7.2,
          source: ExchangeRateSource.manual,
          createdAt: DateTime(2026, 2, 1, 8),
          updatedAt: DateTime(2026, 2, 1, 8),
        ),
      ];
      final captureEvents = <CaptureEvent>[
        CaptureEvent(
          id: 'capture-1',
          bookId: 'default',
          sourceKind: CaptureSourceKind.notification,
          sourceId: 'com.example.bank',
          sourceEventId: 'notice-1',
          rawText: '消费10元',
          receivedAt: DateTime(2026, 2, 1, 9),
          fingerprint: 'capture-fingerprint-1',
          parsedAmount: 10,
          merchant: '测试商户',
          kind: CaptureTransactionKind.expense,
          confidence: CaptureConfidence.medium,
          confidenceScore: 0.7,
          status: CaptureStatus.pendingReview,
        ),
      ];
      const autoCaptureRules = <AutoCaptureRule>[
        AutoCaptureRule(
          id: 'capture-rule-1',
          bookId: 'default',
          name: '测试规则',
          priority: 10,
          textContains: '测试商户',
          placeContains: '深圳',
          setKind: CaptureTransactionKind.expense,
          setAccountId: 'acc-1',
        ),
      ];

      await repo.saveEntries(entries);
      await repo.saveCaptureEvents(captureEvents);
      await repo.saveAutoCaptureRules(autoCaptureRules);
      await repo.saveBooks(books);
      await repo.saveAccounts(accounts);
      await repo.saveCreditAccounts(creditAccounts);
      await repo.saveAccountGroups(groups);
      await repo.saveCategories(categories);
      await repo.saveTags(tags);
      await repo.saveProjects(projects);
      await repo.saveTagTemplates(tagTemplates);
      await repo.saveAttachments(attachments);
      await repo.saveRecurringRules(rules);
      await repo.saveExchangeRates(rates);

      expect(_jsonOf(await repo.loadEntries()), _jsonOf(entries));
      expect(_jsonOf(await repo.loadCaptureEvents()), _jsonOf(captureEvents));
      expect(
        _jsonOf(await repo.loadAutoCaptureRules()),
        _jsonOf(autoCaptureRules),
      );
      expect(_jsonOf(await repo.loadBooks()), _jsonOf(books));
      expect(_jsonOf(await repo.loadAccounts()), _jsonOf(accounts));
      expect(_jsonOf(await repo.loadCreditAccounts()), _jsonOf(creditAccounts));
      expect(_jsonOf(await repo.loadAccountGroups()), _jsonOf(groups));
      expect(_jsonOf(await repo.loadCategories()), _jsonOf(categories));
      expect(_jsonOf(await repo.loadTags()), _jsonOf(tags));
      expect(_jsonOf(await repo.loadProjects()), _jsonOf(projects));
      expect(_jsonOf(await repo.loadTagTemplates()), _jsonOf(tagTemplates));
      expect(_jsonOf(await repo.loadAttachments()), _jsonOf(attachments));
      expect(_jsonOf(await repo.loadRecurringRules()), _jsonOf(rules));
      expect(_jsonOf(await repo.loadExchangeRates()), _jsonOf(rates));
      expect(await repo.hasAnyData(), isTrue);
    });

    test('save 是整表覆盖语义：后一次保存完全取代前一次', () async {
      final repo = await openRepo();
      await repo.saveEntries(<LedgerEntry>[
        _entry('a', DateTime(2026, 3, 2)),
        _entry('b', DateTime(2026, 3, 1)),
      ]);
      await repo.saveEntries(<LedgerEntry>[_entry('c', DateTime(2026, 3, 3))]);
      expect((await repo.loadEntries()).map((e) => e.id).toList(), <String>[
        'c',
      ]);

      await repo.saveTags(const <Tag>[Tag(id: 't1', label: '一')]);
      await repo.saveTags(const <Tag>[Tag(id: 't2', label: '二')]);
      expect((await repo.loadTags()).map((t) => t.id).toList(), <String>['t2']);
      await repo.saveProjects(const <Project>[
        Project(id: 'p1', bookId: 'default', tagId: 't2', name: '旧项目'),
      ]);
      await repo.saveProjects(const <Project>[
        Project(id: 'p2', bookId: 'default', tagId: 't2', name: '新项目'),
      ]);
      expect((await repo.loadProjects()).single.id, 'p2');
      await repo.saveTagTemplates(const <TagTemplate>[
        TagTemplate(
          id: 'temp1',
          bookId: 'default',
          name: '旧模板',
          tagIds: <String>['t2'],
        ),
      ]);
      await repo.saveTagTemplates(const <TagTemplate>[]);
      expect(await repo.loadTagTemplates(), isEmpty);
    });

    test('并发 save 仍按调用顺序保持整表覆盖语义', () async {
      final repo = await openRepo();
      await repo.loadEntries(); // 建立空基线，覆盖 SQLite 的增量快照路径。
      final insert = repo.saveEntries(<LedgerEntry>[
        _entry('race-entry', DateTime(2026, 3, 1)),
      ]);
      final remove = repo.saveEntries(const <LedgerEntry>[]);

      await Future.wait(<Future<void>>[insert, remove]);

      expect(await repo.loadEntries(), isEmpty);
    });

    test('saveEntryAggregate 同时覆盖交易与附件', () async {
      final repo = await openRepo();
      await repo.saveEntries(<LedgerEntry>[
        _entry('old', DateTime(2026, 1, 1)),
      ]);
      await repo.saveAttachments(const <Attachment>[
        Attachment(
          id: 'old-attachment',
          entryId: 'old',
          dataUrl: 'data:image/jpeg;base64,T0xE',
        ),
      ]);

      final nextEntries = <LedgerEntry>[
        _entry('new', DateTime(2026, 2, 1), note: '聚合保存'),
      ];
      const nextAttachments = <Attachment>[
        Attachment(
          id: 'new-attachment',
          entryId: 'new',
          dataUrl: 'data:image/jpeg;base64,TkVX',
        ),
      ];
      await repo.saveEntryAggregate(
        entries: nextEntries,
        attachments: nextAttachments,
        captureEvents: <CaptureEvent>[
          CaptureEvent(
            id: 'review-event',
            bookId: 'default',
            sourceKind: CaptureSourceKind.notification,
            sourceId: 'cmb-life',
            sourceEventId: 'review-event',
            rawText: '消费10元',
            receivedAt: DateTime(2026, 2, 1),
            fingerprint: 'review-fingerprint',
            status: CaptureStatus.confirmed,
            linkedEntryId: 'new',
          ),
        ],
        exchangeRates: <ExchangeRate>[
          ExchangeRate(
            id: 'rate-aggregate',
            bookId: 'default',
            baseCurrencyCode: 'CNY',
            currencyCode: 'EUR',
            effectiveDate: DateTime(2026, 2, 1),
            rateToBase: 8,
            source: ExchangeRateSource.manual,
            createdAt: DateTime(2026, 2, 1),
            updatedAt: DateTime(2026, 2, 1),
          ),
        ],
      );

      expect(_jsonOf(await repo.loadEntries()), _jsonOf(nextEntries));
      expect(_jsonOf(await repo.loadAttachments()), _jsonOf(nextAttachments));
      expect((await repo.loadExchangeRates()).single.currencyCode, 'EUR');
      expect(
        (await repo.loadCaptureEvents()).single.status,
        CaptureStatus.confirmed,
      );
      expect((await repo.loadCaptureEvents()).single.linkedEntryId, 'new');
      await repo.saveEntryAggregate(
        entries: nextEntries,
        attachments: nextAttachments,
      );
      expect(
        (await repo.loadCaptureEvents()).single.status,
        CaptureStatus.confirmed,
      );
    });

    test('自动采集联合保存保持交易、事件与规则一致', () async {
      final repo = await openRepo();
      final event = CaptureEvent(
        id: 'capture-atomic',
        bookId: 'default',
        sourceKind: CaptureSourceKind.sms,
        sourceId: '95555',
        sourceEventId: 'sms-atomic',
        rawText: '消费10元',
        receivedAt: DateTime(2026, 3, 1, 9),
        fingerprint: 'capture-atomic-fingerprint',
      );
      const rule = AutoCaptureRule(
        id: 'capture-rule-atomic',
        bookId: 'default',
        name: '联合保存',
        priority: 1,
        textContains: '消费',
        setMerchant: '测试商户',
      );

      await repo.saveAutoCaptureMetadata(
        captureEvents: <CaptureEvent>[event],
        rules: const <AutoCaptureRule>[rule],
      );
      final confirmed = event.copyWith(
        parsedAmount: 10,
        merchant: '测试商户',
        kind: CaptureTransactionKind.expense,
        confidence: CaptureConfidence.high,
        confidenceScore: 1,
        status: CaptureStatus.autoPosted,
        linkedEntryId: 'capture-entry',
        processedAt: DateTime(2026, 3, 1, 9, 1),
      );
      final entry = _entry(
        'capture-entry',
        DateTime(2026, 3, 1, 9),
        note: '测试商户',
      );
      await repo.saveCaptureProcessing(
        entries: <LedgerEntry>[entry],
        captureEvents: <CaptureEvent>[confirmed],
      );

      expect(_jsonOf(await repo.loadEntries()), _jsonOf(<LedgerEntry>[entry]));
      expect(
        _jsonOf(await repo.loadCaptureEvents()),
        _jsonOf(<CaptureEvent>[confirmed]),
      );
      expect(
        _jsonOf(await repo.loadAutoCaptureRules()),
        _jsonOf(const <AutoCaptureRule>[rule]),
      );
    });

    test('还款联合保存按需更新采集事件，普通还款保留既有事件', () async {
      final repo = await openRepo();
      final date = DateTime(2026, 10, 10);
      final event = captureEventFromInput(
        id: 'capture',
        bookId: 'default',
        input: RawCaptureInput(
          sourceKind: CaptureSourceKind.sms,
          sourceId: 'bank',
          sourceEventId: 'payment',
          rawText: '信用卡还款到账10元',
          receivedAt: date,
        ),
      );
      await repo.saveCaptureEvents([event]);
      final entry = _entry('payment', date).copyWith(
        type: EntryType.transfer,
        toAccountId: 'card',
        repaymentBatchId: 'batch',
        baseAmount: 0,
        sourceRecords: [sourceRecordForCapture(event)],
      );
      final confirmed = event.confirmedWith(entry);
      await repo.saveCreditAggregate(
        entries: [entry],
        statements: [],
        allocations: [],
        captureEvents: [confirmed],
      );
      await repo.saveCreditAggregate(
        entries: [entry],
        statements: [],
        allocations: [],
      );
      expect(
        (await repo.loadCaptureEvents()).single.toJson(),
        confirmed.toJson(),
      );
      expect((await repo.loadEntries()).single.toJson(), entry.toJson());
    });

    test('证券开户聚合同时保存主账户、币种账户与投资组合，读取与整替一致', () async {
      final repo = await openRepo();
      final account = investmentAccountFixture();
      final portfolio = portfolioFixture();
      await repo.saveSecuritiesAccountAggregate(
        creditAccounts: const [],
        accounts: [account],
        investmentPortfolios: [portfolio],
      );
      expect(_jsonOf(await repo.loadAccounts()), _jsonOf([account]));
      expect(
        _jsonOf(await repo.loadInvestmentPortfolios()),
        _jsonOf([portfolio]),
      );
      expect(await repo.loadCreditAccounts(), isEmpty);
      await repo.saveSecuritiesAccountAggregate(
        creditAccounts: const [],
        accounts: const [],
        investmentPortfolios: const [],
      );
      expect(await repo.loadAccounts(), isEmpty);
      expect(await repo.loadInvestmentPortfolios(), isEmpty);
    });

    test('saveCreditAccountAggregate 同时覆盖信用主体与币种子账户', () async {
      final repo = await openRepo();
      const creditAccounts = <CreditAccount>[
        CreditAccount(
          id: 'credit-main',
          bookId: 'default',
          name: '旅行信用卡',
          institution: '',
          cardLast4: '7788',
          currencyCode: 'CNY',
          creditLimit: 30000,
          statementDay: 20,
          dueRuleType: CreditDueRuleType.daysAfterStatement,
          dueDay: null,
          daysAfterStatement: 20,
          cycleBudget: null,
        ),
      ];
      const accounts = <Account>[
        Account(
          id: 'credit-cny',
          bookId: 'default',
          name: '人民币账户',
          type: AccountType.creditCard,
          groupId: null,
          initialBalance: 0,
          iconCode: 'credit',
          note: '',
          includeInAssets: true,
          hidden: false,
          creditAccountId: 'credit-main',
        ),
        Account(
          id: 'credit-usd',
          bookId: 'default',
          name: '美元账户',
          type: AccountType.creditCard,
          groupId: null,
          initialBalance: 0,
          iconCode: 'credit',
          note: '',
          includeInAssets: true,
          hidden: false,
          currencyCode: 'USD',
          creditAccountId: 'credit-main',
        ),
      ];

      await repo.saveCreditAccountAggregate(
        creditAccounts: creditAccounts,
        accounts: accounts,
      );

      expect(_jsonOf(await repo.loadCreditAccounts()), _jsonOf(creditAccounts));
      expect(_jsonOf(await repo.loadAccounts()), _jsonOf(accounts));
    });

    test('已载入基线后的增删改保存，load 反映最新内容', () async {
      final repo = await openRepo();
      await repo.saveEntries(<LedgerEntry>[
        _entry('e2', DateTime(2026, 2, 1), note: '原注'),
        _entry('e1', DateTime(2026, 1, 1)),
      ]);
      // 载入建立基线（SQLite 实现以此为差分起点；契约只关心后续语义不变）。
      await repo.loadEntries();
      await repo.saveEntries(<LedgerEntry>[
        _entry('e3', DateTime(2026, 3, 1), note: '新增'),
        _entry('e2', DateTime(2026, 2, 1), note: '改注'),
        // e1 删除
      ]);
      final loaded = await repo.loadEntries();
      expect(loaded.map((e) => e.id).toList(), <String>['e3', 'e2']);
      expect(loaded.last.note, '改注');
    });

    test('预算键值对保存读回与整体覆盖', () async {
      final repo = await openRepo();
      await repo.saveMonthlyBudgets(<String, double>{'default:2026-01': 3000});
      await repo.saveCategoryBudgets(<String, double>{'default:cat-1': 500});
      await repo.saveDailyBudgets(<String, double>{'default': 100});
      expect(await repo.loadMonthlyBudgets(), {'default:2026-01': 3000.0});
      expect(await repo.loadCategoryBudgets(), {'default:cat-1': 500.0});
      expect(await repo.loadDailyBudgets(), {'default': 100.0});

      await repo.saveMonthlyBudgets(<String, double>{'default:2026-02': 3500});
      expect(await repo.loadMonthlyBudgets(), {'default:2026-02': 3500.0});
    });

    test('仅有预算数据时 hasAnyData 仍为 false', () async {
      final repo = await openRepo();
      await repo.saveMonthlyBudgets(<String, double>{'default:2026-01': 1});
      expect(await repo.hasAnyData(), isFalse);
    });

    test('replaceAllLedgerData 整替后 load 反映快照，且后续 saveX 语义不受影响', () async {
      final repo = await openRepo();
      // 旧数据 + 载入建立基线，模拟「用过一段时间再导入备份」。
      await repo.saveEntries(<LedgerEntry>[
        _entry('old', DateTime(2025, 1, 1)),
      ]);
      await repo.saveTags(const <Tag>[Tag(id: 'old-tag', label: '旧')]);
      await repo.loadEntries();
      await repo.loadTags();

      final snapshot = LedgerDataSnapshot(
        books: <LedgerBook>[
          LedgerBook(
            id: 'default',
            name: '恢复账本',
            createdAt: DateTime(2026, 1, 1),
            isDefault: true,
          ),
        ],
        accounts: const <Account>[],
        creditAccounts: const <CreditAccount>[
          CreditAccount(
            id: 'restored-credit',
            bookId: 'default',
            name: '恢复信用主体',
            institution: '',
            cardLast4: '',
            currencyCode: 'CNY',
            creditLimit: null,
            statementDay: null,
            dueRuleType: CreditDueRuleType.fixedDay,
            dueDay: null,
            daysAfterStatement: null,
            cycleBudget: null,
          ),
        ],
        accountGroups: const <AccountGroup>[],
        categories: const <Category>[
          Category(
            id: 'cat-1',
            label: '餐饮',
            type: EntryType.expense,
            iconCode: 'dining',
          ),
        ],
        tags: const <Tag>[Tag(id: 'new-tag', label: '新')],
        attachments: const <Attachment>[],
        entries: <LedgerEntry>[
          _entry('n2', DateTime(2026, 2, 1)),
          _entry('n1', DateTime(2026, 1, 1)),
        ],
        recurringRules: const <RecurringRule>[],
        monthlyBudgets: const <String, double>{'default:2026-01': 800},
        categoryBudgets: const <String, double>{},
        dailyBudgets: const <String, double>{},
        exchangeRates: <ExchangeRate>[
          ExchangeRate(
            id: 'new-rate',
            bookId: 'default',
            baseCurrencyCode: 'CNY',
            currencyCode: 'USD',
            effectiveDate: DateTime(2026, 1, 1),
            rateToBase: 7.1,
            source: ExchangeRateSource.imported,
            createdAt: DateTime(2026, 1, 1),
            updatedAt: DateTime(2026, 1, 2),
          ),
        ],
      );
      await repo.replaceAllLedgerData(snapshot);

      expect((await repo.loadEntries()).map((e) => e.id).toList(), <String>[
        'n2',
        'n1',
      ]);
      expect((await repo.loadTags()).single.id, 'new-tag');
      expect((await repo.loadBooks()).single.name, '恢复账本');
      expect((await repo.loadCreditAccounts()).single.id, 'restored-credit');
      expect(await repo.loadMonthlyBudgets(), {'default:2026-01': 800.0});
      expect((await repo.loadExchangeRates()).single.id, 'new-rate');

      // 整替后再做单表保存：内容必须精确等于传入列表——锁住「整替后差分基线
      // 未重建、拿导入前旧快照去 diff 导致误删/漏写」这类回归。
      await repo.saveEntries(<LedgerEntry>[
        _entry('n3', DateTime(2026, 3, 1), note: '整替后新增'),
        _entry('n2', DateTime(2026, 2, 1), note: '整替后改动'),
        // n1 删除
      ]);
      final after = await repo.loadEntries();
      expect(after.map((e) => e.id).toList(), <String>['n3', 'n2']);
      expect(after.first.note, '整替后新增');
      expect(after.last.note, '整替后改动');
    });
  });
}
