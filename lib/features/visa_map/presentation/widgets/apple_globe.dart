import 'dart:async';
import 'dart:math' show max, min;

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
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

  /// Called with the place under a tap.
  final ValueChanged<PlaceCode> onSelected;

  @override
  Widget build(BuildContext context) {
    final animate = !MediaQuery.disableAnimationsOf(context);
    final controller = useRef<Option<MKMapViewController>>(const None());
    final polygons = _usePolygons(outline, _styleOf);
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
                  placeAt(outline, (
                    lat: point.latitude,
                    lng: point.longitude,
                  ), reach: perPixel * 20).map(onSelected);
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

  _Style _styleOf(Option<PlaceCode> place) => (
    color: place.map((code) => lit[code]).toNullable(),
    isSelected: selected.isSome() && place == selected,
  );
}

CLLocationCoordinate2D _coordinate(GeoPoint point) =>
    CLLocationCoordinate2D(latitude: point.lat, longitude: point.lng);

/// How a piece of land looks. Without a colour it is dark.
typedef _Style = ({Color? color, bool isSelected});

/// One piece of land, on the map.
typedef _Land = ({Option<PlaceCode> place, _Style style, MKPolygon polygon});

/// How many pieces of land change in one frame.
const int _step = 40;

/// The land of [outline] as [styleOf] wants it, a few pieces per frame.
///
/// MapKit cannot change a colour: it takes a polygon away and adds a new one,
/// and the app stands still until it is done. For the whole world that took
/// more than half a second after each tap on a filter. In steps nothing
/// stops. The big land comes first, so after a few frames only small islands
/// are left.
Set<MKPolygon> _usePolygons(
  WorldOutline outline,
  _Style Function(Option<PlaceCode> place) styleOf,
) {
  // The plugin looks through all polygons, one by one, for the first that
  // belongs above a new one. Below all others, that is the very first.
  final bottom = useRef(0);
  _Land styled(_Land land) {
    final style = styleOf(land.place);
    final (:color, :isSelected) = style;
    return (
      place: land.place,
      style: style,
      polygon: land.polygon.copyWith(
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
        zIndex: isSelected ? 1 : --bottom.value,
      ),
    );
  }

  final start = useMemoized(
    () => [for (final land in _landOf(outline)) styled(land)],
    [outline],
  );
  final shown = useState(start);
  bool isDone(_Land land) => land.style == styleOf(land.place);
  useEffect(() {
    if (shown.value.every(isDone)) return null;
    final frame = SchedulerBinding.instance.scheduleFrameCallback((_) {
      var left = _step;
      shown.value = [
        for (final land in shown.value)
          if (isDone(land) || left-- <= 0) land else styled(land),
      ];
    });
    return () => SchedulerBinding.instance.cancelFrameCallbackWithId(frame);
  });
  // A polygon's hash code goes through all its points.
  return useMemoized(
    () => Set.identity()..addAll(shown.value.map((land) => land.polygon)),
    [shown.value],
  );
}

/// All land of [outline], the biggest first, not coloured yet.
List<_Land> _landOf(WorldOutline outline) => [
  for (final (s, shape) in outline.shapes.indexed)
    for (final (p, polygon) in shape.polygons.indexed)
      (
        place: shape.place,
        style: (color: null, isSelected: false),
        polygon: MKPolygon(
          id: MKPolygonId('$s-$p'),
          coordinates: polygon.border.map(_coordinate).toList(),
          interiorPolygons: [
            for (final hole in polygon.holes) hole.map(_coordinate).toList(),
          ],
        ),
      ),
].sortBy(Order.orderDouble.reverse.contramap(_size));

/// Roughly how big a piece of land is: the box around it, in square degrees.
double _size(_Land land) {
  final points = land.polygon.coordinates;
  final lats = points.map((point) => point.latitude);
  final lngs = points.map((point) => point.longitude);
  return (lats.reduce(max) - lats.reduce(min)) *
      (lngs.reduce(max) - lngs.reduce(min));
}
