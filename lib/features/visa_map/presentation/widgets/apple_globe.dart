import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:mapkit_flutter/mapkit_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/world_outline.dart';
import 'package:visa_world_map/features/visa_map/domain/services/place_at.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/globe_aim.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/globe_zoom_buttons.dart';
import 'package:visa_world_map/theme/map_colors.dart';

/// Apple's globe, with the places in [lit] coloured. The others stay dark.
class AppleGlobe extends HookWidget {
  /// Creates the globe.
  const new({
    required this.outline,
    required this.lit,
    required this.selected,
    required this.aim,
    required this.covered,
    required this.onSelected,
    super.key,
  });

  static const double _metresPerDegree = 111000;

  /// Far enough to see the whole globe on a phone.
  static const double _farthest = 32000000;

  /// Closer, the simplified outlines would miss Apple's coastlines.
  static const double _closest = 1200000;

  /// The shapes.
  final WorldOutline outline;

  /// Colour per place that is not dark.
  final Map<PlaceCode, Color> lit;

  /// The place to outline.
  final Option<PlaceCode> selected;

  /// Where to turn to.
  final GlobeAim aim;

  /// Edges that something else covers.
  final EdgeInsets covered;

  /// Called with the place under a tap, or with `None` for the sea.
  final ValueChanged<Option<PlaceCode>> onSelected;

  @override
  Widget build(BuildContext context) {
    final animate = !MediaQuery.disableAnimationsOf(context);
    final controller = useRef<Option<MKMapViewController>>(const None());
    final polygons = useMemoized(
      () => {
        for (final (s, shape) in outline.shapes.indexed)
          for (final (p, polygon) in shape.polygons.indexed)
            _polygon(
              '$s-$p',
              polygon,
              color: shape.place
                  .flatMap((code) => Option.fromNullable(lit[code]))
                  .toNullable(),
              isSelected: selected.isSome() && shape.place == selected,
            ),
      },
      [outline, lit, selected],
    );
    final dots = useMemoized(
      () => {
        for (final MapEntry(key: code, value: position)
            in outline.positions.entries)
          if (position.isDot)
            MKCircle(
              id: MKCircleId(code.value),
              center: _coordinate(position.center),
              radius: 24000,
              fillColor: lit[code] ?? MapColors.unlitBorder,
              strokeColor: selected == Some(code)
                  ? MapColors.selectedBorder
                  : lit[code] ?? MapColors.unlitBorder,
              lineWidth: 3,
            ),
      },
      [outline, lit, selected],
    );

    final camera = MKMapCamera(
      centerCoordinate: _coordinate(aim.center),
      distance: aim.span.match(
        () => _farthest,
        (span) => (span * _metresPerDegree * 5.5).clamp(_closest * 2, 18000000),
      ),
    );
    final current = useRef(camera);
    void move(MKMapCamera camera) => controller.value.map(
      (map) => unawaited(map.setCamera(camera, animated: animate)),
    );
    useValueChanged<GlobeAim, void>(aim, (_, _) => move(camera));
    // MapKit on macOS cannot be told what is covered, and its legal link must
    // stay in sight. There the globe gets only the free part.
    final hasMargins = defaultTargetPlatform == TargetPlatform.iOS;
    return LayoutBuilder(
      builder: (context, constraints) => Stack(
        fit: StackFit.expand,
        children: [
          ExcludeSemantics(
            child: Padding(
              padding: hasMargins ? EdgeInsets.zero : covered,
              child: MKMapView(
                initialCamera: camera,
                preferredConfiguration: const MKHybridMapConfiguration(
                  elevationStyle: MKMapElevationStyle.realistic,
                  pointOfInterestFilter: MKPointOfInterestFilter.excludingAll,
                ),
                cameraZoomRange: MKCameraZoomRange(
                  minCenterCoordinateDistance: _closest,
                  maxCenterCoordinateDistance: _farthest * 1.4,
                ),
                isPitchEnabled: false,
                isRotateEnabled: false,
                showsCompass: false,
                insetsLayoutMarginsFromSafeArea: !hasMargins,
                layoutMargins: hasMargins ? covered : null,
                polygons: polygons,
                circles: dots,
                onMapCreated: (map) => controller.value = Some(map),
                onCameraMove: (camera) => current.value = camera,
                onTap: (point) {
                  final perPixel =
                      current.value.distance *
                      0.54 /
                      constraints.maxHeight /
                      _metresPerDegree;
                  onSelected(
                    placeAt(outline, (
                      lat: point.latitude,
                      lng: point.longitude,
                    ), reach: perPixel * 20),
                  );
                },
              ),
            ),
          ),
          if (covered.horizontal > 0)
            GlobeZoomButtons(
              onZoom: (times) => move(
                MKMapCamera(
                  centerCoordinate: current.value.centerCoordinate,
                  distance: (current.value.distance / times).clamp(
                    _closest,
                    _farthest,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  static MKPolygon _polygon(
    String id,
    OutlinePolygon polygon, {
    required Color? color,
    required bool isSelected,
  }) => MKPolygon(
    id: MKPolygonId(id),
    coordinates: polygon.border.map(_coordinate).toList(),
    interiorPolygons: [
      for (final hole in polygon.holes) hole.map(_coordinate).toList(),
    ],
    fillColor:
        color?.withValues(alpha: MapColors.litOpacity) ?? MapColors.unlit,
    strokeColor: isSelected
        ? MapColors.selectedBorder
        : color?.withValues(alpha: 0.6) ?? MapColors.unlitBorder,
    lineWidth: isSelected
        ? 1.8
        : color == null
        ? 0.5
        : 0.8,
    zIndex: isSelected ? 1 : 0,
  );

  static CLLocationCoordinate2D _coordinate(GeoPoint point) =>
      CLLocationCoordinate2D(latitude: point.lat, longitude: point.lng);
}
