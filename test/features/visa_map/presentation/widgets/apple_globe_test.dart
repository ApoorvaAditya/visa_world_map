import 'dart:async';

import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNButton;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/world_outline.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/world_map.dart';
import 'package:visa_world_map/theme/map_colors.dart';
import 'package:world_globe/world_globe.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/pump_app.dart';
import '../../../../helpers/visa_data.dart';

void main() {
  late WorldOutline outline;
  setUpAll(() async => outline = (await shippedData()).outline);

  late List<PlaceCode> taps;

  /// What MapKit's side was told after it was made.
  late List<MethodCall> told;
  setUp(() {
    taps = [];
    told = [];
    final messenger =
        TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(SystemChannels.platform_views, (
      call,
    ) async {
      if (call.arguments case {'id': final int id, 'viewType': 'world_globe'}
          when call.method == 'create') {
        messenger.setMockMethodCallHandler(
          MethodChannel('world_globe/$id'),
          (call) async => told.add(call),
        );
        return null;
      }
      // The buttons stay without their native view: they do not dispose what
      // they make for it.
      if (call.method == 'create') await Completer<void>().future;
      return null;
    });
    addTearDown(
      () => messenger.setMockMethodCallHandler(
        SystemChannels.platform_views,
        null,
      ),
    );
  });

  Iterable<Object?> to(String method) => told
      .where((call) => call.method == method)
      .map((call) => call.arguments as Object?);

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
    );
    if (settle) await tester.pumpAndSettle();
  }

  WorldGlobe globe(WidgetTester tester) =>
      tester.widget(find.byType(WorldGlobe));

  GlobeLook shapeOf(WidgetTester tester, String code) =>
      globe(tester).looks[outline.shapes.indexWhere(
        (shape) => shape.place == Some(placeOf(code)),
      )];

  GlobeLook dotOf(WidgetTester tester, String code) {
    final dots = [
      for (final MapEntry(key: place, value: position)
          in outline.positions.entries)
        if (position.isDot) place,
    ];
    return globe(tester)
        .looks[outline.shapes.length + dots.indexOf(placeOf(code))];
  }

  final iOS = TargetPlatformVariant.only(TargetPlatform.iOS);

  testWidgets('colours places and leaves the others dark', (tester) async {
    await pump(tester);
    expect(globe(tester).looks, hasLength(globe(tester).land.length));
    expect(
      shapeOf(tester, 'IND').fill,
      MapColors.home.withValues(alpha: MapColors.litOpacity),
    );
    expect(shapeOf(tester, 'CHN').fill, MapColors.unlit);
    expect(dotOf(tester, 'MDV').fill, MapColors.greenToRed.noVisa);
  }, variant: iOS);

  testWidgets('hands over the land with its holes', (tester) async {
    await pump(tester);
    final polygons = outline.shapes.expand((shape) => shape.polygons);
    final southAfrica = outline.shapes.firstWhere(
      (shape) => shape.place == Some(placeOf('ZAF')),
    );
    // Lesotho.
    expect(southAfrica.polygons.expand((land) => land.holes), isNotEmpty);
    expect(globe(tester).land.message['polygons'], [
      for (final polygon in polygons) 1 + polygon.holes.length,
    ]);
  }, variant: iOS);

  testWidgets('changes all colours at once, and the newest wins', (
    tester,
  ) async {
    Map<PlaceCode, Color> all(Color color) => {
      for (final code in outline.positions.keys) code: color,
    };
    final first = MapColors.greenToRed.noVisa;
    final second = MapColors.greenToRed.online;
    Iterable<int> coloured(Object? message, Color color) => switch (message) {
      {'fills': final Int32List fills} => fills.where(
        (fill) =>
            fill ==
            color
                .withValues(alpha: MapColors.litOpacity)
                .toARGB32()
                .toSigned(32),
      ),
      _ => fail('no colours: $message'),
    };
    await pump(tester);

    told.clear();
    await pump(tester, lit: all(first), settle: false);
    expect(coloured(to('paint').single, first).length, greaterThan(200));

    await pump(tester, lit: all(second), settle: false);
    expect(to('paint'), hasLength(2));
    expect(coloured(to('paint').last, first), isEmpty);
    expect(coloured(to('paint').last, second).length, greaterThan(200));
  }, variant: iOS);

  testWidgets('outlines the selected place and turns to it', (tester) async {
    await pump(tester);
    expect(globe(tester).start.center.lng, closeTo(80, 5));

    await pump(tester, selected: Some(placeOf('CHN')));
    final china = shapeOf(tester, 'CHN');
    expect(china.border, MapColors.selectedBorder);
    expect(china.isOnTop, isTrue);
    expect(globe(tester).looks.where((look) => look.isOnTop), [china]);
    expect(
      to('move').single,
      allOf(
        containsPair('lng', closeTo(104, 5)),
        containsPair('span', greaterThan(30)),
        containsPair('animated', true),
      ),
    );

    // Closing it leaves the globe where it is.
    await pump(tester);
    expect(to('move'), hasLength(1));

    await pump(tester, selected: Some(placeOf('MDV')), reduceMotion: true);
    expect(to('move').last, containsPair('animated', false));
    expect(dotOf(tester, 'MDV').border, MapColors.selectedBorder);
  }, variant: iOS);

  testWidgets('shows the coast of Antarctica, not the pole', (tester) async {
    await pump(tester);
    await pump(tester, selected: Some(placeOf('ATA')));
    expect(to('move').single, containsPair('lat', -67));
  }, variant: iOS);

  testWidgets('a tap finds the place, small ones by reach', (tester) async {
    await pump(tester);
    final onTap = globe(tester).onTap;
    onTap((lat: 22, lng: 78), 3);
    // From far away a finger covers the Maldives and some sea.
    onTap((lat: 3.9, lng: 74.5), 3);
    onTap((lat: 3.9, lng: 74.5), 0.1);
    expect(taps, [placeOf('IND'), placeOf('MDV')]);
  }, variant: iOS);

  testWidgets(
    'the legal link stays in sight',
    (tester) async {
      const covered = EdgeInsets.only(left: 432);
      await pump(tester, covered: covered);
      final isMac = defaultTargetPlatform == TargetPlatform.macOS;
      expect(globe(tester).covered, isMac ? EdgeInsets.zero : covered);
      expect(tester.getTopLeft(find.byType(WorldGlobe)).dx, isMac ? 432 : 0);
      // The buttons wait for a moment before they show their native view.
      await tester.pump(const Duration(seconds: 1));
    },
    variant: const TargetPlatformVariant({
      TargetPlatform.iOS,
      TargetPlatform.macOS,
    }),
  );

  testWidgets('zooms with buttons', (tester) async {
    await pump(tester, covered: const EdgeInsets.only(left: 432));
    // Native buttons, which synthetic taps do not reach.
    void zoom(String label) => tester
        .widgetList<CNButton>(find.byType(CNButton))
        .firstWhere((button) => button.semanticLabel == label)
        .onPressed
        ?.call();
    zoom('Zoom out');
    expect(to('zoom').single, {'times': 0.5, 'animated': true});
    zoom('Zoom in');
    expect(to('zoom').last, {'times': 2, 'animated': true});
  }, variant: iOS);
}
