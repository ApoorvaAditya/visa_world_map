import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/fading_text.dart';

import '../helpers/pump_app.dart';

void main() {
  Future<void> show(
    WidgetTester tester,
    String text, {
    bool reduceMotion = false,
  }) => tester.pumpApp(
    MediaQuery(
      data: MediaQueryData(disableAnimations: reduceMotion),
      child: Center(child: FadingText(text)),
    ),
  );

  List<String?> shown(WidgetTester tester) => [
    for (final text in tester.widgetList<Text>(find.byType(Text))) text.data,
  ];

  testWidgets('fades from one to the next', (tester) async {
    await show(tester, 'one');
    expect(shown(tester), ['one']);
    await show(tester, 'two');
    await tester.pump(const Duration(milliseconds: 50));
    expect(shown(tester), ['one', 'two']);
    await tester.pumpAndSettle();
    expect(shown(tester), ['two']);
  });

  testWidgets('never shows more than two, and ends on the latest', (
    tester,
  ) async {
    await show(tester, '0');
    for (var number = 1; number <= 30; number++) {
      await show(tester, '$number');
      await tester.pump(const Duration(milliseconds: 20));
      expect(shown(tester).length, lessThanOrEqualTo(2));
    }
    await tester.pumpAndSettle();
    expect(shown(tester), ['30']);
  });

  testWidgets('changes at once with reduced motion', (tester) async {
    await show(tester, 'one', reduceMotion: true);
    await show(tester, 'two', reduceMotion: true);
    await tester.pump();
    expect(shown(tester), ['two']);
  });
}
