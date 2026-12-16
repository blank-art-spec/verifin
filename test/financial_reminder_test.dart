import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;
import 'package:verifin/app/credit_card.dart';
import 'package:verifin/app/models.dart';
import 'package:verifin/app/reminder/financial_reminder.dart';
import 'package:verifin/app/reminder/reminder_settings.dart';

void main() {
  const creditAccount = CreditAccount(
    id: 'cmb',
    bookId: 'book',
    name: '招商信用卡',
    institution: '招商银行',
    cardLast4: '4185',
    currencyCode: 'CNY',
    creditLimit: 70000,
    statementDay: 25,
    dueRuleType: CreditDueRuleType.fixedDay,
    dueDay: 13,
    daysAfterStatement: null,
    cycleBudget: 4000,
  );
  const cnyAccount = Account(
    id: 'cmb-cny',
    bookId: 'book',
    name: '招商人民币',
    type: AccountType.creditCard,
    groupId: null,
    initialBalance: 0,
    iconCode: 'credit',
    note: '',
    includeInAssets: true,
    hidden: false,
    currencyCode: 'CNY',
    creditAccountId: 'cmb',
  );
  const usdAccount = Account(
    id: 'cmb-usd',
    bookId: 'book',
    name: '招商美元',
    type: AccountType.creditCard,
    groupId: null,
    initialBalance: 0,
    iconCode: 'credit',
    note: '',
    includeInAssets: true,
    hidden: false,
    currencyCode: 'USD',
    creditAccountId: 'cmb',
  );

  /// 构造指定消费和账单的提醒投影，减少每条测试重复无关的账期字段。
  CreditReminderSnapshot snapshotFor({
    required double netSpending,
    double earlyRepayment = 0,
    Iterable<LedgerEntry> entries = const <LedgerEntry>[],
    DateTime? now,
    Iterable<BillingStatement> statements = const <BillingStatement>[],
    double? Function(double, String, DateTime)? convert,
  }) {
    final reference = now ?? DateTime(2026, 9, 27);
    final statementList = statements.toList(growable: false);
    final converter =
        convert ?? (double amount, String _, DateTime _) => amount;
    return buildCreditReminderSnapshot(
      creditAccount: creditAccount,
      overview: buildCreditCycleOverview(
        creditAccount: creditAccount,
        accounts: const <Account>[cnyAccount, usdAccount],
        entries: <LedgerEntry>[
          if (netSpending > 0)
            LedgerEntry(
              id: 'current-expense',
              bookId: 'book',
              type: EntryType.expense,
              amount: netSpending,
              baseAmount: netSpending,
              accountId: cnyAccount.id,
              categoryId: 'expense',
              note: '',
              occurredAt: reference,
            ),
          if (earlyRepayment > 0)
            LedgerEntry(
              id: 'current-repayment',
              bookId: 'book',
              type: EntryType.transfer,
              amount: earlyRepayment,
              accountId: 'debit',
              toAccountId: cnyAccount.id,
              categoryId: 'transfer',
              note: '',
              occurredAt: reference,
            ),
          ...entries,
        ],
        statements: statementList,
        allocations: const <StatementRepaymentAllocation>[],
        baseCurrencyCode: 'CNY',
        now: reference,
        balanceOf: (_) => 0,
        convertToCreditCurrency: converter,
      ),
      childAccounts: const <Account>[cnyAccount, usdAccount],
      statements: statementList,
      now: reference,
      convertToCreditCurrency: converter,
    );
  }

  /// 构造一张正式账单；[paid] 用于覆盖部分还款和已结清边界。
  BillingStatement statementFor({
    required String id,
    required String accountId,
    required DateTime statementDate,
    required DateTime dueDate,
    required double amount,
    double paid = 0,
    double refunded = 0,
    String currencyCode = 'CNY',
  }) {
    return BillingStatement(
      id: id,
      bookId: 'book',
      accountId: accountId,
      statementDate: statementDate,
      periodStart: DateTime(statementDate.year, statementDate.month - 1, 26),
      periodEnd: statementDate,
      statementAmount: amount,
      minimumPayment: amount * 0.1,
      dueDate: dueDate,
      paidAmount: paid,
      refundAmount: refunded,
      status: paid >= amount
          ? BillingStatementStatus.paid
          : BillingStatementStatus.open,
      currencyCode: currencyCode,
    );
  }

  LedgerEntry expenseFor({
    String id = 'previous-expense',
    double amount = 1000,
    String? accountId,
    String currencyCode = 'CNY',
    DateTime? date,
  }) => LedgerEntry(
    id: id,
    bookId: 'book',
    type: EntryType.expense,
    amount: amount,
    currencyCode: currencyCode,
    accountAmount: amount,
    baseAmount: currencyCode == 'USD' ? amount * 7 : amount,
    accountId: accountId ?? cnyAccount.id,
    categoryId: 'expense',
    note: '',
    occurredAt: date ?? DateTime(2026, 9, 24),
  );

  group('信用账户下次提醒时间', () {
    const settings = ReminderSettings(
      statementDateEnabled: true,
      repaymentDueEnabled: true,
    );

    /// 同时准备未来出账与未结正式账单，验证页面应选择哪一条实际日期排程。
    CreditReminderSnapshot withBothDates({DateTime? now}) => snapshotFor(
      netSpending: 100,
      now: now,
      statements: <BillingStatement>[
        statementFor(
          id: 'unpaid',
          accountId: cnyAccount.id,
          statementDate: DateTime(2026, 9, 25),
          dueDate: DateTime(2026, 10, 13),
          amount: 800,
        ),
      ],
    );

    test('提前一天在还款日前就能排期，错过设定时刻后不在还款日补发', () {
      final repaymentOnly = settings.copyWith(
        statementDateEnabled: false,
        defaultRepaymentAdvanceDays: 1,
        hour: 21,
        minute: 0,
      );
      // 正式账单在 10 月 13 日到期，每次同步都用当时的账单重新计算。
      final trigger = DateTime(2026, 10, 12, 21);
      for (final now in [
        DateTime(2026, 10, 10),
        DateTime(2026, 10, 12, 16, 15),
        trigger,
        DateTime(2026, 10, 13),
      ]) {
        final dates = buildCreditDateReminders(
          snapshot: withBothDates(now: now),
          settings: repaymentOnly,
          now: now,
        );
        if (now.isBefore(trigger)) {
          expect(dates.single.type, CreditDateReminderType.repayment);
          expect(dates.single.scheduledAt, trigger);
        } else {
          expect(dates, isEmpty);
        }
      }
    });

    test('自定义时刻只覆盖本账户还款，未设日期时仍在还款日当天', () {
      final now = DateTime(2026, 9, 27);
      final snapshot = withBothDates(now: now);
      final otherOverride = settings.withRepaymentTime('other-card', (
        hour: 8,
        minute: 45,
      ));
      final custom = otherOverride.withRepaymentTime(
        snapshot.creditAccount.id,
        (hour: 9, minute: 30),
      );
      expect(
        buildCreditDateReminders(
          snapshot: snapshot,
          settings: custom,
          now: now,
        ).map((item) => item.scheduledAt),
        [DateTime(2026, 10, 13, 9, 30), DateTime(2026, 10, 22, 21)],
      );
      expect(
        buildCreditDateReminders(
          snapshot: snapshot,
          settings: custom,
          now: DateTime(2026, 10, 13, 9, 30),
        ).single.type,
        CreditDateReminderType.statement,
      );
      expect(
        buildCreditDateReminders(
          snapshot: snapshot,
          settings: custom.withRepaymentTime(snapshot.creditAccount.id, null),
          now: now,
        ).first.scheduledAt,
        DateTime(2026, 10, 13, 21),
      );
    });

    test('自定义日期和时分只影响本账户的还款排程，两个字段可独立继承', () {
      final now = DateTime(2026, 9, 27);
      final snapshot = withBothDates(now: now);
      final id = snapshot.creditAccount.id;
      final custom = settings
          .withRepaymentAdvanceDays(id, 13)
          .withRepaymentTime(id, (hour: 9, minute: 30))
          .withRepaymentAdvanceDays('other-card', 0);
      final dates = buildCreditDateReminders(
        snapshot: snapshot,
        settings: custom,
        now: now,
      );
      expect(dates.map((item) => item.scheduledAt), [
        DateTime(2026, 9, 30, 9, 30),
        DateTime(2026, 10, 22, 21),
      ]);
      expect(dates.map((item) => item.daysBefore), [13, 3]);
      expect(
        buildCreditDateReminders(
          snapshot: snapshot,
          settings: custom.withRepaymentAdvanceDays(id, 0),
          now: now,
        ).first.scheduledAt,
        DateTime(2026, 10, 13, 9, 30),
      );
      expect(
        buildCreditDateReminders(
          snapshot: snapshot,
          settings: custom
              .withRepaymentAdvanceDays(id, null)
              .copyWith(defaultRepaymentAdvanceDays: 5),
          now: now,
        ).first.scheduledAt,
        DateTime(2026, 10, 8, 9, 30),
      );
      expect(
        buildCreditDateReminders(
          snapshot: snapshot,
          settings: custom.withRepaymentTime(id, null).copyWith(hour: 18),
          now: now,
        ).first.scheduledAt,
        DateTime(2026, 9, 30, 18),
      );
    });

    test('按真实触发时间排序，并分别遵守出账与还款开关', () {
      final now = DateTime(2026, 9, 27);
      final snapshot = withBothDates(now: now);
      final dates = buildCreditDateReminders(
        snapshot: snapshot,
        settings: settings,
        now: now,
      );
      expect(dates.map((item) => item.type), [
        CreditDateReminderType.repayment,
        CreditDateReminderType.statement,
      ]);
      expect(dates.map((item) => item.scheduledAt), [
        DateTime(2026, 10, 13, 21),
        DateTime(2026, 10, 22, 21),
      ]);
      expect(dates.map((item) => item.daysBefore), [0, 3]);
      final statementOnly = buildCreditDateReminders(
        snapshot: snapshot,
        settings: settings.copyWith(repaymentDueEnabled: false),
        now: now,
      );
      expect(statementOnly.single.type, CreditDateReminderType.statement);
      final repaymentOnly = buildCreditDateReminders(
        snapshot: snapshot,
        settings: settings.copyWith(statementDateEnabled: false),
        now: now,
      );
      expect(repaymentOnly.single.type, CreditDateReminderType.repayment);
      expect(
        buildCreditDateReminders(
          snapshot: snapshot,
          settings: const ReminderSettings(
            enabled: true,
            cycleBudgetEnabled: true,
          ),
          now: now,
        ),
        isEmpty,
      );
    });

    test('当天尚未到提醒时刻可以安排，到时及错过后不补发', () {
      for (final hour in [20, 21, 22]) {
        final now = DateTime(2026, 10, 13, hour);
        final dates = buildCreditDateReminders(
          snapshot: withBothDates(now: now),
          settings: settings,
          now: now,
        );
        expect(
          dates.any((item) => item.type == CreditDateReminderType.repayment),
          hour < 21,
        );
        expect(dates.last.scheduledAt, DateTime(2026, 10, 22, 21));
      }
    });

    test('无欠款或已提前还清时，不以规则还款日伪造提醒', () {
      final now = DateTime(2026, 9, 27);
      for (final snapshot in [
        snapshotFor(netSpending: 0),
        snapshotFor(netSpending: 100, earlyRepayment: 100),
      ]) {
        expect(
          buildCreditDateReminders(
            snapshot: snapshot,
            settings: settings,
            now: now,
          ),
          isEmpty,
        );
      }
    });

    test('没有正式账单但有已出账流水时，也显示实际还款提醒', () {
      final now = DateTime(2026, 9, 27);
      final snapshot = snapshotFor(
        netSpending: 0,
        entries: [expenseFor()],
        now: now,
      );
      expect(snapshot.hasFormalStatement, isFalse);
      final dates = buildCreditDateReminders(
        snapshot: snapshot,
        settings: settings,
        now: now,
      );
      expect(dates.single.type, CreditDateReminderType.repayment);
      expect(dates.single.scheduledAt, DateTime(2026, 10, 13, 21));
    });

    test('缺少汇率时不生成不确定金额的提醒时间', () {
      final snapshot = snapshotFor(
        netSpending: 100,
        entries: [expenseFor(accountId: usdAccount.id, currencyCode: 'USD')],
        convert: (_, _, _) => null,
      );
      expect(
        buildCreditDateReminders(
          snapshot: snapshot,
          settings: settings,
          now: DateTime(2026, 9, 27),
        ),
        isEmpty,
      );
    });

    test('跨年提前与当天提醒保留准确日期和时分', () {
      final now = DateTime(2026, 12, 27);
      final snapshot = snapshotFor(
        netSpending: 0,
        now: now,
        statements: [
          statementFor(
            id: 'year-end',
            accountId: cnyAccount.id,
            statementDate: DateTime(2026, 12, 25),
            dueDate: DateTime(2027, 1, 2),
            amount: 500,
          ),
        ],
      );
      final advance = buildCreditDateReminders(
        snapshot: snapshot,
        settings: settings.copyWith(
          defaultRepaymentAdvanceDays: 3,
          hour: 8,
          minute: 5,
        ),
        now: now,
      );
      expect(advance.single.scheduledAt, DateTime(2026, 12, 30, 8, 5));
      final onDate = buildCreditDateReminders(
        snapshot: snapshot,
        settings: settings,
        now: now,
      );
      expect(onDate.single.scheduledAt, DateTime(2027, 1, 2, 21));
    });

    test('系统时区构造器在夏令时切换前后仍按日历日提前', () {
      tz_data.initializeTimeZones();
      final location = tz.getLocation('America/New_York');
      final now = tz.TZDateTime(location, 2026, 10, 30, 12);
      final snapshot = snapshotFor(
        netSpending: 0,
        now: now,
        statements: [
          statementFor(
            id: 'dst',
            accountId: cnyAccount.id,
            statementDate: DateTime(2026, 10, 25),
            dueDate: DateTime(2026, 11, 3),
            amount: 500,
          ),
        ],
      );
      final dates = buildCreditDateReminders(
        snapshot: snapshot,
        settings: settings.copyWith(
          defaultRepaymentAdvanceDays: 3,
          hour: 9,
          minute: 15,
        ),
        now: now,
        localDateTime: (date, hour, minute) => tz.TZDateTime(
          location,
          date.year,
          date.month,
          date.day,
          hour,
          minute,
        ),
      );
      expect(
        dates.single.scheduledAt,
        tz.TZDateTime(location, 2026, 10, 31, 9, 15),
      );
      expect(
        dates.single.scheduledAt.timeZoneOffset,
        const Duration(hours: -4),
      );
    });
  });

  group('CreditReminderSnapshot', () {
    test('无正式账单时，消费在出账日结转后即可提醒，未出账不提醒', () {
      final entries = <LedgerEntry>[expenseFor()];
      final before = snapshotFor(
        netSpending: 0,
        entries: entries,
        now: DateTime(2026, 9, 24, 23, 59),
      );
      expect(before.hasFormalStatement, isFalse);
      expect(before.hasOutstandingStatement, isFalse);
      expect(before.dueOutstandingAmount, 0);

      for (final now in <DateTime>[
        DateTime(2026, 9, 25),
        DateTime(2026, 9, 27),
      ]) {
        final billed = snapshotFor(netSpending: 0, entries: entries, now: now);
        expect(billed.hasFormalStatement, isFalse);
        expect(billed.hasOutstandingStatement, isTrue);
        expect(billed.dueOutstandingAmount, 1000);
        expect(billed.dueDate, DateTime(2026, 10, 13));
      }
    });

    test('流水结转待还扣除实际还款和到账退款，清零后不提醒', () {
      for (final amounts in <(double, double, double)>[
        (400, 200, 400),
        (1000, 0, 0),
        (1200, 0, 0),
        (0, 1000, 0),
      ]) {
        final (paid, refunded, expected) = amounts;
        final snapshot = snapshotFor(
          netSpending: 0,
          entries: <LedgerEntry>[
            expenseFor(),
            if (paid > 0)
              LedgerEntry(
                id: 'repayment',
                bookId: 'book',
                type: EntryType.transfer,
                amount: paid,
                accountId: 'debit',
                toAccountId: cnyAccount.id,
                categoryId: 'transfer',
                note: '',
                occurredAt: DateTime(2026, 9, 27),
              ),
            if (refunded > 0)
              LedgerEntry(
                id: 'refund',
                bookId: 'book',
                type: EntryType.refund,
                amount: refunded,
                accountId: cnyAccount.id,
                categoryId: 'expense',
                note: '',
                refundOf: 'previous-expense',
                occurredAt: DateTime(2026, 9, 26),
                settledAt: DateTime(2026, 9, 26),
              ),
          ],
        );
        expect(snapshot.dueOutstandingAmount, expected);
        expect(snapshot.hasOutstandingStatement, expected > 0);
      }
    });

    test('正式账单覆盖同一期消费后以正式待还为准，不重复结转', () {
      final snapshot = snapshotFor(
        netSpending: 0,
        entries: <LedgerEntry>[expenseFor()],
        statements: <BillingStatement>[
          statementFor(
            id: 'formal',
            accountId: cnyAccount.id,
            statementDate: DateTime(2026, 9, 25),
            dueDate: DateTime(2026, 10, 13),
            amount: 800,
            paid: 200,
          ),
        ],
      );
      expect(snapshot.dueOutstandingAmount, 600);
      expect(snapshot.overview.billedOutstanding, 600);
    });

    test('正式账单与流水结转同日到期合并，多币种按主体币种提醒', () {
      final snapshot = snapshotFor(
        netSpending: 100,
        entries: <LedgerEntry>[
          expenseFor(
            accountId: usdAccount.id,
            currencyCode: 'USD',
            amount: 100,
          ),
        ],
        statements: <BillingStatement>[
          statementFor(
            id: 'formal',
            accountId: cnyAccount.id,
            statementDate: DateTime(2026, 9, 25),
            dueDate: DateTime(2026, 10, 13),
            amount: 1000,
            paid: 800,
          ),
        ],
        convert: (amount, code, _) => code == 'USD' ? amount * 7 : amount,
      );
      expect(snapshot.dueDate, DateTime(2026, 10, 13));
      expect(snapshot.dueOutstandingAmount, 900);
      expect(snapshot.hasOutstandingStatement, isTrue);
    });

    test('流水结转早于正式账单到期时，使用结转的到期日和金额', () {
      final snapshot = snapshotFor(
        netSpending: 0,
        entries: <LedgerEntry>[
          expenseFor(
            accountId: usdAccount.id,
            currencyCode: 'USD',
            amount: 100,
          ),
        ],
        statements: <BillingStatement>[
          statementFor(
            id: 'later-formal',
            accountId: cnyAccount.id,
            statementDate: DateTime(2026, 9, 25),
            dueDate: DateTime(2026, 11, 13),
            amount: 1000,
          ),
        ],
        convert: (amount, code, _) => code == 'USD' ? amount * 7 : amount,
      );
      expect(snapshot.dueDate, DateTime(2026, 10, 13));
      expect(snapshot.dueOutstandingAmount, 700);
    });

    test('结转待还缺汇率时不拿同日人民币部分金额发提醒', () {
      final snapshot = snapshotFor(
        netSpending: 0,
        entries: <LedgerEntry>[
          expenseFor(),
          expenseFor(
            id: 'usd-expense',
            accountId: usdAccount.id,
            currencyCode: 'USD',
            amount: 100,
          ),
        ],
        convert: (amount, code, _) => code == 'USD' ? null : amount,
      );
      expect(snapshot.dueDate, DateTime(2026, 10, 13));
      expect(snapshot.dueOutstandingAmount, isNull);
      expect(snapshot.hasOutstandingStatement, isFalse);
    });

    test('出账提醒仅在当前账期存在待还金额时启用', () {
      expect(snapshotFor(netSpending: 0).hasUpcomingStatementDebt, isFalse);
      expect(snapshotFor(netSpending: 100).hasUpcomingStatementDebt, isTrue);
      expect(
        snapshotFor(
          netSpending: 100,
          earlyRepayment: 100,
        ).hasUpcomingStatementDebt,
        isFalse,
      );
      expect(
        snapshotFor(
          netSpending: 100,
          earlyRepayment: 120,
        ).hasUpcomingStatementDebt,
        isFalse,
      );
      expect(
        snapshotFor(
          netSpending: 100,
          earlyRepayment: 40,
        ).hasUpcomingStatementDebt,
        isTrue,
      );
    });

    test('已结清或零额账单不能被未出账消费误触发还款提醒', () {
      for (final amounts in <(double, double, double)>[
        (0, 0, 0),
        (100, 100, 0),
        (100, 0, 100),
      ]) {
        final (amount, paid, refunded) = amounts;
        final snapshot = snapshotFor(
          netSpending: 500,
          statements: <BillingStatement>[
            statementFor(
              id: 'settled',
              accountId: cnyAccount.id,
              statementDate: DateTime(2026, 9, 25),
              dueDate: DateTime(2026, 10, 13),
              amount: amount,
              paid: paid,
              refunded: refunded,
            ),
          ],
        );
        expect(snapshot.hasFormalStatement, isTrue);
        expect(snapshot.hasOutstandingStatement, isFalse);
        expect(snapshot.dueOutstandingAmount, 0);
      }
      expect(snapshotFor(netSpending: 500).hasOutstandingStatement, isFalse);
    });

    test('账期预算按 80%、达到与超出分为三级', () {
      expect(
        snapshotFor(netSpending: 3199).budgetAlertLevel,
        CycleBudgetAlertLevel.none,
      );
      expect(
        snapshotFor(netSpending: 3200).budgetAlertLevel,
        CycleBudgetAlertLevel.warning,
      );
      expect(
        snapshotFor(netSpending: 4000).budgetAlertLevel,
        CycleBudgetAlertLevel.reached,
      );
      expect(
        snapshotFor(netSpending: 4300).budgetAlertLevel,
        CycleBudgetAlertLevel.exceeded,
      );
      expect(
        snapshotFor(netSpending: 4300).budgetUsageRatio,
        closeTo(1.075, 1e-9),
      );
    });

    test('最近同日多币种账单合并，旧账单不冒充本期', () {
      final snapshot = snapshotFor(
        netSpending: 100,
        statements: <BillingStatement>[
          statementFor(
            id: 'old',
            accountId: cnyAccount.id,
            statementDate: DateTime(2026, 8, 25),
            dueDate: DateTime(2026, 9, 13),
            amount: 999,
          ),
          statementFor(
            id: 'cny',
            accountId: cnyAccount.id,
            statementDate: DateTime(2026, 9, 25),
            dueDate: DateTime(2026, 10, 13),
            amount: 3000,
            paid: 2000,
          ),
          statementFor(
            id: 'usd',
            accountId: usdAccount.id,
            statementDate: DateTime(2026, 9, 25),
            dueDate: DateTime(2026, 10, 15),
            amount: 100,
            paid: 50,
            currencyCode: 'USD',
          ),
        ],
        convert: (amount, code, _) => code == 'USD' ? amount * 7 : amount,
      );

      expect(snapshot.latestBilledAmount, 3700);
      expect(snapshot.latestOutstandingAmount, 1350);
      expect(snapshot.hasFormalStatement, isTrue);
      expect(snapshot.latestStatementSettled, isFalse);
    });

    test('还款提醒优先选择所有未结账单中最早到期的一张', () {
      final snapshot = snapshotFor(
        netSpending: 0,
        now: DateTime(2026, 9, 27),
        statements: <BillingStatement>[
          statementFor(
            id: 'overdue',
            accountId: cnyAccount.id,
            statementDate: DateTime(2026, 8, 25),
            dueDate: DateTime(2026, 9, 25),
            amount: 1200,
          ),
          statementFor(
            id: 'latest',
            accountId: cnyAccount.id,
            statementDate: DateTime(2026, 9, 25),
            dueDate: DateTime(2026, 10, 13),
            amount: 3703.85,
          ),
        ],
      );

      expect(snapshot.dueDate, DateTime(2026, 9, 25));
      expect(snapshot.daysUntilDue, -2);
      expect(snapshot.hasOutstandingStatement, isTrue);
      expect(snapshot.dueOutstandingAmount, 1200);
    });

    test('还款提醒金额只合并最早到期日的未结正式账单', () {
      final snapshot = snapshotFor(
        netSpending: 500,
        statements: <BillingStatement>[
          statementFor(
            id: 'cny',
            accountId: cnyAccount.id,
            statementDate: DateTime(2026, 8, 25),
            dueDate: DateTime(2026, 10, 13),
            amount: 1000,
            paid: 800,
          ),
          statementFor(
            id: 'usd',
            accountId: usdAccount.id,
            statementDate: DateTime(2026, 8, 25),
            dueDate: DateTime(2026, 10, 13),
            amount: 100,
            paid: 50,
            currencyCode: 'USD',
          ),
          statementFor(
            id: 'later',
            accountId: cnyAccount.id,
            statementDate: DateTime(2026, 9, 25),
            dueDate: DateTime(2026, 11, 13),
            amount: 3000,
          ),
        ],
        convert: (amount, code, _) => code == 'USD' ? amount * 7 : amount,
      );
      expect(snapshot.dueDate, DateTime(2026, 10, 13));
      expect(snapshot.dueOutstandingAmount, 550);
      expect(snapshot.hasOutstandingStatement, isTrue);
    });

    test('最近账单已结清时仍保留较早未结账单的还款提醒', () {
      final snapshot = snapshotFor(
        netSpending: 0,
        statements: <BillingStatement>[
          statementFor(
            id: 'older',
            accountId: cnyAccount.id,
            statementDate: DateTime(2026, 8, 25),
            dueDate: DateTime(2026, 9, 13),
            amount: 100,
          ),
          statementFor(
            id: 'latest-paid',
            accountId: cnyAccount.id,
            statementDate: DateTime(2026, 9, 25),
            dueDate: DateTime(2026, 10, 13),
            amount: 1000,
            paid: 1000,
          ),
        ],
      );
      expect(snapshot.latestStatementSettled, isTrue);
      expect(snapshot.hasOutstandingStatement, isTrue);
      expect(snapshot.dueOutstandingAmount, 100);
    });

    test('缺失汇率时不伪造正式账单合计', () {
      final snapshot = snapshotFor(
        netSpending: 0,
        statements: <BillingStatement>[
          statementFor(
            id: 'usd',
            accountId: usdAccount.id,
            statementDate: DateTime(2026, 9, 25),
            dueDate: DateTime(2026, 10, 15),
            amount: 100,
            currencyCode: 'USD',
          ),
        ],
        convert: (amount, code, _) => code == 'USD' ? null : amount,
      );

      expect(snapshot.formalStatementMissingConversion, isTrue);
      expect(snapshot.latestStatementSettled, isFalse);
      expect(snapshot.dueOutstandingAmount, isNull);
      expect(snapshot.hasOutstandingStatement, isFalse);
      expect(snapshot.hasUpcomingStatementDebt, isFalse);
    });
  });
}
