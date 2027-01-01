import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/drawer_route.dart';
import 'package:visa_world_map/design_system/show_drawer.dart';
import 'package:visa_world_map/di/injection.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/access_bar.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/map_banner.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/status_filter.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/timeline_scrubber.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/timeline_view.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/world_map.dart';
import 'package:visa_world_map/theme/map_colors.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/map_app.dart';
import '../../../../helpers/visa_data.dart';

void main() {
  late VisaMapData data;
  setUpAll(() async => data = await shippedData());
  setUp(() => getIt.registerSingleton<IdGenerator>(SequentialIdGenerator()));
  tearDown(getIt.reset);

  final india = passportOf('IND');
  final visa = visaOf('USA', expiry: '2027-02-14');

  Future<MapApp> open(
    WidgetTester tester,
    List<TravelDocument> documents, {
    String tab = 'Timeline',
    Size size = const Size(390, 1600),
    double textScale = 1,
    bool reduceMotion = false,
  }) async {
    final app = MapApp(right(data), documents: documents);
    await app.pump(
      tester,
      size: size,
      textScale: textScale,
      reduceMotion: reduceMotion,
    );
    await tester.openSection(tab);
    return app;
  }

  Color? colorOf(WidgetTester tester, String code) =>
      tester.widget<WorldMap>(find.byType(WorldMap)).lit[placeOf(code)];

  Color? colorFor(WidgetTester tester, AccessStatus status) => status.colorIn(
    Theme.of(tester.element(find.byType(WorldMap))).extension<MapColors>() ??
        fail('no colors'),
  );

  /// Where a finger has to be on the slider for a day that is [days] after
  /// the one it is on.
  Offset at(WidgetTester tester, int days) {
    final slider = tester.widget<Slider>(find.byType(Slider));
    final box = tester.getRect(find.byType(Slider));
    final now = placeOnSlider(slider);
    return Offset(
      box.left + 12 + (box.width - 24) * (now + days / slider.max),
      box.center.dy,
    );
  }

  testWidgets('counts and colours the globe while it moves', (tester) async {
    await open(tester, [india, visa]);
    expect(find.text('Jan 2, 2027'), findsOneWidget);
    expect(find.byTooltip('Back to today'), findsNothing);

    final slider = find.byType(Slider);
    final gesture = await tester.startGesture(tester.getCenter(slider));
    // Long after the visa has ended.
    await gesture.moveTo(at(tester, 2000));
    await tester.pump();
    expect(colorOf(tester, 'MEX'), colorFor(tester, AccessStatus.embassy));
    expect(find.text('Jan 2, 2027'), findsNothing);
    expect(find.textContaining('In '), findsWidgets);

    await gesture.up();
    await tester.pumpAndSettle();
    expect(colorOf(tester, 'MEX'), colorFor(tester, AccessStatus.embassy));
    expect(find.byType(MapBanner), findsOneWidget);

    await tester.tap(find.byTooltip('Back to today'));
    await tester.pumpAndSettle();
    expect(find.byType(MapBanner), findsNothing);
    expect(colorOf(tester, 'MEX'), colorFor(tester, AccessStatus.noVisa));
    expect(find.text('Jan 2, 2027'), findsOneWidget);
  });

  testWidgets('a screen reader steps from one change to the next', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await open(tester, [india, visa]);
    final slider = find.semantics.byLabel('Day on the map');
    expect(
      tester.getSemantics(find.bySemanticsLabel('Day on the map')),
      matchesSemantics(
        label: 'Day on the map',
        value: 'Jan 2, 2027',
        increasedValue: 'Feb 15, 2027',
        decreasedValue: 'Jan 1, 2027',
        isSlider: true,
        hasIncreaseAction: true,
        hasDecreaseAction: true,
      ),
    );

    // The day after the visa ends, when the globe changes.
    tester.semantics.performAction(slider, SemanticsAction.increase);
    await tester.pumpAndSettle();
    expect(find.text('Feb 15, 2027'), findsWidgets);
    expect(find.byType(MapBanner), findsOneWidget);
    expect(
      tester
          .getSemantics(find.bySemanticsLabel(RegExp(r'^In .+ of \d+ places$')))
          .getSemanticsData()
          .flagsCollection
          .isLiveRegion,
      isTrue,
    );

    tester.semantics.performAction(slider, SemanticsAction.decrease);
    await tester.pumpAndSettle();
    expect(find.byType(MapBanner), findsNothing);
    tester.semantics.performAction(slider, SemanticsAction.decrease);
    await tester.pumpAndSettle();
    expect(find.text('Jan 1, 2027'), findsWidgets);
    semantics.dispose();
  });

  testWidgets('goes back to today once it closes, and to the past', (
    tester,
  ) async {
    await open(tester, [
      india,
      visaOf('GBR', issued: '2026-06-01', expiry: '2030-01-01'),
    ]);
    final slider = find.byType(Slider);
    final start = tester.getTopLeft(slider) + const Offset(14, 26);
    await tester.tapAt(start);
    await tester.pumpAndSettle();
    expect(find.textContaining('ago'), findsWidgets);
    expect(find.textContaining('more than today'), findsNothing);
    expect(find.byType(MapBanner), findsOneWidget);

    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.byType(MapBanner), findsNothing);
  });

  testWidgets('goes to a day picked by its date', (tester) async {
    final semantics = tester.ensureSemantics();
    await open(tester, [
      passportOf('IND', issued: '2014-05-01', expiry: '2034-03-31'),
    ]);
    final day = find.semantics.byLabel('Choose a day');

    tester.semantics.performAction(day, SemanticsAction.tap);
    await tester.pumpAndSettle();
    // As far as the slider goes.
    final dialog = tester.widget<DatePickerDialog>(
      find.byType(DatePickerDialog),
    );
    expect(dialog.firstDate, DateTime(2014, 5));
    expect(dialog.lastDate, DateTime(2034, 4));
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.byType(MapBanner), findsNothing);

    await tester.tap(find.text('Jan 2, 2027'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('20'));
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('Jan 20, 2027'), findsOneWidget);
    expect(find.text('Map as of Jan 20, 2027'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('asks for the day on a drawer within the map', (tester) async {
    await open(tester, [india]);
    final page = tester.element(find.byType(TimelineScrubber));
    showDrawer<void>(page, child: const Text('question')).ignore();
    await tester.pumpAndSettle();
    // The map knows how high the drawer is.
    expect(
      tester
          .element(find.text('question'))
          .findAncestorWidgetOfExactType<DrawerHeights>(),
      isNotNull,
    );
  });

  testWidgets('can show more places than today', (tester) async {
    await open(tester, [
      india,
      visaOf('GBR', issued: '2027-06-01', expiry: '2030-01-01'),
    ]);
    int places() {
      final filter = tester.widget<StatusFilter>(find.byType(StatusFilter));
      return (filter.counted ?? filter.view.access).values
          .where((access) => access.status.isReachable)
          .length;
    }

    final today = places();
    await tester.tapAt(at(tester, 500));
    await tester.pumpAndSettle();
    expect(places(), greaterThan(today));
  });

  testWidgets('reaches from the first day of a passport to its end, and jumps '
      'to a day close by', (tester) async {
    final semantics = tester.ensureSemantics();
    await open(tester, [
      passportOf('IND', issued: '2014-05-01', expiry: '2034-03-31'),
    ]);
    expect(find.text('2014'), findsOneWidget);
    expect(find.text('2034'), findsOneWidget);

    // Close to the end, which only stands for a passport.
    final slider = tester.getRect(find.byType(Slider));
    final gesture = await tester.startGesture(slider.center);
    await gesture.moveTo(slider.centerRight - const Offset(15, 0));
    await tester.pump();
    expect(find.text('Apr 1, 2034'), findsNWidgets(2));
    // Nothing is known about any place then.
    expect(find.bySemanticsLabel(RegExp('^In 7 years.*places')), findsNothing);
    // Far from any, it is where the finger is.
    await gesture.moveTo(slider.center);
    await tester.pump();
    expect(find.text('Apr 1, 2034'), findsOneWidget);
    await gesture.moveTo(slider.centerLeft + const Offset(15, 0));
    await gesture.up();
    await tester.pumpAndSettle();
    expect(find.text('May 1, 2014'), findsNWidgets(2));
    semantics.dispose();
  });

  testWidgets('stays in place, and feels a finger on all of the thumb', (
    tester,
  ) async {
    await open(tester, [
      passportOf('IND', issued: '2014-05-01', expiry: '2034-03-31'),
    ], size: const Size(320, 700));
    final slider = tester.getRect(find.byType(Slider));
    // Beyond the middle of the thumb when it is at the end.
    await tester.tapAt(slider.centerRight - const Offset(4, 0));
    await tester.pumpAndSettle();
    expect(find.text('Apr 1, 2034'), findsNWidgets(2));
    // The button for today takes room from the day, not from the slider.
    expect(find.byTooltip('Back to today'), findsOneWidget);
    expect(tester.getRect(find.byType(Slider)), slider);
    await tester.tapAt(slider.centerLeft + const Offset(4, 0));
    await tester.pumpAndSettle();
    expect(find.text('May 1, 2014'), findsNWidgets(2));
  });

  testWidgets('keeps the days of a passport whatever the filter', (
    tester,
  ) async {
    final app = await open(tester, [
      passportOf('IND', issued: '2014-05-01', expiry: '2034-03-31'),
      visa,
    ]);
    app.map.add(const VisaMapEvent.filterToggled(AccessStatus.restricted));
    await tester.pumpAndSettle();
    expect(find.text('Feb 15, 2027'), findsNothing);
    expect(find.text('Apr 1, 2034'), findsOneWidget);
  });

  testWidgets('applies the filter to the day and the timeline', (tester) async {
    final app = await open(tester, [india, visa]);
    final slider = find.byType(Slider);
    await tester.tapAt(tester.getTopRight(slider) + const Offset(-14, 26));
    await tester.pumpAndSettle();
    expect(find.text('Feb 15, 2027'), findsOneWidget);

    // A filter that the day of the visa does not touch hides it.
    app.map.add(const VisaMapEvent.filterToggled(AccessStatus.restricted));
    await tester.pumpAndSettle();
    expect(find.text('Feb 15, 2027'), findsNothing);
    expect(colorOf(tester, 'MEX'), isNull);
    expect(find.byType(StatusFilter), findsOneWidget);
  });

  testWidgets('counts in the filter for the day under the finger', (
    tester,
  ) async {
    await open(tester, [india, visa]);
    Map<AccessStatus, int> counts() {
      final filter = tester.widget<StatusFilter>(find.byType(StatusFilter));
      return {
        for (final status in AccessStatus.shown)
          status: filter.view.countOf(status, on: filter.counted),
      };
    }

    final today = counts();
    final gesture = await tester.startGesture(at(tester, 0));
    await gesture.moveTo(tester.getCenter(find.byType(Slider)));
    await tester.pumpAndSettle();
    // The finger is still down: the globe waits, the numbers do not.
    final later = counts();
    expect(later, isNot(today));
    expect(
      find.descendant(
        of: find.byType(StatusFilter),
        matching: find.text('${later[AccessStatus.noVisa]}'),
      ),
      findsOneWidget,
    );
    await gesture.up();
    await tester.pumpAndSettle();
    expect(counts(), later);
    final bar = tester.widget<AccessBar>(find.byType(AccessBar));
    expect(bar.countOf(AccessStatus.noVisa), later[AccessStatus.noVisa]);
    // The lists are about today again.
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(counts(), today);
  });

  testWidgets('is not there without a passport, nor the filter', (
    tester,
  ) async {
    await open(tester, [visa]);
    expect(find.byType(TimelineScrubber), findsNothing);
    expect(find.byType(StatusFilter), findsNothing);
  });

  testWidgets('the filter is not over the documents', (tester) async {
    await open(tester, [india, visa], tab: 'Documents');
    final filter = tester.widget<AnimatedOpacity>(
      find.ancestor(
        of: find.byType(StatusFilter),
        matching: find.byType(AnimatedOpacity),
      ),
    );
    expect(filter.opacity, 0);
  });

  group('the list', () {
    // Changes on many days, before and after today.
    final documents = [
      passportOf('IND', issued: '2020-01-01', expiry: '2035-01-01'),
      visaOf('USA', issued: '2025-02-01', expiry: '2027-05-14'),
      visaOf('GBR', issued: '2025-09-01', expiry: '2027-10-14'),
      visaOf('CAN', issued: '2026-04-01', expiry: '2028-03-14'),
      visaOf('AUS', issued: '2026-08-01', expiry: '2028-09-14'),
      visaOf('JPN', issued: '2026-11-01', expiry: '2029-02-14'),
    ];
    Finder row(String day) =>
        find.descendant(of: _list, matching: find.text(day));
    double listTop(WidgetTester tester) => tester.getTopLeft(_list).dy;

    /// Whether the row of [day] is the first of the list.
    void expectOnTop(WidgetTester tester, String day) => expect(
      tester.getTopLeft(row(day)).dy - listTop(tester),
      inInclusiveRange(0, 24),
      reason: day,
    );

    for (final (name, drag) in [
      ('today', 0.0),
      ('the future', -260.0),
      ('the past', 420.0),
    ]) {
      testWidgets('stays where it is when a filter changes, in $name', (
        tester,
      ) async {
        final app = await open(tester, documents);
        if (drag != 0) {
          await tester.drag(_list, Offset(0, drag));
          await tester.pumpAndSettle();
        }
        final view = tester.getRect(_list);
        final dates = find.descendant(
          of: _list,
          matching: find.textContaining(RegExp(r'\b20\d\d$')),
        );

        /// Where every day in sight is.
        Map<String, double> places() => {
          for (final element in dates.evaluate())
            if (tester.getTopLeft(find.byWidget(element.widget)).dy
                case final top when top > view.top && top < view.bottom)
              (element.widget as Text).data ?? '': top,
        };
        final before = places();
        final first = before.entries.reduce(
          (a, b) => a.value < b.value ? a : b,
        );
        for (final status in AccessStatus.shown) {
          for (final isOn in [true, false]) {
            app.map.add(VisaMapEvent.filterToggled(status));
            // At once, and also when all has settled.
            await tester.pump();
            await tester.pump();
            final now = places();
            await tester.pumpAndSettle();
            expect(places(), now, reason: '${status.name} moves the list');
            if (isOn) {
              if (now[first.key] case final top?) {
                expect(top, closeTo(first.value, 0.5), reason: status.name);
              }
            } else {
              expect(now, before, reason: '${status.name} off again');
            }
          }
        }
      });
    }

    for (final reduceMotion in [false, true]) {
      testWidgets('follows the finger to the change before its day '
          '(reduced motion: $reduceMotion)', (tester) async {
        await open(
          tester,
          documents,
          size: const Size(390, 844),
          reduceMotion: reduceMotion,
        );
        final today = at(tester, 0);
        // Two weeks after a change, and long before the next.
        final later = at(tester, 300);
        final earlier = at(tester, -230);
        final gesture = await tester.startGesture(today);
        await gesture.moveTo(later);
        await tester.pumpAndSettle();
        // The finger is still down.
        expectOnTop(tester, 'Oct 15, 2027');
        await gesture.moveTo(earlier);
        await tester.pumpAndSettle();
        expectOnTop(tester, 'Apr 1, 2026');
        await gesture.up();
        await tester.pumpAndSettle();
        expectOnTop(tester, 'Apr 1, 2026');

        await tester.tap(find.byTooltip('Back to today'));
        await tester.pumpAndSettle();
        expectOnTop(tester, 'Today, Jan 2, 2027');
      });
    }

    testWidgets('comes back from the earlier events when the scrubber moves, '
        'also within the same event', (tester) async {
      await open(tester, documents, size: const Size(390, 844));
      // No event lies between these two days.
      final day = at(tester, 1500);
      final next = at(tester, 1700);
      await tester.tapAt(day);
      await tester.pumpAndSettle();
      expectOnTop(tester, 'Feb 15, 2029');
      // The way to the earlier events stands next to today.
      tester.widget<CustomScrollView>(_list).controller?.jumpTo(0);
      await tester.pumpAndSettle();
      await tester.tap(find.textContaining('earlier events'));
      await tester.pumpAndSettle();
      expectOnTop(tester, 'Jan 1, 2020');
      await tester.tapAt(next);
      await tester.pumpAndSettle();
      expectOnTop(tester, 'Feb 15, 2029');
    });

    testWidgets('brings the first and the last change to the top', (
      tester,
    ) async {
      await open(tester, documents, size: const Size(390, 844));
      final slider = tester.getRect(find.byType(Slider));
      final gesture = await tester.startGesture(slider.center);
      await gesture.moveTo(slider.centerRight);
      await tester.pumpAndSettle();
      expectOnTop(tester, 'Jan 2, 2035');
      await gesture.moveTo(slider.centerLeft);
      await gesture.up();
      await tester.pumpAndSettle();
      expectOnTop(tester, 'Jan 1, 2020');
    });

    testWidgets('goes to the next day left when a filter takes away all that '
        'is in sight', (tester) async {
      final app = await open(tester, documents, size: const Size(390, 700));
      await tester.tapAt(at(tester, 440));
      await tester.pumpAndSettle();
      expectOnTop(tester, 'Mar 15, 2028');
      app.map.add(const VisaMapEvent.filterToggled(AccessStatus.restricted));
      await tester.pumpAndSettle();
      expect(row('Mar 15, 2028'), findsNothing);
      // Only the days of the passport are left.
      expectOnTop(tester, 'Jan 2, 2035');
    });

    testWidgets('goes to the last day left when none comes later', (
      tester,
    ) async {
      final app = await open(tester, [
        passportOf('IND', issued: '2020-01-01', expiry: '2028-01-01'),
        visaOf('USA', issued: '2025-02-01', expiry: '2035-01-01'),
      ], size: const Size(390, 700));
      // The visa outlasts the passport.
      await tester.tapAt(
        tester.getRect(find.byType(Slider)).centerRight - const Offset(12, 0),
      );
      await tester.pumpAndSettle();
      expectOnTop(tester, 'Jan 2, 2035');
      app.map.add(const VisaMapEvent.filterToggled(AccessStatus.restricted));
      await tester.pumpAndSettle();
      expect(row('Jan 2, 2035'), findsNothing);
      expect(row('Jan 2, 2028').hitTestable(), findsOneWidget);
    });

    testWidgets('comes back after a finger has moved it', (tester) async {
      await open(tester, documents);
      final gesture = await tester.startGesture(at(tester, 0));
      await gesture.moveTo(at(tester, 300));
      await gesture.up();
      await tester.pumpAndSettle();
      expectOnTop(tester, 'Oct 15, 2027');
      // Next to the scrubber, which stays.
      final before = tester.getTopLeft(find.byType(TimelineScrubber));
      await tester.drag(_list, const Offset(0, 200));
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(find.byType(TimelineScrubber)), before);

      // A day further, with the same change before it.
      await tester.tapAt(at(tester, 10));
      await tester.pumpAndSettle();
      expectOnTop(tester, 'Oct 15, 2027');
    });

    testWidgets('stays at its first change on the days before it', (
      tester,
    ) async {
      await open(tester, [
        passportOf('IND', issued: '2026-08-01', expiry: '2035-01-01'),
      ], size: const Size(390, 844));
      final slider = tester.getRect(find.byType(Slider));
      final gesture = await tester.startGesture(slider.center);
      // The slider starts a year back, before the passport was issued.
      await gesture.moveTo(slider.centerLeft);
      await gesture.up();
      await tester.pumpAndSettle();
      expectOnTop(tester, 'Aug 1, 2026');
    });

    for (final (name, size, scale) in [
      ('a small phone', const Size(320, 568), 1.0),
      ('large text', const Size(390, 844), 2.0),
    ]) {
      testWidgets('has the scrubber in it on $name', (tester) async {
        await open(tester, documents, size: size, textScale: scale);
        expect(
          find.descendant(of: _list, matching: find.byType(TimelineScrubber)),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('leaves no room for the scrubber in a low drawer', (
      tester,
    ) async {
      await open(tester, documents, size: const Size(390, 844));
      await tester.dragFrom(const Offset(195, 430), const Offset(0, 300));
      await tester.pumpAndSettle();
      expect(listTop(tester), greaterThan(700));
      expect(tester.takeException(), isNull);
    });
  });
}

/// The line with the days, not the list of More below its drawer.
final Finder _list = find.descendant(
  of: find.byType(TimelineView),
  matching: find.byType(CustomScrollView),
);

/// How far along [slider] its value is, from 0 to 1.
double placeOnSlider(Slider slider) => slider.value / slider.max;
