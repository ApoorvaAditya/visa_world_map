import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNButton, CNTabBar;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/drawer_route.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/l10n/l10n.dart';

import '../helpers/pump_app.dart';

enum _Tab { first, second }

void main() {
  Future<void> pumpSheet(
    WidgetTester tester, {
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
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: GlassSheet(
              kind: DrawerKind.map,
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

  group('a drag', () {
    late ScrollController scroll;

    Future<double> pumpList(WidgetTester tester, SheetHeight height) async {
      scroll = ScrollController();
      addTearDown(scroll.dispose);
      await tester.pumpWidget(
        GlassScope(
          child: MaterialApp(
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: GlassSheet(
              kind: DrawerKind.map,
              child: Column(
                children: [
                  const SizedBox(height: 90, child: Center(child: Text('bar'))),
                  Expanded(
                    child: ListView.builder(
                      controller: scroll,
                      itemExtent: 50,
                      itemCount: 100,
                      itemBuilder: (context, index) => Text('row $index'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final context = tester.element(find.byType(ListView));
      SheetHeightRequest(height).dispatch(context);
      await tester.pumpAndSettle();
      return tester.getTopLeft(find.text('bar')).dy;
    }

    double top(WidgetTester tester) => tester.getTopLeft(find.text('bar')).dy;

    /// Moves a finger in small steps, as a hand does.
    Future<void> pull(WidgetTester tester, Finder from, double dy) async {
      await tester.timedDrag(
        from,
        Offset(0, dy),
        const Duration(milliseconds: 200),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('on a scrolled list never moves the sheet, however long', (
      tester,
    ) async {
      final full = await pumpList(tester, SheetHeight.full);
      scroll.jumpTo(120);
      await tester.pump();
      await pull(tester, find.byType(ListView), 400);
      expect(scroll.offset, 0);
      expect(top(tester), full);
      // The next one starts at the top of the list.
      await pull(tester, find.byType(ListView), 300);
      expect(top(tester), greaterThan(full));
    });

    testWidgets('up and down again only scrolls', (tester) async {
      final full = await pumpList(tester, SheetHeight.full);
      final finger = await tester.startGesture(
        tester.getCenter(find.byType(ListView)),
      );
      for (final step in [-20, -20, -20, -20, 40, 40, 40, 40, 40, 40]) {
        await finger.moveBy(Offset(0, step.toDouble()));
        await tester.pump(const Duration(milliseconds: 16));
      }
      await finger.up();
      await tester.pumpAndSettle();
      expect(top(tester), full);
    });

    testWidgets('down scrolls back a list on a half sheet', (tester) async {
      final half = await pumpList(tester, SheetHeight.half);
      scroll.jumpTo(300);
      await tester.pump();
      await pull(tester, find.byType(ListView), 150);
      expect(scroll.offset, lessThan(300));
      expect(top(tester), half);
    });

    testWidgets('up on a half sheet raises it', (tester) async {
      final half = await pumpList(tester, SheetHeight.half);
      await pull(tester, find.byType(ListView), -250);
      expect(top(tester), lessThan(half));
    });

    testWidgets('on the bar always moves the sheet', (tester) async {
      final full = await pumpList(tester, SheetHeight.full);
      scroll.jumpTo(300);
      await tester.pump();
      // Below the part that the package takes for the handle.
      expect(tester.getCenter(find.text('bar')).dy - full, lessThan(90));
      await pull(tester, find.text('bar'), 250);
      expect(top(tester), greaterThan(full));
      expect(scroll.offset, 300);
    });
  });

  testWidgets('focus inside does not move the sheet by itself', (tester) async {
    await pumpSheet(tester);
    final half = top(tester);
    await tester.showKeyboard(find.byType(TextField));
    await tester.pumpAndSettle();
    expect(top(tester), half);
  });

  testWidgets('text does not wrap differently when the sheet gets wider', (
    tester,
  ) async {
    await pumpSheet(tester);
    final half = tester.getSize(find.byType(ListView)).width;
    await tester.tap(find.text('full'));
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byType(ListView)).width, half);
  });

  testWidgets('screen readers can change the height', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpSheet(tester);
    final half = top(tester);
    final handle = find.semantics.byLabel('Size of the panel');

    tester.semantics.increase(handle);
    await tester.pumpAndSettle();
    expect(handle.evaluate().single.value, 'Whole screen');
    expect(top(tester), lessThan(half));
    for (final expected in ['Half of the screen', 'Small']) {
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
      find.semantics.byLabel('Size of the panel').evaluate().single.value,
      'Whole screen',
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
    var tapsBehind = 0;

    Future<void> pumpTabs(WidgetTester tester) async {
      chosen = null;
      searches = 0;
      tapsBehind = 0;
      await tester.pumpApp(
        GlassScope(
          child: Scaffold(
            body: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Positioned.fill(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => tapsBehind++,
                  ),
                ),
                GlassTabs<_Tab>(
                  values: _Tab.values,
                  selected: _Tab.first,
                  labelOf: (tab) => tab.name,
                  iconOf: (tab) => AppIcons.globe,
                  onChanged: (tab) => chosen = tab,
                  action: AppIcons.search,
                  actionLabel: 'Search',
                  onAction: () => searches++,
                ),
              ],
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
      'let the list be tapped where it fades out',
      (tester) async {
        await pumpTabs(tester);
        final area = tester.getRect(
          find.byWidgetPredicate((widget) => widget is GlassTabs),
        );
        await tester.tapAt(area.topCenter + const Offset(0, 4));
        if (defaultTargetPlatform == TargetPlatform.iOS) {
          // Just above the glass, where the native bar has nothing to show.
          await tester.tapAt(area.bottomLeft + const Offset(100, -95));
          expect(tapsBehind, 2);
        } else {
          expect(tapsBehind, 1);
        }
      },
      variant: const TargetPlatformVariant({
        TargetPlatform.iOS,
        TargetPlatform.android,
      }),
    );

    const platform = TargetPlatformVariant({
      TargetPlatform.iOS,
      TargetPlatform.macOS,
    });
    testWidgets("are Apple's own bar on its platforms", (tester) async {
      await pumpTabs(tester);
      final bar = tester.widget<CNTabBar>(find.byType(CNTabBar));
      final isPhone = defaultTargetPlatform == TargetPlatform.iOS;
      expect(bar.items.map((item) => item.label), [
        'first',
        'second',
        // On iPhones it is a button of its own, as round as the bar is high.
        if (!isPhone) null,
      ]);
      expect(bar.currentIndex, 0);
      bar.onTap(1);
      expect(chosen, _Tab.second);
      if (isPhone) {
        final search = find.byType(CNButton);
        expect(tester.getSize(search), const Size.square(62));
        tester.widget<CNButton>(search).onPressed?.call();
      } else {
        bar.items.last.onPressed?.call();
      }
      expect(searches, 1);
    }, variant: platform);
  });
}
