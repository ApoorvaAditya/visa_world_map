import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/flap_number.dart';

import '../../../../helpers/pump_app.dart';

void main() {
  Future<void> show(
    WidgetTester tester,
    String text, {
    int padding = 0,
    bool reduceMotion = false,
  }) => tester.pumpApp(
    MediaQuery(
      data: MediaQueryData(disableAnimations: reduceMotion),
      child: Scaffold(
        body: Center(
          child: FlapNumber(
            text,
            padding: padding,
            style: const TextStyle(fontSize: 36),
          ),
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
    await tester.pump(const Duration(milliseconds: 120));
    // The first figure stays, and each of the others starts a little later.
    expect(flaps(), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 80));
    expect(flaps(), findsNWidgets(2));
    await tester.pump(const Duration(milliseconds: 300));
    expect(flaps(), findsWidgets);
    expect(vibrations, isEmpty);
    await tester.pumpAndSettle();
    expect(figures(tester), ['1', '6', '0']);
    expect(flaps(), findsNothing);
    expect(vibrations, ['HapticFeedbackType.lightImpact']);
  });

  /// The sounds that the system is asked for from now on.
  List<String> sounds(WidgetTester tester) {
    final sounds = <String>[];
    const ios = MethodChannel('visado/sound');
    final messenger = tester.binding.defaultBinaryMessenger
      ..setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'SystemSound.play') sounds.add('${call.arguments}');
        return null;
      })
      ..setMockMethodCallHandler(ios, (call) async {
        sounds.add(call.method);
        return null;
      });
    addTearDown(
      () => messenger
        ..setMockMethodCallHandler(SystemChannels.platform, null)
        ..setMockMethodCallHandler(ios, null),
    );
    return sounds;
  }

  testWidgets(
    'ticks for each flap that lands',
    (tester) async {
      final heard = sounds(tester);
      await show(tester, '150');
      expect(heard, isEmpty);
      await show(tester, '158');
      final isIos = defaultTargetPlatform == TargetPlatform.iOS;
      // The speaker is woken when the first flap starts to fall.
      expect(heard, isIos ? ['wake'] : isEmpty);
      heard.clear();
      for (var step = 0; step < 80; step++) {
        await tester.pump(const Duration(milliseconds: 10));
      }
      // Three figures on the way, and the new one.
      expect(heard, List.filled(4, isIos ? 'tick' : 'SystemSoundType.click'));
    },
    variant: const TargetPlatformVariant({
      TargetPlatform.iOS,
      TargetPlatform.android,
    }),
  );

  testWidgets('is silent with reduced motion', (tester) async {
    final heard = sounds(tester);
    await show(tester, '157', reduceMotion: true);
    await show(tester, '158', reduceMotion: true);
    await tester.pumpAndSettle();
    expect(heard, isEmpty);
  });

  testWidgets('is silent while something covers it', (tester) async {
    final heard = sounds(tester);
    final number = ValueNotifier('157');
    addTearDown(number.dispose);
    await tester.pumpApp(
      Scaffold(
        body: ValueListenableBuilder(
          valueListenable: number,
          builder: (context, number, _) =>
              FlapNumber(number, style: const TextStyle(fontSize: 36)),
        ),
      ),
    );
    showDialog<void>(
      context: tester.element(find.byType(FlapNumber)),
      builder: (_) => const SizedBox.shrink(),
    ).ignore();
    await tester.pumpAndSettle();
    number.value = '160';
    await tester.pumpAndSettle();
    expect(figures(tester), ['1', '6', '0']);
    expect(heard, isEmpty);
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

  testWidgets('flips past a few figures on the way', (tester) async {
    await show(tester, '150');
    await show(tester, '158');
    final seen = <String>{};
    for (var step = 0; step < 80; step++) {
      await tester.pump(const Duration(milliseconds: 10));
      seen.addAll(figures(tester));
    }
    expect(seen, containsAll(['0', '5', '6', '7', '8']));
    expect(figures(tester), ['1', '5', '8']);
  });

  testWidgets('goes on from the falling flap when it changes again', (
    tester,
  ) async {
    final vibrations = <MethodCall>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'HapticFeedback.vibrate') vibrations.add(call);
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await show(tester, '128');
    for (final next in ['035', '199', '064', '128', '071']) {
      final before = figures(tester);
      await show(tester, next);
      // What was in sight is still there: nothing jumps.
      expect(figures(tester), before);
      await tester.pump(const Duration(milliseconds: 50));
    }
    await tester.pumpAndSettle();
    expect(figures(tester), ['0', '7', '1']);
    expect(flaps(), findsNothing);
    expect(vibrations, hasLength(1));
  });

  testWidgets('a zero that comes past stays dim where it fills up', (
    tester,
  ) async {
    // Whenever the second change comes, also while a zero is falling.
    for (var wait = 0; wait <= 600; wait += 20) {
      await tester.pumpWidget(const SizedBox.shrink());
      await show(tester, '035', padding: 1);
      await show(tester, '128');
      await tester.pump(Duration(milliseconds: wait));
      await show(tester, '035', padding: 1);
      await tester.pumpAndSettle();
      expect(figures(tester), ['0', '3', '5']);
      final scheme = Theme.of(tester.element(find.byType(FlapNumber)))
          .colorScheme;
      expect(
        [
          for (final figure in ['0', '3', '5'])
            tester.widget<Text>(find.text(figure)).style?.color ==
                scheme.onSurfaceVariant,
        ],
        [true, false, false],
        reason: 'after $wait ms',
      );
    }
  });

  testWidgets('grows and shrinks by a tile', (tester) async {
    await show(tester, '99');
    await show(tester, '100');
    await tester.pumpAndSettle();
    expect(figures(tester), ['1', '0', '0']);
    await show(tester, '99');
    await tester.pumpAndSettle();
    expect(figures(tester), ['9', '9']);
  });

  testWidgets('dims only the figures that fill it up', (tester) async {
    Future<List<bool>> dimmed(String text, int padding) async {
      await tester.pumpWidget(const SizedBox.shrink());
      await show(tester, text, padding: padding);
      final scheme = Theme.of(tester.element(find.byType(FlapNumber)));
      return [
        for (final figure in tester.widgetList<Text>(
          find.descendant(
            of: find.byType(FlapNumber),
            matching: find.byType(Text),
          ),
        ))
          figure.style?.color == scheme.colorScheme.onSurfaceVariant,
      ];
    }

    expect(await dimmed('057', 1), [true, false, false]);
    // A number of zero still has one figure of its own.
    expect(await dimmed('000', 2), [true, true, false]);
    expect(await dimmed('100', 0), [false, false, false]);
  });

  testWidgets('says nothing itself to screen readers', (tester) async {
    final semantics = tester.ensureSemantics();
    await show(tester, '157');
    expect(find.bySemanticsLabel('157'), findsNothing);
    semantics.dispose();
  });
}
