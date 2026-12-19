import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter_test/flutter_test.dart';
import 'package:verifin/app/amount_format.dart' as amount_format;
import 'package:verifin/app/common_widgets.dart';
import 'package:verifin/app/models.dart';
import 'package:verifin/l10n/app_localizations.dart';

import 'support/test_harness.dart';

/// 覆盖 [TransactionTile] 的展示：分类层级、备注/无备注副行、标签、智能时间。
void main() {
  setUp(() {
    amount_format.moneyUnitStyle = MoneyUnitStyle.symbol;
    amount_format.hideUnitInSingleCurrency = true;
    amount_format.activeBookUsesMultipleCurrencies = false;
  });

  final account = Account(
    id: 'acc1',
    bookId: 'b1',
    name: '招商银行',
    type: AccountType.debitCard,
    groupId: 'g1',
    initialBalance: 0,
    iconCode: 'wallet',
    note: '',
    includeInAssets: true,
    hidden: false,
  );
  const categories = <Category>[
    Category(
      id: 'food',
      label: '食品餐饮',
      type: EntryType.expense,
      iconCode: 'restaurant',
    ),
    Category(
      id: 'lunch',
      label: '午餐',
      type: EntryType.expense,
      iconCode: 'restaurant',
      parentId: 'food',
    ),
  ];
  const tags = <Tag>[
    Tag(id: 't1', label: '出差'),
    Tag(id: 't2', label: '报销'),
    Tag(id: 't3', label: '客户'),
  ];

  LedgerEntry entry({
    String categoryId = 'lunch',
    String note = '',
    List<String> tagIds = const <String>[],
    DateTime? occurredAt,
  }) {
    return LedgerEntry(
      id: 'e1',
      bookId: 'b1',
      type: EntryType.expense,
      amount: 30,
      categoryId: categoryId,
      accountId: 'acc1',
      note: note,
      occurredAt: occurredAt ?? DateTime(2020, 1, 15, 9, 0),
      tagIds: tagIds,
    );
  }

  Future<void> pumpTile(
    WidgetTester tester,
    LedgerEntry e, {
    bool showDate = false,
    String? baseCurrencyCode,
    List<Account>? tileAccounts,
    double? runningBalance,
  }) async {
    await tester.pumpWidget(
      zhMaterialApp(
        home: Scaffold(
          body: TransactionTile(
            e,
            accounts: tileAccounts ?? <Account>[account],
            categories: categories,
            tags: tags,
            showDate: showDate,
            baseCurrencyCode: baseCurrencyCode,
            runningBalance: runningBalance,
          ),
        ),
      ),
    );
  }

  testWidgets('交易标题只展示选中的分类，直接选顶级分类时保留其名称', (tester) async {
    await pumpTile(tester, entry());
    expect(find.text('食品餐饮'), findsNothing);
    expect(find.text('午餐'), findsOneWidget);
    expect(find.text(' · '), findsOneWidget); // 仅时间与账户之间保留分隔点。

    await pumpTile(tester, entry(categoryId: 'food'));
    expect(find.text('食品餐饮'), findsOneWidget);
    expect(find.text('午餐'), findsNothing);
  });

  testWidgets('最近交易按行分配宽度，长账户名不截断短分类，备注单独占用第三行', (tester) async {
    addTearDown(() => tester.binding.setSurfaceSize(null));
    const note = '京东生鲜超市';
    for (final width in [393.0, 320.0]) {
      await tester.binding.setSurfaceSize(Size(width, 852));
      await tester.pumpWidget(
        zhMaterialApp(
          home: Scaffold(
            // 预留首页和卡片左右边距，按实际显示空间检查省略号。
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: TransactionTile(
                entry(note: note),
                accounts: [account.copyWith(name: '中国银行信用卡·人民币')],
                categories: categories,
                showDate: true,
              ),
            ),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
      expect(find.text('食品餐饮'), findsNothing);
      for (final label in ['午餐', note]) {
        final paragraph = tester.renderObject<RenderParagraph>(
          find.text(label),
        );
        expect(
          paragraph.didExceedMaxLines,
          isFalse,
          reason: '宽度 $width 时应完整显示 $label',
        );
      }
    }
  });

  testWidgets('部分退款和全额退款都紧跟分类右侧，长分类在窄屏也不挤掉标签', (tester) async {
    addTearDown(() => tester.binding.setSurfaceSize(null));
    for (final width in [393.0, 320.0]) {
      await tester.binding.setSurfaceSize(Size(width, 852));
      for (final (name, settled, label) in [
        ('午餐', 10.0, '部分退款'),
        ('淘宝购物日用百货及厨房用品', 30.0, '全额退款'),
      ]) {
        await tester.pumpWidget(
          zhMaterialApp(
            home: Scaffold(
              body: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30),
                child: TransactionTile(
                  entry(),
                  accounts: [account],
                  categories: [
                    categories.first,
                    categories.last.copyWith(label: name),
                  ],
                  settledRefundAmount: settled,
                ),
              ),
            ),
          ),
        );
        expect(tester.takeException(), isNull);
        final categoryRect = tester.getRect(find.text(name));
        final badgeRect = tester.getRect(find.text(label));
        expect(badgeRect.center.dy, closeTo(categoryRect.center.dy, 1));
        // 间距包含分类与标签的空隙以及标签内部左边距。
        expect(
          badgeRect.left - categoryRect.right,
          inInclusiveRange(6.0, 13.0),
        );
      }
    }
  });

  testWidgets('窄屏英文消费行按原币区分退款，折算净额归零也不提前显示全退', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final expense = entry().copyWith(
      currencyCode: 'USD',
      baseAmount: 210,
      refundedBaseAmount: 210,
    );
    Future<void> showRefund(double settled) async {
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: TransactionTile(
              expense,
              accounts: [account],
              categories: categories,
              baseCurrencyCode: 'CNY',
              settledRefundAmount: settled,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }

    await showRefund(29.99);
    expect(find.text('Partial refund'), findsOneWidget);
    expect(find.text('Full refund'), findsNothing);
    await showRefund(30);
    expect(find.text('Full refund'), findsOneWidget);
    expect(find.text('Partial refund'), findsNothing);
  });

  testWidgets('无备注时只在时间旁显示一次账户名', (tester) async {
    await pumpTile(tester, entry(note: ''));
    // 缺少备注时不重复显示账户名。
    expect(find.text('招商银行'), findsOneWidget);
  });

  testWidgets('备注单独显示在账户下方', (tester) async {
    await pumpTile(tester, entry(note: '打车回家'));
    expect(find.text('打车回家'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('打车回家')).dy,
      greaterThan(tester.getTopLeft(find.text('招商银行')).dy),
    );
    expect(find.text('招商银行'), findsOneWidget);
  });

  testWidgets('副行展示标签，最多两个、更多收成 +N', (tester) async {
    await pumpTile(tester, entry(tagIds: <String>['t1', 't2', 't3']));
    expect(find.textContaining('#出差'), findsOneWidget);
    expect(find.textContaining('#报销'), findsOneWidget);
    // 三个标签只展示前两个，第三个收成 +1。
    expect(find.textContaining('+1'), findsOneWidget);
    expect(find.textContaining('#客户'), findsNothing);
  });

  testWidgets('showDate=true 时往年交易带年月日与时间', (tester) async {
    await pumpTile(
      tester,
      entry(occurredAt: DateTime(2020, 1, 15, 9, 0)),
      showDate: true,
    );
    expect(find.text('2020/01/15 09:00'), findsOneWidget);
  });

  testWidgets('showDate=false（默认）只显示时分、不带日期', (tester) async {
    await pumpTile(tester, entry(occurredAt: DateTime(2020, 1, 15, 9, 0)));
    expect(find.text('09:00'), findsOneWidget);
    expect(find.textContaining('2020/01/15'), findsNothing);
  });

  testWidgets('参考折算与账户同行，备注和标签在下一行，汇率留在详情', (tester) async {
    final item = entry(
      note: '订阅',
      tagIds: ['t1'],
    ).copyWith(currencyCode: 'USD', referenceBaseAmount: 210, baseAmount: 210);
    await pumpTile(
      tester,
      item,
      tileAccounts: [account.copyWith(currencyCode: 'USD')],
      baseCurrencyCode: 'CNY',
    );
    final time = tester.getCenter(find.text('09:00'));
    final bank = tester.getCenter(find.text('招商银行'));
    final amount = tester.getCenter(find.text('≈ 210 ¥'));
    final note = tester.getCenter(find.text('订阅'));
    final tag = tester.getCenter(find.text('#出差'));
    expect(time.dy, closeTo(bank.dy, 1));
    expect(bank.dy, closeTo(amount.dy, 1));
    expect(amount.dx, greaterThan(bank.dx));
    expect(note.dy, greaterThan(bank.dy));
    expect(tag.dy, closeTo(note.dy, 1));
    expect(tag.dx, greaterThan(note.dx));
    expect(find.textContaining('汇率'), findsNothing);
  });

  testWidgets('跨币种交易以原币为主金额并显示账户实际金额', (tester) async {
    amount_format.activeBookUsesMultipleCurrencies = true;
    await pumpTile(
      tester,
      LedgerEntry(
        id: 'foreign',
        bookId: 'b1',
        type: EntryType.expense,
        amount: 10,
        currencyCode: 'USD',
        accountAmount: 72,
        baseAmount: 72,
        conversionSource: ConversionSource.manual,
        categoryId: 'lunch',
        accountId: account.id,
        note: '',
        occurredAt: DateTime(2026, 8, 1),
      ),
      baseCurrencyCode: 'CNY',
    );

    expect(find.text('-10 \$'), findsOneWidget);
    expect(find.text('72 ¥'), findsOneWidget);
    expect(find.text('-72'), findsNothing);
  });

  testWidgets('同币种转账不显示换算副行（两端单位相同，纯重复）', (tester) async {
    const to = Account(
      id: 'acc2',
      bookId: 'b1',
      name: '现金',
      type: AccountType.cash,
      groupId: null,
      initialBalance: 0,
      iconCode: 'cash',
      note: '',
      includeInAssets: true,
      hidden: false,
    );
    await pumpTile(
      tester,
      LedgerEntry(
        id: 'same',
        bookId: 'b1',
        type: EntryType.transfer,
        amount: 100,
        currencyCode: 'CNY',
        accountAmount: 100,
        toAccountAmount: 100,
        baseAmount: 0,
        categoryId: 'transfer_out',
        accountId: account.id,
        toAccountId: to.id,
        note: '',
        occurredAt: DateTime(2026, 8, 1),
      ),
      tileAccounts: <Account>[account, to],
      baseCurrencyCode: 'CNY',
    );

    // 主金额不带单位，副行也不该再出现「100 ¥ → 100 ¥」。
    // 账户名标签「招商银行 → 现金」是正常信息，这里只要求不再出现带单位的换算副行。
    expect(find.textContaining('¥'), findsNothing);
  });

  testWidgets('跨币种转账保留两端单位（反向保护）', (tester) async {
    amount_format.moneyUnitStyle = MoneyUnitStyle.code;
    amount_format.activeBookUsesMultipleCurrencies = true;
    const usd = Account(
      id: 'acc2',
      bookId: 'b1',
      name: '美元现金',
      type: AccountType.cash,
      groupId: null,
      initialBalance: 0,
      iconCode: 'cash',
      note: '',
      includeInAssets: true,
      hidden: false,
      currencyCode: 'USD',
    );
    await pumpTile(
      tester,
      LedgerEntry(
        id: 'fx',
        bookId: 'b1',
        type: EntryType.transfer,
        amount: 720,
        currencyCode: 'CNY',
        accountAmount: 720,
        toAccountAmount: 100,
        baseAmount: 0,
        categoryId: 'transfer_out',
        accountId: account.id,
        toAccountId: usd.id,
        note: '',
        occurredAt: DateTime(2026, 8, 1),
      ),
      tileAccounts: <Account>[account, usd],
      baseCurrencyCode: 'CNY',
    );

    // 两端币种不同，必须保留单位才能分辨哪端是哪种币。
    expect(find.text('CNY 720 → USD 100'), findsOneWidget);
  });

  testWidgets('逐笔结余在单币种账本不带单位', (tester) async {
    await pumpTile(tester, entry(), runningBalance: 970);

    expect(find.textContaining('余额'), findsOneWidget);
    expect(find.textContaining('970'), findsOneWidget);
    expect(find.textContaining('¥'), findsNothing);
  });

  testWidgets('逐笔结余在多币种账本保留单位（反向保护）', (tester) async {
    amount_format.activeBookUsesMultipleCurrencies = true;
    await pumpTile(tester, entry(), runningBalance: 970);

    expect(find.textContaining('970 ¥'), findsOneWidget);
  });
}
