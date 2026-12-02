import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:verifin/app/investments/tiger_account.dart';
import 'package:verifin/pages/tiger_position_row.dart';

import 'support/test_harness.dart';

/// 构建会滚出视口的真实持仓组件。[index] 用于区分每行的显示名称和估值，
/// 前两行刻意模拟同一身份的重复持仓，验证其中一行展开时不会影响另一行。
Widget _position(int index) {
  return TigerPositionRow(
    position: TigerPosition({
      'symbol': index < 2 ? 'DUP' : 'STK$index',
      'name': '测试持仓（$index）',
      'currency': 'USD',
      'market': 'US',
      'secType': 'STK',
      'positionQty': '10',
    }),
    occurrence: index == 1 ? 1 : 0,
    averageCost: '100.00 USD',
    marketValue: '${1000 + index}.00 USD',
    unrealizedPnl: '0 USD',
  );
}

/// 验证真实持仓行的展开状态能跨滚动恢复，并与列表偏移、其他行相互独立。
void main() {
  testWidgets('滚动后懒加载持仓不读取列表偏移，重建后同一证券的各行分别保留展开状态', (t) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await t.pumpWidget(
      zhMaterialApp(
        home: Scaffold(
          body: ListView.builder(
            key: const PageStorageKey('tiger-review-list'),
            controller: controller,
            itemCount: 60,
            itemBuilder: (_, index) => _position(index),
          ),
        ),
      ),
    );
    await t.pumpAndSettle();
    final first = find.textContaining('测试持仓（0）');
    final second = find.textContaining('测试持仓（1）');
    await t.tap(first);
    await t.pumpAndSettle();
    expect(find.text('1000.00 USD'), findsOneWidget);
    expect(find.text('1001.00 USD'), findsNothing);

    // 跳到足够远的位置使开始两项被回收，同时触发 ListView 保存真实滚动偏移。
    controller.jumpTo(controller.position.maxScrollExtent);
    await t.pumpAndSettle();
    expect(t.takeException(), isNull);
    expect(first, findsNothing);
    expect(second, findsNothing);

    controller.jumpTo(0);
    await t.pumpAndSettle();
    expect(t.takeException(), isNull);
    expect(find.text('1000.00 USD'), findsOneWidget);
    expect(find.text('1001.00 USD'), findsNothing);
    await t.tap(second);
    await t.pumpAndSettle();
    expect(find.text('1000.00 USD'), findsOneWidget);
    expect(find.text('1001.00 USD'), findsOneWidget);
  });
}
