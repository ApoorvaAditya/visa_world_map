import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNButton;
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:mapkit_flutter/mapkit_flutter.dart';
import 'package:mapkit_flutter/src/messages.g.dart';
import 'package:mapkit_flutter/src/mk_map_view.dart'
    show MKMapViewControllerOverride;
import 'package:mapkit_flutter/src/mk_map_view_controller.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/world_outline.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/world_map.dart';
import 'package:visa_world_map/theme/map_colors.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/pump_app.dart';
import '../../../../helpers/visa_data.dart';

/// Keeps what MapKit was told.
class _Host implements MapKitHostApi {
  final List<(PlatformMapCamera, bool)> cameras = [];

  @override
  Future<void> setCamera(PlatformMapCamera camera, bool animated) async =>
      cameras.add((camera, animated));

  @override
  Future<void> noSuchMethod(Invocation invocation) async {}
}

void main() {
  late WorldOutline outline;
  setUpAll(() async => outline = (await shippedData()).outline);

  late _Host host;
  late List<PlaceCode> taps;
  setUp(() {
    host = _Host();
    taps = [];
  });

  Future<void> pump(
    WidgetTester tester, {
    Option<PlaceCode> selected = const None(),
    EdgeInsets covered = const EdgeInsets.only(bottom: 300),
    bool reduceMotion = false,
    Map<PlaceCode, Color>? lit,
    bool settle = true,
  }) async {
    await tester.pumpApp(
      MediaQuery(
        data: MediaQueryData(disableAnimations: reduceMotion),
        child: GlassScope(
          child: MKMapViewControllerOverride(
            create: (sink) =>
                MKMapViewControllerImpl(viewId: 1, sink: sink, hostApi: host),
            child: WorldMap(
              outline: outline,
              lit:
                  lit ??
                  {
                    placeOf('IND'): MapColors.home,
                    placeOf('MDV'): MapColors.greenToRed.noVisa,
                  },
              selected: selected,
              start: Some(placeOf('IND')),
              turnTo: const {},
              covered: covered,
              onSelected: taps.add,
            ),
          ),
        ),
      ),
    );
    if (settle) await tester.pumpAndSettle();
  }

  MKMapView map(WidgetTester tester) => tester.widget(find.byType(MKMapView));

  MKPolygon shapeOf(WidgetTester tester, String code) {
    final index = outline.shapes.indexWhere(
      (s) => s.place == Some(placeOf(code)),
    );
    return map(tester).polygons.firstWhere((p) => p.id.value == '$index-0');
  }

  MKPolygon mainlandOf(WidgetTester tester, String code) {
    final index = outline.shapes.indexWhere(
      (s) => s.place == Some(placeOf(code)),
    );
    return map(tester).polygons
        .where((p) => p.id.value.startsWith('$index-'))
        .reduce((a, b) => a.coordinates.length > b.coordinates.length ? a : b);
  }

  final iOS = TargetPlatformVariant.only(TargetPlatform.iOS);

  testWidgets('colours places and leaves the others dark', (tester) async {
    await pump(tester);
    expect(
      shapeOf(tester, 'IND').fillColor,
      MapColors.home.withValues(alpha: MapColors.litOpacity),
    );
    expect(shapeOf(tester, 'CHN').fillColor, MapColors.unlit);
    final maldives = map(tester).circles.firstWhere((c) => c.id.value == 'MDV');
    expect(maldives.fillColor, MapColors.greenToRed.noVisa);
  }, variant: iOS);

  testWidgets('changes many colours in steps, and the newest wins', (
    tester,
  ) async {
    Map<PlaceCode, Color> all(Color color) => {
      for (final code in outline.positions.keys) code: color,
    };
    Iterable<MKPolygon> coloured(Color color) => map(tester).polygons.where(
      (p) => p.fillColor == color.withValues(alpha: MapColors.litOpacity),
    );
    final first = MapColors.greenToRed.noVisa;
    final second = MapColors.greenToRed.online;
    await pump(tester);
    final before = coloured(first).length;

    await pump(tester, lit: all(first), settle: false);
    expect(coloured(first), hasLength(before));
    await tester.pump();
    expect(coloured(first), hasLength(before + 40));
    // What the eye sees first.
    for (final big in ['CHN', 'BRA', 'AUS']) {
      expect(
        mainlandOf(tester, big).fillColor,
        first.withValues(alpha: MapColors.litOpacity),
      );
    }

    await pump(tester, lit: all(second), settle: false);
    await tester.pump();
    expect(coloured(second), hasLength(40));
    await tester.pumpAndSettle();
    expect(coloured(first), isEmpty);
    expect(coloured(second).length, greaterThan(1000));
  }, variant: iOS);

  testWidgets('outlines the selected place and turns to it', (tester) async {
    await pump(tester);
    expect(
      map(tester).initialCamera.centerCoordinate.longitude,
      closeTo(80, 5),
    );

    await pump(tester, selected: Some(placeOf('CHN')));
    expect(shapeOf(tester, 'CHN').strokeColor, MapColors.selectedBorder);
    final (camera, animated) = host.cameras.single;
    expect(camera.centerCoordinate.longitude, closeTo(104, 5));
    expect(animated, isTrue);

    // Closing it leaves the globe where it is.
    await pump(tester);
    expect(host.cameras, hasLength(1));

    await pump(tester, selected: Some(placeOf('MDV')), reduceMotion: true);
    expect(host.cameras.last.$2, isFalse);
    final maldives = map(tester).circles.firstWhere((c) => c.id.value == 'MDV');
    expect(maldives.strokeColor, MapColors.selectedBorder);
  }, variant: iOS);

  testWidgets('a tap finds the place, small ones by zoom', (tester) async {
    await pump(tester);
    void tapAt(double latitude, double longitude) => map(tester).onTap!(
      CLLocationCoordinate2D(latitude: latitude, longitude: longitude),
    );
    tapAt(22, 78);
    // From far away a finger covers the Maldives and some sea.
    tapAt(3.9, 74.5);
    map(tester).onCameraMove!(
      MKMapCamera(
        centerCoordinate: CLLocationCoordinate2D(latitude: 3, longitude: 73),
        distance: 1200000,
      ),
    );
    tapAt(3.9, 74.5);
    expect(taps, [placeOf('IND'), placeOf('MDV')]);
  }, variant: iOS);

  testWidgets(
    'the legal link stays in sight',
    (tester) async {
      const covered = EdgeInsets.only(left: 432);
      await pump(tester, covered: covered);
      final isMac = defaultTargetPlatform == TargetPlatform.macOS;
      expect(map(tester).layoutMargins, isMac ? isNull : covered);
      expect(tester.getTopLeft(find.byType(MKMapView)).dx, isMac ? 432 : 0);
      // The buttons wait for a moment before they show their native view.
      await tester.pump(const Duration(seconds: 1));
    },
    variant: const TargetPlatformVariant({
      TargetPlatform.iOS,
      TargetPlatform.macOS,
    }),
  );

  testWidgets('zooms with buttons, within limits', (tester) async {
    await pump(tester, covered: const EdgeInsets.only(left: 432));
    final far = map(tester).initialCamera.distance;
    // Native buttons, which synthetic taps do not reach.
    void zoom(String label) => tester
        .widgetList<CNButton>(find.byType(CNButton))
        .firstWhere((button) => button.semanticLabel == label)
        .onPressed
        ?.call();
    zoom('Zoom out');
    await tester.pumpAndSettle();
    expect(host.cameras.single.$1.distance, far);
    zoom('Zoom in');
    await tester.pumpAndSettle();
    expect(host.cameras.last.$1.distance, far / 2);
  }, variant: iOS);
}
