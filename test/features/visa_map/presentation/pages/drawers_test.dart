import 'dart:math' as math;

import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoIcons, CupertinoSearchTextField;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/friends/presentation/pages/friends_page.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/country_panel.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/home_panel.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/idea_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/plan_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/search_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/timeline_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/trip_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/world_map.dart';

import '../../../../helpers/fake_globe.dart';
import '../../../../helpers/fixtures.dart';
import '../../../../helpers/map_app.dart';
import '../../../../helpers/visa_data.dart';

void main() {
  late VisaMapData data;
  setUpAll(() async => data = await shippedData());

  const screen = 844.0;
  const wide = Size(1280, 800);

  Future<MapApp> open(
    WidgetTester tester, {
    String location = '/',
    Size size = const Size(390, screen),
    bool reduceMotion = false,
  }) async {
    final app = MapApp(right(data), documents: [passportOf('IND')]);
    await app.pump(
      tester,
      location: location,
      size: size,
      reduceMotion: reduceMotion,
    );
    return app;
  }

  /// Opens a page as the app does.
  Future<void> push(WidgetTester tester, MapApp app, String location) async {
    app.router.push<void>(location).ignore();
    await tester.pumpAndSettle();
  }

  double topOf(WidgetTester tester, Type page) =>
      tester.getTopLeft(find.byType(page)).dy;

  Future<void> drag(WidgetTester tester, Type page, double dy) async {
    await tester.dragFrom(Offset(195, topOf(tester, page) + 8), Offset(0, dy));
    await tester.pumpAndSettle();
  }

  testWidgets("an iPhone searches in a field like Apple's", (tester) async {
    final app = await open(tester);
    await push(tester, app, '/search');
    await tester.enterText(find.byType(CupertinoSearchTextField), 'mexi');
    await tester.pumpAndSettle();
    Finder found(String place) => find.descendant(
      of: find.byType(SearchPage),
      matching: find.text(place),
    );
    expect(found('Mexico'), findsOneWidget);
    expect(found('Albania'), findsNothing);
    await tester.tap(find.byIcon(CupertinoIcons.xmark_circle_fill));
    await tester.pumpAndSettle();
    expect(found('Albania'), findsOneWidget);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

  testWidgets('the keyboard comes back with the search', (tester) async {
    final app = await open(tester);
    await push(tester, app, '/search');
    expect(tester.testTextInput.isVisible, isTrue);
    await tester.enterText(find.byType(TextField), 'mexi');
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(SearchPage),
        matching: find.text('Mexico'),
      ),
    );
    await tester.pumpAndSettle();
    expect(app.router.state.uri.path, '/country/MEX');
    expect(tester.testTextInput.isVisible, isFalse);

    app.router.pop();
    await tester.pumpAndSettle();
    expect(tester.testTextInput.isVisible, isTrue);
    expect(find.text('mexi'), findsOneWidget);
  });

  testWidgets('a drawer dims what it covers by itself', (tester) async {
    final app = await open(tester);
    await push(tester, app, '/search');
    final route = ModalRoute.of(tester.element(find.byType(SearchPage)));
    expect(route?.barrierColor, isNull);
    expect(route?.barrierLabel, isNull);
  });

  testWidgets('a country comes up over the lists, which stay as they were', (
    tester,
  ) async {
    final app = await open(tester);
    await tester.openSection('Plan');
    await push(tester, app, '/country/MEX');
    expect(find.byType(CountryPanel), findsOneWidget);
    expect(find.byType(HomePanel), findsOneWidget);
    expect(topOf(tester, HomePanel), greaterThanOrEqualTo(screen));
    expect(topOf(tester, PlanPage), greaterThanOrEqualTo(screen));

    await tester.tap(find.byTooltip('Close').last);
    await tester.pumpAndSettle();
    expect(find.byType(CountryPanel), findsNothing);
    expect(topOf(tester, PlanPage), closeTo(screen / 2, 1));
  });

  testWidgets('a drawer that is covered whole is not painted', (tester) async {
    final app = await open(tester);
    double lists() =>
        tester.getTopLeft(find.byType(HomePanel, skipOffstage: false)).dy;
    final before = lists();
    app.router.push<void>('/search').ignore();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    // In sight while the page comes up.
    expect(lists(), lessThan(screen));
    await tester.pumpAndSettle();
    expect(lists(), greaterThanOrEqualTo(screen));

    app.router.pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 20));
    // Back before the page has let go of it.
    expect(lists(), lessThan(screen));
    await tester.pumpAndSettle();
    expect(lists(), before);
  });

  testWidgets('a page pulled down shows the drawer behind it', (tester) async {
    final app = await open(tester);
    await drag(tester, HomePanel, -300);
    final full = topOf(tester, HomePanel);
    expect(full, lessThan(200));
    await push(tester, app, '/search');
    double lists() =>
        tester.getTopLeft(find.byType(HomePanel, skipOffstage: false)).dy;
    expect(lists(), greaterThanOrEqualTo(screen));
    final gesture = await tester.startGesture(
      Offset(195, topOf(tester, SearchPage) + 8),
    );
    for (var step = 0; step < 10; step++) {
      await gesture.moveBy(const Offset(0, 30));
      await tester.pump();
    }
    // Still held: it gives way a little, and the lists are there behind it.
    expect(topOf(tester, SearchPage), greaterThan(full + 10));
    expect(lists(), closeTo(full, 20));
    await gesture.up();
    await tester.pumpAndSettle();
    expect(lists(), greaterThanOrEqualTo(screen));
    app.router.pop();
    await tester.pumpAndSettle();
    expect(lists(), closeTo(full, 1));
  });

  testWidgets('a drawer opens as high as the one below, but not low', (
    tester,
  ) async {
    final app = await open(tester);
    await drag(tester, HomePanel, 300);
    expect(topOf(tester, HomePanel), greaterThan(screen * 0.7));
    await push(tester, app, '/country/MEX');
    expect(topOf(tester, CountryPanel), closeTo(screen / 2, 1));
    await tester.tap(find.byTooltip('Close').last);
    await tester.pumpAndSettle();
    expect(topOf(tester, HomePanel), greaterThan(screen * 0.7));

    await drag(tester, HomePanel, -700);
    await push(tester, app, '/country/MEX');
    expect(topOf(tester, CountryPanel), lessThan(screen * 0.2));
  });

  testWidgets('a short page looks the same whatever it opens from', (
    tester,
  ) async {
    final app = await open(tester);
    Rect idea() => tester.getRect(find.byType(IdeaPage));
    // A visa for where you are at home changes nothing.
    await push(tester, app, '/plan/IND');
    final fromHalf = idea();
    expect(fromHalf.left, greaterThan(0));
    await tester.tap(find.byTooltip('Close').last);
    await tester.pumpAndSettle();

    await drag(tester, HomePanel, -700);
    final raised = topOf(tester, HomePanel);
    await push(tester, app, '/plan/IND');
    expect(idea(), fromHalf);
    await tester.tap(find.byTooltip('Close').last);
    await tester.pumpAndSettle();
    expect(topOf(tester, HomePanel), closeTo(raised, 1));
  });

  testWidgets('a short page leaves the rest to the globe', (tester) async {
    double covered() => tester
        .widget<WorldMap>(find.byType(WorldMap))
        .covered
        .resolve(TextDirection.ltr)
        .bottom;
    final app = await open(tester);
    expect(covered(), closeTo(screen / 2, 1));
    await drag(tester, HomePanel, -700);
    final home = topOf(tester, HomePanel);

    // A visa for where you are at home changes nothing.
    await push(tester, app, '/plan/IND');
    final top = topOf(tester, IdeaPage);
    expect(top, greaterThan(screen * 0.6));
    expect(covered(), closeTo(screen - top, 1));

    await tester.tap(find.byTooltip('Close').last);
    await tester.pumpAndSettle();
    expect(topOf(tester, HomePanel), closeTo(home, 1));
    expect(covered(), closeTo(screen / 2, 1));
  });

  testWidgets('a high drawer comes down to the lower one over it', (
    tester,
  ) async {
    final app = await open(tester);
    await drag(tester, HomePanel, -700);
    double lists() =>
        tester.getTopLeft(find.byType(HomePanel, skipOffstage: false)).dy;
    final high = lists();

    /// Where the lists are at each frame, until all is still.
    Future<List<double>> frames() async {
      final tops = <double>[];
      await tester.pump();
      for (var frame = 0; frame < 60; frame++) {
        tops.add(lists());
        await tester.pump(const Duration(milliseconds: 16));
      }
      return tops;
    }

    double biggestStep(Iterable<double> tops) => [
      for (final (index, top) in tops.indexed.skip(1))
        (top - tops.elementAt(index - 1)).abs(),
    ].reduce(math.max);

    // A visa for where you are at home changes nothing: a short page.
    app.router.push<void>('/plan/IND').ignore();
    final away = await frames();
    final low = topOf(tester, IdeaPage);
    expect(low, greaterThan(high + 100));
    expect(away.first, closeTo(high, 1));
    // Out of sight once the other one hides all of it.
    expect(away.last, greaterThanOrEqualTo(screen));
    final inSight = away.takeWhile((top) => top < screen);
    expect(inSight.last, closeTo(low, 8));
    expect(inSight.reduce(math.max), lessThanOrEqualTo(low + 1));
    expect(biggestStep(inSight), lessThan(screen * 0.1));

    app.router.pop();
    final back = await frames();
    expect(back.reduce(math.max), lessThanOrEqualTo(low + 1));
    expect(back.last, closeTo(high, 1));
    expect(biggestStep(back), lessThan(screen * 0.1));
  });

  testWidgets('the lists come down alike to each page of More', (tester) async {
    // Tall enough for a trip and the friends to need less than half of it.
    const height = 932.0;
    final app = await open(tester, size: const Size(430, height));
    await tester.openSection('More');
    for (final (row, page) in const [
      ('Timeline', TimelinePage),
      ('Plan', PlanPage),
      ('Check a trip', TripPage),
      ('Compare with friends', FriendsPage),
    ]) {
      await drag(tester, HomePanel, -700);
      double lists() =>
          tester.getTopLeft(find.byType(HomePanel, skipOffstage: false)).dy;
      final high = lists();
      await tester.tap(find.text(row));
      await tester.pump();
      final tops = <double>[];
      for (var frame = 0; frame < 60; frame++) {
        if (lists() < height) tops.add(lists());
        await tester.pump(const Duration(milliseconds: 16));
      }
      final rests = topOf(tester, page);
      final isShort = page == TripPage || page == FriendsPage;
      expect(rests > height / 2 + 20, isShort, reason: row);
      expect(tops.first, closeTo(high, 1), reason: row);
      expect(tops.last, closeTo(rests, 8), reason: row);
      // The package lets a drawer swing a little.
      expect(tops.reduce(math.max), lessThan(rests + 24), reason: row);
      app.router.pop();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('a low drawer can be seen to slide away', (tester) async {
    final app = await open(tester);
    await push(tester, app, '/country/MEX');
    final rests = topOf(tester, CountryPanel);
    app.router.pop();
    await tester.pump();
    var inSight = 0;
    var last = rests;
    for (; find.byType(CountryPanel).evaluate().isNotEmpty; inSight++) {
      final top = topOf(tester, CountryPanel);
      expect(top, inInclusiveRange(last - 1, last + screen * 0.1));
      if (top >= screen - 1) break;
      last = top;
      await tester.pump(const Duration(milliseconds: 16));
    }
    // Of the 26 frames that it takes.
    expect(inSight, greaterThan(18));
  });

  testWidgets('the globe follows once the drawer has come', (tester) async {
    final app = await open(tester);
    Option<PlaceCode> outlined() =>
        tester.widget<WorldMap>(find.byType(WorldMap)).selected;
    app.router.push<void>('/country/MEX').ignore();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(topOf(tester, CountryPanel), lessThan(screen));
    expect(outlined(), const None());
    await tester.pumpAndSettle();
    expect(outlined(), Some(placeOf('MEX')));

    app.router.pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(outlined(), Some(placeOf('MEX')));
    await tester.pumpAndSettle();
    expect(outlined(), const None());
  });

  testWidgets('a drawer waits behind one that is as high', (tester) async {
    final app = await open(tester);
    final before = topOf(tester, HomePanel);
    app.router.push<void>('/country/MEX').ignore();
    await tester.pump();
    for (var frame = 0; frame < 12; frame++) {
      await tester.pump(const Duration(milliseconds: 16));
    }
    expect(topOf(tester, HomePanel), before);
    await tester.pumpAndSettle();
    expect(topOf(tester, HomePanel), greaterThanOrEqualTo(screen));
  });

  testWidgets('the lists come back from what took the place of a page', (
    tester,
  ) async {
    final app = await open(tester);
    final before = topOf(tester, HomePanel);
    await push(tester, app, '/search');
    app.router.pushReplacement<void>('/country/MEX').ignore();
    await tester.pumpAndSettle();
    app.router.pop();
    await tester.pumpAndSettle();
    expect(topOf(tester, HomePanel), before);
  });

  testWidgets('a drawer that comes back is no higher than what covered it', (
    tester,
  ) async {
    final app = await open(tester);
    await push(tester, app, '/country/MEX');
    await drag(tester, CountryPanel, 300);
    await tester.tap(find.byTooltip('Close').last);
    await tester.pumpAndSettle();
    expect(topOf(tester, HomePanel), greaterThan(screen * 0.7));
  });

  testWidgets('only the cross closes a page', (tester) async {
    final app = await open(tester);
    await push(tester, app, '/search');
    final top = topOf(tester, SearchPage);
    expect(top, lessThan(screen * 0.2));
    await drag(tester, SearchPage, 600);
    await tester.tapAt(const Offset(195, 60));
    await tester.pumpAndSettle();
    expect(topOf(tester, SearchPage), closeTo(top, 1));
    expect(app.router.state.uri.path, '/search');
    await tester.tap(find.byTooltip('Close').last);
    await tester.pumpAndSettle();
    expect(app.router.state.uri.path, '/');
  });

  testWidgets('a country found by name can be lowered to see the globe', (
    tester,
  ) async {
    final app = await open(tester);
    await push(tester, app, '/search');
    await push(tester, app, '/country/MEX');
    // No drawer below it stays in sight.
    expect(topOf(tester, HomePanel), greaterThanOrEqualTo(screen));
    await drag(tester, CountryPanel, 300);
    expect(topOf(tester, CountryPanel), greaterThan(screen * 0.7));
    expect(topOf(tester, HomePanel), greaterThanOrEqualTo(screen));

    await tester.tap(find.byTooltip('Close').last);
    await tester.pumpAndSettle();
    expect(app.router.state.uri.path, '/search');
    await tester.tap(find.byTooltip('Close').last);
    await tester.pumpAndSettle();
    // As low as the country was.
    expect(topOf(tester, HomePanel), greaterThan(screen * 0.7));
    expect(topOf(tester, HomePanel), lessThan(screen));
  });

  testWidgets('a country found by name lies over the search', (tester) async {
    final app = await open(tester);
    await push(tester, app, '/search');
    await tester.enterText(find.byType(TextField), 'mexi');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mexico'));
    await tester.pumpAndSettle();
    expect(app.router.state.uri.path, '/country/MEX');
    expect(topOf(tester, CountryPanel), closeTo(screen / 2, 1));
    expect(topOf(tester, SearchPage), greaterThanOrEqualTo(screen));
    // Nothing keeps touches from the globe any more.
    FakeGlobe.current.tap(22, 78);
    await tester.pumpAndSettle();
    expect(app.router.state.uri.path, '/country/IND');

    await tester.tap(find.byTooltip('Close').last);
    await tester.pumpAndSettle();
    expect(topOf(tester, SearchPage), lessThan(screen * 0.2));
    expect(find.text('mexi'), findsOneWidget);
  });

  testWidgets('the globe can be touched above a drawer', (tester) async {
    final app = await open(tester);
    await push(tester, app, '/country/MEX');
    final hit = tester.hitTestOnBinding(const Offset(195, 200));
    expect(
      hit.path.map((entry) => '${entry.target.runtimeType}').join(' '),
      isNot(contains('ModalBarrier')),
    );
    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();
    expect(app.router.state.uri.path, '/settings');
  });

  testWidgets('an address has the lists under it', (tester) async {
    for (final location in ['/country/MEX', '/search', '/settings']) {
      final app = await open(tester, location: location);
      expect(app.router.state.uri.path, location);
      await tester.tap(find.byTooltip('Close').last);
      await tester.pumpAndSettle();
      expect(app.router.state.uri.path, '/', reason: location);
      await tester.pumpWidget(const SizedBox());
    }
  });

  testWidgets('the address of the data page has the settings under it', (
    tester,
  ) async {
    final app = await open(tester, location: '/settings/about');
    for (final below in ['/settings', '/']) {
      await tester.tap(find.byTooltip('Close').last);
      await tester.pumpAndSettle();
      expect(app.router.state.uri.path, below);
    }
  });

  testWidgets('the keyboard and screen readers only reach the top drawer', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    final app = await open(tester);
    await push(tester, app, '/country/MEX');
    expect(find.semantics.byLabel('Size of the panel'), findsOne);
    expect(find.semantics.byLabel(RegExp('Afghanistan')), findsNothing);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byType(CountryPanel), findsNothing);
    semantics.dispose();
  });

  testWidgets('beside the globe, drawers lie on each other', (tester) async {
    final app = await open(tester, size: wide);
    await push(tester, app, '/country/MEX');
    expect(find.byType(GlassSheet), findsNothing);
    await push(tester, app, '/settings');
    await tester.tap(find.byTooltip('Close').last);
    await tester.pumpAndSettle();
    expect(app.router.state.uri.path, '/country/MEX');
  });

  testWidgets('nothing slides when motion is reduced', (tester) async {
    final app = await open(tester, reduceMotion: true);
    app.router.push<void>('/country/MEX').ignore();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(topOf(tester, CountryPanel), closeTo(screen / 2, 1));
    await tester.pumpAndSettle();
  });

  test('routes have the addresses that people may have saved', () {
    expect(const CountryRoute(code: 'MEX').location, '/country/MEX');
    expect(const SettingsRoute().location, '/settings');
    expect(const AboutDataRoute().location, '/settings/about');
  });
}
