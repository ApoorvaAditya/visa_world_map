import 'package:app_theme/app_theme.dart';
import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNButton, CNTabBar, CNTabBarItem, PlatformVersion;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/drawer_route.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/design_system/ui_style.dart';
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

  group('a page that fits', () {
    const screen = Size(390, 800);
    final rows = ValueNotifier(0);

    /// Shows a sheet with a bar of 90 and rows of 50 below it.
    Future<ValueNotifier<SheetHeight>> pumpPage(
      WidgetTester tester,
      DrawerKind kind,
      int count, {
      SheetHeight start = SheetHeight.half,
    }) async {
      tester.view
        ..physicalSize = screen
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      rows.value = count;
      final shared = ValueNotifier(start);
      addTearDown(shared.dispose);
      await tester.pumpWidget(
        GlassScope(
          child: MaterialApp(
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: DrawerHeights(
              notifier: shared,
              child: GlassSheet(
                kind: kind,
                child: FitsDrawer(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(
                        height: 90,
                        child: Center(child: Text('bar')),
                      ),
                      Flexible(
                        child: ValueListenableBuilder(
                          valueListenable: rows,
                          builder: (context, count, _) => ListView.builder(
                            shrinkWrap: true,
                            itemExtent: 50,
                            itemCount: count,
                            itemBuilder: (context, index) => Text('row $index'),
                          ),
                        ),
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
      return shared;
    }

    /// How much of the screen the sheet covers.
    double height(WidgetTester tester) =>
        screen.height - tester.getCenter(find.text('bar')).dy + 45;

    Future<void> pull(WidgetTester tester, double dy) async {
      await tester.timedDrag(
        find.text('bar'),
        Offset(0, dy),
        const Duration(milliseconds: 200),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('has the height of what it holds', (tester) async {
      await pumpPage(tester, DrawerKind.page, 4);
      expect(height(tester), closeTo(290, 1));
      // It follows, also while it is open.
      rows.value = 8;
      await tester.pumpAndSettle();
      expect(height(tester), closeTo(490, 1));
      rows.value = 100;
      await tester.pumpAndSettle();
      expect(height(tester), closeTo(688, 1));
      rows.value = 1;
      await tester.pumpAndSettle();
      expect(height(tester), closeTo(140, 1));
    });

    testWidgets('comes up at its height at once', (tester) async {
      await pumpPage(tester, DrawerKind.page, 4);
      await tester.pumpWidget(const SizedBox.shrink());
      tester.view.physicalSize = screen;
      await tester.pumpWidget(
        const MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: GlassSheet(
            kind: DrawerKind.page,
            child: FitsDrawer(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: 90, child: Center(child: Text('bar'))),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump();
      expect(height(tester), closeTo(90, 1));
    });

    testWidgets('over the globe is no higher than what it holds', (
      tester,
    ) async {
      await pumpPage(tester, DrawerKind.map, 4);
      // It floats 8 above the edge.
      expect(height(tester), closeTo(298, 1));
      expect(find.text('row 3').hitTestable(), findsOneWidget);
      await pull(tester, -300);
      expect(height(tester), closeTo(298, 1));
      await pull(tester, 200);
      expect(height(tester), closeTo(AppSizes.regular.sheetPeek, 1));
      await pull(tester, -200);
      expect(height(tester), closeTo(298, 1));
    });

    testWidgets('over the globe starts at half when it holds more', (
      tester,
    ) async {
      await pumpPage(tester, DrawerKind.map, 9);
      expect(height(tester), closeTo(400, 1));
      await pull(tester, -300);
      expect(height(tester), closeTo(540, 1));
      expect(find.text('row 8').hitTestable(), findsOneWidget);
    });

    testWidgets('over the globe leaves the others as high as they were', (
      tester,
    ) async {
      final shared = await pumpPage(
        tester,
        DrawerKind.map,
        4,
        start: SheetHeight.full,
      );
      // It floats, as it does from a drawer that is not pulled up.
      expect(height(tester), closeTo(298, 1));
      expect(shared.value, SheetHeight.full);
      // It can be asked for a height that it does not have.
      const SheetHeightRequest(SheetHeight.half)
          .dispatch(tester.element(find.text('bar')));
      await tester.pumpAndSettle();
      expect(height(tester), closeTo(298, 1));
    });

    testWidgets('over the globe is pulled up again when its page grows', (
      tester,
    ) async {
      final shared = await pumpPage(
        tester,
        DrawerKind.map,
        4,
        start: SheetHeight.full,
      );
      rows.value = 9;
      await tester.pumpAndSettle();
      expect(height(tester), closeTo(540, 1));
      rows.value = 4;
      await tester.pumpAndSettle();
      expect(height(tester), closeTo(298, 1));
      expect(shared.value, SheetHeight.full);

      // Lowered, it stays so.
      await pull(tester, 200);
      rows.value = 9;
      await tester.pumpAndSettle();
      expect(height(tester), closeTo(AppSizes.regular.sheetPeek, 1));
      expect(shared.value, SheetHeight.peek);
    });

    testWidgets('over the globe has one height when it is very low', (
      tester,
    ) async {
      await pumpPage(tester, DrawerKind.map, 1);
      expect(height(tester), closeTo(148, 1));
      await pull(tester, 100);
      expect(height(tester), closeTo(148, 1));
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
        debugHasNativeControls = true;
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

    for (final (device, screen, inset) in [
      ('an iPhone', const Size(402, 874), 21),
      ('an iPad', const Size(834, 1210), 10),
    ]) {
      testWidgets('keep clear of the button on $device', (tester) async {
        debugHasNativeControls = true;
        tester.view.display
          ..devicePixelRatio = 1
          ..size = screen;
        addTearDown(tester.view.display.reset);
        await pumpTabs(tester);
        final bar = tester.getRect(find.byType(CNTabBar));
        final search = tester.getRect(find.byType(CNButton));

        // The glass is smaller than the bar by what Apple leaves free.
        expect(search.left - (bar.right - inset), 8);
        expect(search.bottom, bar.bottom - inset);
      }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));
    }

    const platform = TargetPlatformVariant({
      TargetPlatform.iOS,
      TargetPlatform.macOS,
    });
    testWidgets("are Apple's own bar on its platforms", (tester) async {
      debugHasNativeControls = true;
      await pumpTabs(tester);
      final bar = tester.widget<CNTabBar>(find.byType(CNTabBar));
      final isPhone = defaultTargetPlatform == TargetPlatform.iOS;
      expect(bar.items.map((item) => item.label?.trim()), [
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

    testWidgets('fill the width that iOS would leave free', (tester) async {
      debugHasNativeControls = true;
      Future<CNTabBarItem> firstAt(double width) async {
        tester.view
          ..devicePixelRatio = 1
          ..physicalSize = Size(width, 800);
        addTearDown(tester.view.reset);
        await pumpTabs(tester);
        return tester.widget<CNTabBar>(find.byType(CNTabBar)).items.first;
      }

      int spaceOf(CNTabBarItem item) =>
          '\u00a0'.allMatches(item.label ?? '').length;

      final narrow = await firstAt(390);
      final wide = await firstAt(440);
      expect(spaceOf(wide), greaterThan(spaceOf(narrow)));
      // Screen readers get the name alone.
      expect(wide.semanticLabel, 'first');
      // Where there is no room to spare, nothing is cut off.
      expect((await firstAt(200)).label, 'first');
    }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

    testWidgets('are drawn on an iPhone from before iOS 26', (tester) async {
      debugHasNativeControls = null;
      // Nothing native: the search is a button drawn by Flutter, too.
      PlatformVersion.debugForceFallbacks = true;
      addTearDown(PlatformVersion.reset);
      await pumpTabs(tester);
      expect(find.byType(CNTabBar), findsNothing);
      await tester.tap(find.text('second').first);
      await tester.pumpAndSettle();
      expect(chosen, _Tab.second);
    }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));
  });
}
