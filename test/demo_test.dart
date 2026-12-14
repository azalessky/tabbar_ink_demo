import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabbar_ink_demo/main.dart';

void main() {
  testWidgets('Both date rows accept edge taps and share selection', (
    tester,
  ) async {
    await tester.pumpWidget(const Demo());
    final bars = find.byType(TabBar);
    expect(
      tester.widgetList<TabBar>(bars).map((bar) => bar.clipInkToIndicator),
      [false, true],
    );
    for (final i in [0, 1]) {
      await tester.ensureVisible(bars.at(i));
      await tester.pumpAndSettle();
      final bounds = tester.getRect(bars.at(i));
      await tester.tapAt(
        i == 0
            ? bounds.centerLeft + const Offset(3, 0)
            : bounds.centerRight - const Offset(3, 0),
      );
      await tester.pumpAndSettle();
      for (final bar in tester.elementList(bars)) {
        expect(DefaultTabController.of(bar).index, i == 0 ? 0 : 2);
      }
    }
  });
}
