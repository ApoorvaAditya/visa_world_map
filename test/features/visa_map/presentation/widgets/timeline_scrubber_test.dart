import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/di/injection.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/map_banner.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/status_filter.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/timeline_scrubber.dart';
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
  }) async {
    final app = MapApp(right(data), documents: documents);
    await app.pump(tester, size: const Size(390, 1600));
    await tester.tap(tabNamed(tab));
    await tester.pumpAndSettle();
    return app;
  }

  Color? colorOf(WidgetTester tester, String code) =>
      tester.widget<WorldMap>(find.byType(WorldMap)).lit[placeOf(code)];

  Color? colorFor(WidgetTester tester, AccessStatus status) => status.colorIn(
    Theme.of(tester.element(find.byType(WorldMap))).extension<MapColors>() ??
        fail('no colors'),
  );

  testWidgets('counts while it moves, and colours the globe when let go', (
    tester,
  ) async {
    await open(tester, [india, visa]);
    expect(find.text('Same as today'), findsOneWidget);
    expect(find.byTooltip('Back to today'), findsNothing);

    final slider = find.byType(Slider);
    final gesture = await tester.startGesture(tester.getCenter(slider));
    await gesture.moveTo(tester.getTopRight(slider) + const Offset(0, 26));
    await tester.pump();
    // The globe waits for the finger to let go.
    expect(colorOf(tester, 'MEX'), colorFor(tester, AccessStatus.noVisa));
    expect(find.textContaining('fewer than today'), findsOneWidget);
    expect(find.textContaining('In '), findsWidgets);

    await gesture.up();
    await tester.pumpAndSettle();
    expect(colorOf(tester, 'MEX'), colorFor(tester, AccessStatus.embassy));
    expect(find.byType(MapBanner), findsOneWidget);

    await tester.tap(find.byTooltip('Back to today'));
    await tester.pumpAndSettle();
    expect(find.byType(MapBanner), findsNothing);
    expect(colorOf(tester, 'MEX'), colorFor(tester, AccessStatus.noVisa));
    expect(find.text('Same as today'), findsOneWidget);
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
          .getSemantics(find.textContaining(' places'))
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

  testWidgets('goes back to today with the tab, and to the past', (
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

    await tester.tap(tabNamed('Countries'));
    await tester.pumpAndSettle();
    expect(find.byType(MapBanner), findsNothing);
  });

  testWidgets('can show more places than today', (tester) async {
    await open(tester, [
      india,
      visaOf('GBR', issued: '2027-06-01', expiry: '2030-01-01'),
    ]);
    final slider = find.byType(Slider);
    await tester.tapAt(tester.getTopRight(slider) + const Offset(-14, 26));
    await tester.pumpAndSettle();
    expect(find.textContaining('more than today'), findsOneWidget);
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
}
