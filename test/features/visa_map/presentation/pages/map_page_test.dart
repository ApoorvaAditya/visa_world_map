import 'package:flutter/gestures.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/travel_documents/domain/failures/travel_documents_failure.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/failures/visa_map_failure.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/world_map.dart';
import 'package:visa_world_map/theme/app_theme.dart';
import 'package:visa_world_map/theme/map_colors.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/map_app.dart';
import '../../../../helpers/visa_data.dart';

void main() {
  late VisaMapData data;
  setUpAll(() async => data = await shippedData());

  final india = passportOf('IND');
  const wide = Size(1280, 800);

  MapCamera camera(WidgetTester tester) =>
      tester.widget<FlutterMap>(find.byType(FlutterMap)).mapController!.camera;

  /// Where a place is on the screen right now.
  Offset at(WidgetTester tester, double lat, double lng) =>
      tester.getTopLeft(find.byType(FlutterMap)) +
      camera(tester).latLngToScreenOffset(LatLng(lat, lng));

  Color? fillOf(WidgetTester tester, String code) => tester
      .widgetList<PolygonLayer<Object>>(
        find.byWidgetPredicate((widget) => widget is PolygonLayer),
      )
      .expand((layer) => layer.polygons)
      .firstWhere((polygon) => polygon.hitValue == placeOf(code))
      .color;

  testWidgets('says when the rules cannot be read, and tries again', (
    tester,
  ) async {
    final app = MapApp(left(const VisaMapFailure.unreadableAsset('x')));
    await app.pump(tester);
    expect(find.byType(WorldMap), findsNothing);

    app.repository.result = right(data);
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.byType(WorldMap), findsOneWidget);
  });

  for (final (size, hasSheet) in [
    (const Size(390, 844), true),
    (const Size(700, 1000), true),
    (const Size(844, 390), false),
    (wide, false),
    (const Size(1920, 1080), false),
  ]) {
    testWidgets('$size has a ${hasSheet ? 'sheet' : 'side panel'}', (
      tester,
    ) async {
      await MapApp(right(data)).pump(tester, size: size);
      expect(find.byType(GlassSheet), hasSheet ? findsOneWidget : findsNothing);
      expect(find.text('See where your passport takes you'), findsOneWidget);
    });
  }

  testWidgets('searching pulls the sheet up', (tester) async {
    await MapApp(right(data)).pump(tester);
    final field = find.byType(TextField);
    final before = tester.getTopLeft(field).dy;
    await tester.tap(field);
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(field).dy, lessThan(before - 200));
  });

  testWidgets('colours follow the documents and the filter', (tester) async {
    final app = MapApp(right(data), documents: [india]);
    await app.pump(tester, size: wide);
    expect(fillOf(tester, 'IND'), MapColors.light.home);
    expect(fillOf(tester, 'MEX'), MapColors.light.embassy);

    app.map.add(VisaMapEvent.documentsChanged([india, visaOf('USA')]));
    await tester.pumpAndSettle();
    expect(fillOf(tester, 'MEX'), MapColors.light.noVisa);
    expect(fillOf(tester, 'USA'), MapColors.light.covered);

    final embassy = find.ancestor(
      of: find.textContaining('Embassy '),
      matching: find.byType(FilterChip),
    );
    await tester.ensureVisible(embassy);
    await tester.tap(embassy);
    await tester.pumpAndSettle();
    expect(fillOf(tester, 'MEX'), MapColors.light.land);
    expect(fillOf(tester, 'BRA'), MapColors.light.embassy);
  });

  testWidgets('a tap on a country opens it, a tap on the sea closes it', (
    tester,
  ) async {
    final app = MapApp(right(data), documents: [india]);
    await app.pump(tester, size: wide);
    await tester.tapAt(at(tester, 22, 78));
    // Until then it could become a double tap.
    await tester.pump(kDoubleTapTimeout);
    await tester.pumpAndSettle();
    expect(app.router.state.uri.path, '/country/IND');

    await tester.tapAt(at(tester, 14, 88));
    // Until then it could become a double tap.
    await tester.pump(kDoubleTapTimeout);
    await tester.pumpAndSettle();
    expect(app.router.state.uri.path, '/');
  });

  testWidgets('tiny places can be tapped too', (tester) async {
    final app = MapApp(right(data), documents: [india]);
    await app.pump(tester, size: wide);
    final maldives = data.outline.positions[placeOf('MDV')]!.center;
    await tester.tapAt(at(tester, maldives.lat, maldives.lng));
    // Until then it could become a double tap.
    await tester.pump(kDoubleTapTimeout);
    await tester.pumpAndSettle();
    expect(app.router.state.uri.path, '/country/MDV');
  });

  for (final reduceMotion in [false, true]) {
    testWidgets('an opened country comes to the middle of the free part '
        '(reduced motion: $reduceMotion)', (tester) async {
      final app = MapApp(right(data), documents: [india]);
      await app.pump(tester, size: wide, reduceMotion: reduceMotion);
      app.router.go('/country/JPN');
      if (reduceMotion) {
        await tester.pump();
        await tester.pump();
      } else {
        await tester.pumpAndSettle();
      }
      final japan = at(tester, 37, 137);
      expect(japan.dx, inInclusiveRange(700, 1000));
      expect(japan.dy, inInclusiveRange(200, 600));
      await tester.pumpAndSettle();
    });
  }

  testWidgets('touching the map stops it from moving on', (tester) async {
    final app = MapApp(right(data), documents: [india]);
    await app.pump(tester, size: wide);
    app.router.go('/country/JPN');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    final finger = await tester.startGesture(const Offset(900, 700));
    await tester.pump();
    final before = camera(tester).center;
    await tester.pump(const Duration(milliseconds: 200));
    expect(camera(tester).center, before);
    await finger.up();
    await tester.pumpAndSettle();
  });

  testWidgets('zooms with buttons, within limits', (tester) async {
    await MapApp(right(data)).pump(tester, size: wide);
    final start = camera(tester).zoom;
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    expect(camera(tester).zoom, start + 1);
    for (var i = 0; i < 5; i++) {
      await tester.tap(find.byIcon(Icons.remove));
      await tester.pumpAndSettle();
    }
    expect(camera(tester).zoom, 0.8);
  });

  testWidgets('cannot be dragged off the globe', (tester) async {
    await MapApp(right(data)).pump(tester, size: wide);
    for (var i = 0; i < 4; i++) {
      await tester.dragFrom(const Offset(900, 100), const Offset(0, 600));
      await tester.pumpAndSettle();
    }
    expect(camera(tester).center.latitude, lessThanOrEqualTo(80));
  });

  testWidgets('a mouse shows names, on the side that has room', (tester) async {
    await MapApp(right(data), documents: [india]).pump(tester, size: wide);
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(mouse.removePointer);
    await mouse.addPointer(location: at(tester, 14, 62));
    await tester.pump();
    Finder name(String text) =>
        find.descendant(of: find.byType(WorldMap), matching: find.text(text));
    for (final (text, lat, lng) in [
      ('India', 22.0, 78.0),
      ('Brazil', -10.0, -52.0),
    ]) {
      final point = at(tester, lat, lng);
      await mouse.moveTo(point);
      await tester.pump();
      await mouse.moveTo(point + const Offset(1, 0));
      await tester.pump();
      final left = tester.getTopLeft(name(text)).dx > point.dx;
      expect(left, point.dx < wide.width / 2, reason: text);
    }
    await mouse.moveTo(const Offset(100, 100));
    await tester.pump();
    expect(name('Brazil'), findsNothing);
  });

  testWidgets('says so when documents cannot be stored', (tester) async {
    final app = MapApp(right(data))
      ..answerDocuments(
        Stream.fromIterable(const [
          TravelDocumentsState.ready(
            [],
            failure: Some(TravelDocumentsFailure.storage()),
          ),
          TravelDocumentsState.ready(
            [],
            failure: Some(TravelDocumentsFailure.corruptedData()),
          ),
        ]),
      );
    await app.pump(tester);
    await tester.pumpAndSettle();
    expect(
      find.textContaining("Your saved documents couldn't be read"),
      findsOneWidget,
    );
  });

  testWidgets('another day after coming back moves the map along', (
    tester,
  ) async {
    final app = MapApp(right(data), documents: [india]);
    await app.pump(tester);
    app.clock.advance(const Duration(days: 1));
    const [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ].forEach(tester.binding.handleAppLifecycleStateChanged);
    await tester.pumpAndSettle();
    final state = app.map.state;
    expect(state, isA<VisaMapReady>());
    expect((state as VisaMapReady).today, dateOf('2027-01-03'));
  });

  for (final (name, theme) in [
    ('light', AppTheme.light()),
    ('dark', AppTheme.dark()),
  ]) {
    for (final (window, size) in [
      ('phone', const Size(390, 844)),
      ('desktop', wide),
    ]) {
      for (final location in ['/', '/country/MEX']) {
        testWidgets('meets accessibility guidelines ($name, $window, '
            '$location)', (tester) async {
          final semantics = tester.ensureSemantics();
          await MapApp(
            right(data),
            documents: [
              india,
              visaOf('USA', expiry: '2027-02-14'),
            ],
          ).pump(tester, size: size, theme: theme, location: location);
          await tester.pumpAndSettle();
          await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
          await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
          await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
          await expectLater(tester, meetsGuideline(textContrastGuideline));
          semantics.dispose();
        });
      }
    }
  }
}
