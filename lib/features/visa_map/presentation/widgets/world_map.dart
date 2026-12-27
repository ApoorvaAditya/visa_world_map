import 'dart:math';

import 'package:flutter/scheduler.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/world_outline.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// The world, with a colour per place.
class WorldMap extends HookWidget {
  /// Creates the map.
  const new({
    required this.outline,
    required this.colors,
    required this.selected,
    required this.start,
    required this.covered,
    required this.onSelected,
    super.key,
  });

  static const double _minZoom = 0.8;
  static const double _maxZoom = 9;

  /// The shapes.
  final WorldOutline outline;

  /// Colour per place. Places without one look like land.
  final Map<PlaceCode, Color> colors;

  /// The place to outline and to move to.
  final Option<PlaceCode> selected;

  /// What to show first.
  final Option<PlaceCode> start;

  /// Edges that something else covers. The selected place goes in the middle
  /// of the rest.
  final EdgeInsets covered;

  /// Called with the place under a tap, or with `None` for the sea.
  final ValueChanged<Option<PlaceCode>> onSelected;

  @override
  Widget build(BuildContext context) {
    final palette = context.mapColors;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final controller = useMemoized(MapController.new);
    useEffect(() => controller.dispose, [controller]);
    final camera = _useCameraMoves(controller, reduceMotion: reduceMotion);
    final shapeHit = useValueNotifier<LayerHitResult<PlaceCode>?>(null);
    final dotHit = useValueNotifier<LayerHitResult<PlaceCode>?>(null);
    final hovered = useState<Option<(PlaceCode, Offset)>>(const None());

    Option<PlaceCode> hit() => Option.fromNullable(
      dotHit.value?.hitValues.firstOrNull ??
          shapeHit.value?.hitValues.firstOrNull,
    );

    void showSelected() {
      if (selected.flatMap((c) => Option.fromNullable(outline.positions[c]))
          case Some(value: final position)) {
        camera.moveTo(
          CameraFit.bounds(
            bounds: LatLngBounds(
              _latLng(position.southWest),
              _latLng(position.northEast),
            ),
            padding: covered + const EdgeInsets.all(48),
            maxZoom: 5.5,
          ).fit(controller.camera),
        );
      }
    }

    // After the frame: the map only has a size, and so a camera, once it is
    // laid out.
    final ready = useState(false);
    useEffect(() {
      if (ready.value) {
        SchedulerBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) showSelected();
        });
      }
      return null;
    }, [selected, ready.value]);

    final land = useMemoized(
      () => [
        for (final shape in outline.shapes)
          ..._polygons(
            shape,
            fill:
                shape.place
                    .flatMap((code) => Option.fromNullable(colors[code]))
                    .toNullable() ??
                palette.land,
            line: palette.border,
            width: 0.6,
          ),
      ],
      [outline, colors, palette],
    );
    final highlighted = useMemoized(
      () => [
        for (final shape in outline.shapes)
          if (selected.isSome() && shape.place == selected)
            ..._polygons(shape, line: palette.outline, width: 2),
      ],
      [outline, selected, palette],
    );
    final dots = useMemoized(
      () => [
        for (final MapEntry(key: code, value: position)
            in outline.positions.entries)
          if (position.isDot) ...[
            // Invisible, but large enough for a finger.
            CircleMarker<PlaceCode>(
              point: _latLng(position.center),
              radius: 14,
              color: palette.sea.withValues(alpha: 0),
              hitValue: code,
            ),
            CircleMarker<PlaceCode>(
              point: _latLng(position.center),
              radius: selected == Some(code) ? 7 : 3.5,
              color: colors[code] ?? palette.land,
              borderColor: selected == Some(code)
                  ? palette.outline
                  : palette.border,
              borderStrokeWidth: selected == Some(code) ? 2 : 1,
            ),
          ],
      ],
      [outline, colors, selected, palette],
    );

    final home = start.flatMap(
      (c) => Option.fromNullable(outline.positions[c]),
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        final zoom = constraints.maxWidth < 600 ? 1.4 : 2.0;
        return ColoredBox(
          color: palette.sea,
          child: Stack(
            children: [
              Semantics(
                label: context.l10n.mapSemanticLabel,
                container: true,
                child: ExcludeSemantics(
                  child: MouseRegion(
                    onHover: (event) => hovered.value = hit().map(
                      (code) => (code, event.localPosition),
                    ),
                    onExit: (_) => hovered.value = const None(),
                    child: FlutterMap(
                      mapController: controller,
                      options: MapOptions(
                        initialCameraFit: CameraFit.coordinates(
                          coordinates: [
                            home.match(
                              () => const LatLng(20, 20),
                              (position) => _latLng(position.center),
                            ),
                          ],
                          padding: covered,
                          minZoom: zoom,
                          maxZoom: zoom,
                        ),
                        minZoom: _minZoom,
                        maxZoom: _maxZoom,
                        backgroundColor: palette.sea.withValues(alpha: 0),
                        cameraConstraint: const _StayOnGlobe(),
                        interactionOptions: const InteractionOptions(
                          flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
                        ),
                        onMapReady: () => ready.value = true,
                        onPointerDown: (_, _) => camera.stop(),
                        onTap: (_, _) => onSelected(hit()),
                      ),
                      children: [
                        // New colours fade in over the old ones.
                        AnimatedSwitcher(
                          duration: reduceMotion
                              ? Duration.zero
                              : const Duration(milliseconds: 350),
                          switchOutCurve: const Threshold(0),
                          child: PolygonLayer<PlaceCode>(
                            key: ObjectKey(land),
                            polygons: land,
                            hitNotifier: shapeHit,
                          ),
                        ),
                        CircleLayer<PlaceCode>(
                          circles: dots,
                          hitNotifier: dotHit,
                        ),
                        IgnorePointer(
                          child: PolygonLayer<PlaceCode>(polygons: highlighted),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (hovered.value case Some(value: (final code, final point)))
                _HoverName(
                  name: context.placeNames.nameOf(code),
                  point: point,
                  size: constraints.biggest,
                ),
              PositionedDirectional(
                end: 16,
                top: MediaQuery.paddingOf(context).top + 80,
                child: Column(
                  spacing: context.spacing.sm,
                  children: [
                    GlassIconButton(
                      icon: AppIcons.add,
                      label: context.l10n.mapZoomIn,
                      onPressed: () => camera.zoomBy(1),
                    ),
                    GlassIconButton(
                      icon: AppIcons.remove,
                      label: context.l10n.mapZoomOut,
                      onPressed: () => camera.zoomBy(-1),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  static Iterable<Polygon<PlaceCode>> _polygons(
    OutlineShape shape, {
    required Color line,
    required double width,
    Color? fill,
  }) => [
    for (final polygon in shape.polygons)
      Polygon<PlaceCode>(
        points: polygon.border.map(_latLng).toList(),
        holePointsList: [
          for (final hole in polygon.holes) hole.map(_latLng).toList(),
        ],
        hitValue: shape.place.toNullable(),
        color: fill,
        borderColor: line,
        borderStrokeWidth: width,
      ),
  ];
}

/// Keeps the middle of the screen on the globe. The sea goes on around the
/// map, so a gap above or below it does not show.
class _StayOnGlobe extends CameraConstraint {
  const new();

  static const double _maxLatitude = 80;

  @override
  MapCamera constrain(MapCamera camera) {
    final center = camera.center;
    final latitude = center.latitude.clamp(-_maxLatitude, _maxLatitude);
    return latitude == center.latitude
        ? camera
        : camera.withPosition(center: LatLng(latitude, center.longitude));
  }
}

LatLng _latLng(GeoPoint point) => LatLng(point.lat, point.lng);

/// Name of the place under the mouse.
class _HoverName extends StatelessWidget {
  const new({required this.name, required this.point, required this.size});

  final String name;
  final Offset point;
  final Size size;

  @override
  Widget build(BuildContext context) => Positioned(
    // On the side of the pointer that has room.
    left: point.dx < size.width / 2 ? point.dx + 14 : null,
    right: point.dx < size.width / 2 ? null : size.width - point.dx + 14,
    top: point.dy + 14,
    child: IgnorePointer(
      child: Material(
        color: context.colorScheme.inverseSurface,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.spacing.sm,
            vertical: context.spacing.xs,
          ),
          child: Text(
            name,
            style: context.textTheme.labelLarge?.copyWith(
              color: context.colorScheme.onInverseSurface,
            ),
          ),
        ),
      ),
    ),
  );
}

/// Moves of the camera that take a moment, unless motion is unwanted.
class _CameraMoves {
  new(this._map, this._animation, this._path, {required this.reduceMotion});

  final MapController _map;
  final AnimationController _animation;
  final ObjectRef<(MapCamera, MapCamera)?> _path;
  final bool reduceMotion;

  void moveTo(MapCamera target) {
    if (reduceMotion) {
      _map.move(target.center, target.zoom);
      return;
    }
    _path.value = (_map.camera, target);
    _animation.forward(from: 0);
  }

  void zoomBy(double levels) => moveTo(
    _map.camera.withPosition(
      zoom: (_map.camera.zoom + levels).clamp(
        WorldMap._minZoom,
        WorldMap._maxZoom,
      ),
    ),
  );

  void stop() => _animation.stop();

  void tick() {
    if (_path.value case (final from, final to)) {
      final t = Curves.easeInOutCubic.transform(_animation.value);
      double mix(double a, double b) => a + (b - a) * t;
      // Screen positions, not degrees, so the path is straight on the map.
      final a = from.projectAtZoom(from.center, 0);
      final b = to.projectAtZoom(to.center, 0);
      _map.move(
        from.unprojectAtZoom(Offset(mix(a.dx, b.dx), mix(a.dy, b.dy)), 0),
        min(max(mix(from.zoom, to.zoom), WorldMap._minZoom), WorldMap._maxZoom),
      );
    }
  }
}

_CameraMoves _useCameraMoves(
  MapController controller, {
  required bool reduceMotion,
}) {
  final animation = useAnimationController(
    duration: const Duration(milliseconds: 700),
  );
  final path = useRef<(MapCamera, MapCamera)?>(null);
  final moves = _CameraMoves(
    controller,
    animation,
    path,
    reduceMotion: reduceMotion,
  );
  useEffect(() {
    animation.addListener(moves.tick);
    return () => animation.removeListener(moves.tick);
  }, [animation, controller]);
  return moves;
}
