import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNButton, CNTabBar;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/glass.dart';

import '../helpers/pump_app.dart';

enum _Tab { first, second }

void main() {
  Future<void> pumpSheet(
    WidgetTester tester, {
    Object? showing,
    bool reduceMotion = false,
  }) async {
    await tester.pumpWidget(
      MediaQuery(
        data: MediaQueryData(
          size: const Size(800, 600),
          disableAnimations: reduceMotion,
        ),
        child: GlassScope(
          child: MaterialApp(
            home: GlassSheet(
              behind: (height) => Text('map ${height.name}'),
              handleLabel: 'Panel height',
              heightLabelOf: (height) => height.name,
              showing: showing,
              child: Builder(
                builder: (context) => ListView(
                  children: [
                    const Text('panel'),
                    const TextField(),
                    for (final height in SheetHeight.values)
                      TextButton(
                        onPressed: () =>
                            SheetHeightRequest(height).dispatch(context),
                        child: Text(height.name),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  double top(WidgetTester tester) => tester.getTopLeft(find.text('panel')).dy;

  testWidgets('the sheet moves to the height that its content asks for', (
    tester,
  ) async {
    await pumpSheet(tester);
    final half = top(tester);

    await tester.tap(find.text('full'));
    await tester.pumpAndSettle();
    final full = top(tester);
    expect(full, lessThan(half));

    await tester.tap(find.text('peek'));
    await tester.pumpAndSettle();
    expect(top(tester), greaterThan(half));
  });

  testWidgets('focus inside does not move the sheet by itself', (tester) async {
    await pumpSheet(tester);
    final half = top(tester);
    await tester.showKeyboard(find.byType(TextField));
    await tester.pumpAndSettle();
    expect(top(tester), half);
  });

  testWidgets('new content brings a peeking sheet up', (tester) async {
    await pumpSheet(tester);
    final half = top(tester);
    await tester.tap(find.text('peek'));
    await tester.pumpAndSettle();

    await pumpSheet(tester, showing: 'MEX');
    expect(top(tester), half);
  });

  testWidgets('screen readers can change the height', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpSheet(tester);
    final half = top(tester);
    final handle = find.semantics.byLabel('Panel height');

    tester.semantics.increase(handle);
    await tester.pumpAndSettle();
    expect(handle.evaluate().single.value, 'full');
    expect(top(tester), lessThan(half));
    for (final expected in ['half', 'peek']) {
      tester.semantics.decrease(handle);
      await tester.pumpAndSettle();
      expect(handle.evaluate().single.value, expected);
    }
    expect(top(tester), greaterThan(half));
    semantics.dispose();
  });

  testWidgets('the keyboard can change the height', (tester) async {
    await pumpSheet(tester);
    final half = top(tester);
    Focus.of(tester.element(find.byType(DecoratedBox).last)).requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(top(tester), lessThan(half));
    for (var i = 0; i < 2; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
    }
    expect(top(tester), greaterThan(half));
  });

  testWidgets('screen readers know the height after a drag', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpSheet(tester);
    await tester.dragFrom(Offset(400, top(tester) + 5), const Offset(0, -400));
    await tester.pumpAndSettle();
    expect(
      find.semantics.byLabel('Panel height').evaluate().single.value,
      'full',
    );
    semantics.dispose();
  });

  testWidgets('with reduced motion the sheet jumps', (tester) async {
    await pumpSheet(tester, reduceMotion: true);
    final half = top(tester);
    await tester.tap(find.text('full'));
    await tester.pump();
    await tester.pump();
    expect(top(tester), lessThan(half));
    await tester.pumpAndSettle();
  });

  for (final platform in TargetPlatform.values) {
    testWidgets('a glass button works on ${platform.name}', (tester) async {
      final semantics = tester.ensureSemantics();
      var taps = 0;
      await tester.pumpApp(
        GlassScope(
          child: Scaffold(
            body: Column(
              children: [
                const SolidPanel(child: Text('panel')),
                GlassIconButton(
                  icon: AppIcons.settings,
                  label: 'Open settings',
                  onPressed: () => taps++,
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pump(const Duration(seconds: 1));
      // Apple's own button, which follows the system's transparency.
      final native = tester.widgetList<CNButton>(find.byType(CNButton));
      if (platform case TargetPlatform.iOS || TargetPlatform.macOS) {
        expect(native.single.semanticLabel, 'Open settings');
        native.single.onPressed?.call();
      } else {
        expect(native, isEmpty);
        expect(find.semantics.byLabel('Open settings'), findsOneWidget);
        await tester.tap(find.byIcon(Icons.settings_outlined));
      }
      await tester.pumpAndSettle();
      expect(taps, 1);
      semantics.dispose();
    }, variant: TargetPlatformVariant.only(platform));
  }

  group('tabs', () {
    _Tab? chosen;
    var searches = 0;

    Future<void> pumpTabs(WidgetTester tester) async {
      chosen = null;
      searches = 0;
      await tester.pumpApp(
        GlassScope(
          child: Scaffold(
            body: Align(
              alignment: Alignment.bottomCenter,
              child: GlassTabs<_Tab>(
                values: _Tab.values,
                selected: _Tab.first,
                labelOf: (tab) => tab.name,
                iconOf: (tab) => AppIcons.globe,
                onChanged: (tab) => chosen = tab,
                action: AppIcons.search,
                actionLabel: 'Search',
                onAction: () => searches++,
              ),
            ),
          ),
        ),
      );
      await tester.pump(const Duration(seconds: 1));
    }

    testWidgets('report the choice and the action', (tester) async {
      await pumpTabs(tester);
      expect(find.byType(CNTabBar), findsNothing);
      await tester.tap(find.text('second').first);
      await tester.pumpAndSettle();
      expect(chosen, _Tab.second);
      await tester.tap(find.byIcon(Icons.search));
      await tester.pumpAndSettle();
      expect(searches, 1);
    });

    testWidgets(
      "are Apple's own bar on its platforms",
      (tester) async {
        await pumpTabs(tester);
        final bar = tester.widget<CNTabBar>(find.byType(CNTabBar));
        expect(bar.items.map((item) => item.label), ['first', 'second', null]);
        expect(bar.currentIndex, 0);
        bar.onTap(1);
        expect(chosen, _Tab.second);
        bar.items.last.onPressed?.call();
        expect(searches, 1);
      },
      variant: const TargetPlatformVariant({
        TargetPlatform.iOS,
        TargetPlatform.macOS,
      }),
    );
  });
}
