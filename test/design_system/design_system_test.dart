import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNButton, CNButtonStyle, CNSegmentedControl;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/adaptive_buttons.dart';
import 'package:visa_world_map/design_system/adaptive_pop_up_button.dart';
import 'package:visa_world_map/design_system/adaptive_segmented_control.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/ui_style.dart';

import '../helpers/pump_app.dart';

enum _Choice { a, b, c }

void main() {
  testWidgets('another style reaches what is already there', (tester) async {
    final seen = <UiStyle>[];
    final child = Builder(
      builder: (context) {
        seen.add(UiStyle.of(context));
        return const SizedBox.shrink();
      },
    );
    for (final style in [UiStyle.apple, UiStyle.apple, UiStyle.material]) {
      await tester.pumpWidget(UiStyleOverride(style: style, child: child));
    }
    expect(seen, [UiStyle.apple, UiStyle.material]);
  });

  group('UiStyle.forPlatform', () {
    test('Apple platforms use native controls, everything else Material', () {
      for (final platform in TargetPlatform.values) {
        final expected =
            platform == TargetPlatform.iOS || platform == TargetPlatform.macOS
            ? UiStyle.apple
            : UiStyle.material;
        expect(
          UiStyle.forPlatform(platform, isWeb: false),
          expected,
          reason: '$platform',
        );
      }
    });

    test('the web draws the look of Apple (no native views)', () {
      for (final platform in TargetPlatform.values) {
        expect(UiStyle.forPlatform(platform, isWeb: true), UiStyle.appleDrawn);
      }
    });
  });

  test('every AppIcon names an SF Symbol', () {
    for (final icon in [AppIcons.add, AppIcons.remove, AppIcons.settings]) {
      expect(icon.sfSymbol, isNotEmpty);
    }
  });

  Future<void> pumpOn(
    WidgetTester tester,
    TargetPlatform platform,
    Widget child,
  ) async {
    await tester.pumpApp(
      Center(child: child),
      theme: ThemeData(platform: platform),
    );
    // Native controls start internal timers; let them finish.
    await tester.pump(const Duration(seconds: 1));
  }

  group('AdaptiveIconButton', () {
    testWidgets('Material: labeled icon button per emphasis', (tester) async {
      for (final emphasis in ButtonEmphasis.values) {
        await pumpOn(
          tester,
          TargetPlatform.android,
          AdaptiveIconButton(
            icon: AppIcons.add,
            label: 'Add',
            emphasis: emphasis,
            onPressed: () {},
          ),
        );
        expect(find.byTooltip('Add'), findsOneWidget);
        expect(find.byIcon(Icons.add), findsOneWidget);
      }
    });

    testWidgets('Material: null onPressed disables it', (tester) async {
      await pumpOn(
        tester,
        TargetPlatform.android,
        const AdaptiveIconButton(
          icon: AppIcons.add,
          label: 'Add',
          onPressed: null,
        ),
      );
      expect(
        tester.widget<IconButton>(find.byType(IconButton)).onPressed,
        isNull,
      );
    });

    for (final platform in [TargetPlatform.iOS, TargetPlatform.macOS]) {
      testWidgets('$platform: native glass button with label', (tester) async {
        await pumpOn(
          tester,
          platform,
          const AdaptiveIconButton(
            icon: AppIcons.add,
            label: 'Add',
            emphasis: ButtonEmphasis.prominent,
            onPressed: null,
          ),
        );
        final button = tester.widget<CNButton>(find.byType(CNButton));
        expect(button.semanticLabel, 'Add');
        expect(button.icon?.name, AppIcons.add.sfSymbol);
        expect(button.enabled, isFalse);
        expect(button.config.style, CNButtonStyle.prominentGlass);
        expect(find.byType(IconButton), findsNothing);
      });
    }
  });

  group('AdaptiveButton', () {
    testWidgets('Material: filled, tonal or text button', (tester) async {
      final expected = {
        ButtonEmphasis.prominent: FilledButton,
        ButtonEmphasis.standard: FilledButton,
        ButtonEmphasis.subtle: TextButton,
        ButtonEmphasis.destructive: FilledButton,
      };
      for (final MapEntry(key: emphasis, value: type) in expected.entries) {
        await pumpOn(
          tester,
          TargetPlatform.android,
          AdaptiveButton(label: 'Go', emphasis: emphasis, onPressed: () {}),
        );
        expect(find.widgetWithText(type, 'Go'), findsOneWidget);
      }
    });

    testWidgets('iOS: native glass button', (tester) async {
      var taps = 0;
      await pumpOn(
        tester,
        TargetPlatform.iOS,
        AdaptiveButton(label: 'Go', onPressed: () => taps++),
      );
      final button = tester.widget<CNButton>(find.byType(CNButton));
      expect(button.label, 'Go');
      expect(button.enabled, isTrue);
      button.onPressed?.call();
      expect(taps, 1);
    });
  });

  group('native buttons have readable labels', () {
    for (final emphasis in ButtonEmphasis.values) {
      testWidgets(emphasis.name, (tester) async {
        await pumpOn(
          tester,
          TargetPlatform.iOS,
          AdaptiveButton(label: 'Go', emphasis: emphasis, onPressed: () {}),
        );
        final button = tester.widget<CNButton>(find.byType(CNButton));
        final colors = Theme.of(tester.element(find.byType(CNButton)))
            .colorScheme;
        expect(
          (button.tint, button.config.labelColor),
          switch (emphasis) {
            ButtonEmphasis.subtle || ButtonEmphasis.standard => (null, null),
            ButtonEmphasis.prominent => (colors.primary, colors.onPrimary),
            ButtonEmphasis.destructive => (null, colors.error),
          },
        );
      });
    }
  });

  group('AdaptiveSegmentedControl', () {
    AdaptiveSegmentedControl<_Choice> control(
      ValueChanged<_Choice> onChanged,
    ) => AdaptiveSegmentedControl<_Choice>(
      values: _Choice.values,
      selected: _Choice.b,
      labelOf: (c) => c.name.toUpperCase(),
      semanticLabel: 'Choice',
      onChanged: onChanged,
    );

    testWidgets('Material: tapping a segment reports its value', (
      tester,
    ) async {
      _Choice? picked;
      await pumpOn(tester, TargetPlatform.android, control((c) => picked = c));
      await tester.tap(find.text('C'));
      expect(picked, _Choice.c);
    });

    testWidgets('web: a drawn control in the style of Apple', (tester) async {
      _Choice? picked;
      final semantics = tester.ensureSemantics();
      await tester.pumpApp(
        Center(
          child: UiStyleOverride(
            style: UiStyle.appleDrawn,
            child: control((c) => picked = c),
          ),
        ),
      );
      expect(find.bySemanticsLabel('Choice'), findsOneWidget);
      await tester.tap(find.text('C'));
      await tester.pumpAndSettle();
      expect(picked, _Choice.c);
      semantics.dispose();
    });

    for (final direction in TextDirection.values) {
      testWidgets('web: a finger slides over the drawn control in '
          '${direction.name}', (tester) async {
        final semantics = tester.ensureSemantics();
        final picked = <_Choice>[];
        await tester.pumpApp(
          Directionality(
            textDirection: direction,
            child: Center(
              child: UiStyleOverride(
                style: UiStyle.appleDrawn,
                child: control(picked.add),
              ),
            ),
          ),
        );
        // The one that is on says so, and does not report itself again.
        expect(
          tester.getSemantics(find.text('B')),
          isSemantics(isSelected: true, isButton: true, label: 'B'),
        );
        await tester.tap(find.text('B'));
        expect(picked, isEmpty);
        final gesture = await tester.startGesture(
          tester.getCenter(find.text('B')),
        );
        await gesture.moveTo(tester.getCenter(find.text('C')));
        await gesture.moveBy(const Offset(1, 0));
        await gesture.up();
        await tester.pumpAndSettle();
        expect(picked, isNotEmpty);
        expect(picked.toSet(), {_Choice.c});
        semantics.dispose();
      });
    }

    testWidgets('iOS: native control with labels and selection', (
      tester,
    ) async {
      _Choice? picked;
      await pumpOn(tester, TargetPlatform.iOS, control((c) => picked = c));
      final native = tester.widget<CNSegmentedControl>(
        find.byType(CNSegmentedControl),
      );
      expect(native.labels, ['A', 'B', 'C']);
      expect(native.selectedIndex, 1);
      expect(native.semanticLabel, 'Choice');
      native.onValueChanged(2);
      expect(picked, _Choice.c);
    });

    testWidgets('iOS: is higher where the package draws it', (tester) async {
      await pumpOn(tester, TargetPlatform.iOS, control((_) {}));
      final drawn = tester.widget<CNSegmentedControl>(
        find.byType(CNSegmentedControl),
      );
      expect(drawn.height, 48);
    });
  });

  group('AdaptivePopUpButton', () {
    AdaptivePopUpButton<_Choice> control(ValueChanged<_Choice> onChanged) =>
        AdaptivePopUpButton<_Choice>(
          options: [
            for (final value in _Choice.values)
              (value: value, label: value.name.toUpperCase(), locale: null),
          ],
          selected: _Choice.b,
          semanticLabel: 'Choice',
          onChanged: onChanged,
        );

    for (final style in UiStyle.values) {
      testWidgets('${style.name}: shows the choice and opens a menu', (
        tester,
      ) async {
        _Choice? picked;
        final semantics = tester.ensureSemantics();
        await tester.pumpApp(
          Center(
            child: UiStyleOverride(
              style: style,
              child: control((c) => picked = c),
            ),
          ),
        );
        expect(find.bySemanticsLabel('Choice, B'), findsOneWidget);
        expect(find.text('C'), findsNothing);

        // The button also closes the menu.
        await tester.tap(find.text('B'));
        await tester.pumpAndSettle();
        expect(find.text('C'), findsOneWidget);
        await tester.tap(find.text('B').first);
        await tester.pumpAndSettle();
        expect(find.text('C'), findsNothing);
        expect(picked, isNull);

        await tester.tap(find.text('B'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('C'));
        await tester.pumpAndSettle();
        expect(picked, _Choice.c);
        expect(find.text('C'), findsNothing);
        semantics.dispose();
      });
    }
  });
}
