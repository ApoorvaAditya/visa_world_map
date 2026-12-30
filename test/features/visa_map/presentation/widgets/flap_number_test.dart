import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/flap_number.dart';

import '../../../../helpers/pump_app.dart';

void main() {
  Future<void> show(
    WidgetTester tester,
    String text, {
    bool reduceMotion = false,
  }) => tester.pumpApp(
    MediaQuery(
      data: MediaQueryData(disableAnimations: reduceMotion),
      child: Scaffold(
        body: Center(
          child: FlapNumber(text, style: const TextStyle(fontSize: 36)),
        ),
      ),
    ),
  );

  /// The figures on the tiles, in order, each once.
  List<String> figures(WidgetTester tester) => [
    for (final text in tester.widgetList<Text>(
      find.descendant(of: find.byType(FlapNumber), matching: find.byType(Text)),
    ))
      text.data ?? '',
  ];

  Finder flaps() => find.descendant(
    of: find.byType(FlapNumber),
    matching: find.byType(Transform),
  );

  testWidgets('shows each figure on a tile, still', (tester) async {
    await show(tester, '157');
    expect(figures(tester), ['1', '5', '7']);
    expect(flaps(), findsNothing);
  });

  testWidgets('flips only the figures that change, and lands', (tester) async {
    final vibrations = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'HapticFeedback.vibrate') {
          vibrations.add('${call.arguments}');
        }
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await show(tester, '157');
    await show(tester, '160');
    await tester.pump(const Duration(milliseconds: 60));
    // The first figure stays; the other two are falling.
    expect(flaps(), findsNWidgets(2));
    await tester.pump(const Duration(milliseconds: 130));
    // The last one is landing, the middle one may still fall.
    expect(flaps(), findsWidgets);
    expect(vibrations, isEmpty);
    await tester.pumpAndSettle();
    expect(figures(tester), ['1', '6', '0']);
    expect(flaps(), findsNothing);
    expect(vibrations, ['HapticFeedbackType.lightImpact']);
  });

  testWidgets('fades instead with reduced motion', (tester) async {
    await show(tester, '157', reduceMotion: true);
    await show(tester, '158', reduceMotion: true);
    await tester.pump(const Duration(milliseconds: 100));
    expect(flaps(), findsNothing);
    expect(
      find.descendant(
        of: find.byType(FlapNumber),
        matching: find.byType(Opacity),
      ),
      findsNWidgets(2),
    );
    await tester.pumpAndSettle();
    expect(figures(tester), ['1', '5', '8']);
  });

  testWidgets('grows and shrinks by a tile', (tester) async {
    await show(tester, '99');
    await show(tester, '100');
    await tester.pump(const Duration(milliseconds: 100));
    // The new tile comes in from blank.
    expect(figures(tester), containsAllInOrder(['1', '9', '9']));
    await tester.pumpAndSettle();
    expect(figures(tester), ['1', '0', '0']);

    await show(tester, '99');
    await tester.pump(const Duration(milliseconds: 100));
    expect(figures(tester), contains(' '));
    await tester.pumpAndSettle();
    expect(figures(tester), ['9', '9']);
  });

  testWidgets('puts a separator between the tiles, on none', (tester) async {
    await show(tester, '1,234');
    expect(figures(tester), ['1', ',', '2', '3', '4']);
    expect(
      find.descendant(
        of: find.byType(FlapNumber),
        matching: find.byType(DecoratedBox),
      ),
      findsNWidgets(4),
    );
  });

  testWidgets('says nothing itself to screen readers', (tester) async {
    final semantics = tester.ensureSemantics();
    await show(tester, '157');
    expect(find.bySemanticsLabel('157'), findsNothing);
    semantics.dispose();
  });
}
