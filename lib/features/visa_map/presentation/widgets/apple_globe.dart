import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/world_outline.dart';
import 'package:visa_world_map/features/visa_map/domain/services/place_at.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/globe_aim.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/globe_zoom_buttons.dart';
import 'package:visa_world_map/theme/map_colors.dart';
import 'package:world_globe/world_globe.dart';

/// Makes Apple's globe name places in [language] from the next start of the
/// app, or in the system's languages again for `None`: MapKit reads the app's
/// languages only when it starts. Elsewhere there are no names to change.
Future<Unit> nameGlobePlacesIn(Option<Locale> language) async {
  if (kIsWeb ||
      !const {
        TargetPlatform.iOS,
        TargetPlatform.macOS,
      }.contains(defaultTargetPlatform)) {
    return unit;
  }
  // A platform that does not take it keeps the names it has: nothing to do.
  final _ = await GlobeLabels.follow(
    language.map((locale) => locale.languageCode).toNullable(),
  );
  return unit;
}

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

  // not-a-token: how many metres one degree of latitude is.
  static const double _metresPerDegree = 111000;

  /// Far enough to see the whole globe. It stops earlier where the colours
  /// would get blurred.
  // not-a-token: a camera distance in metres, not something drawn.
  static const double _farthest = 32000000;

  /// How far the dot of a small place reaches, in metres.
  // not-a-token: a distance on the ground in metres.
  static const double _dotRadius = 24000;

  /// No farther for a country, unless it needs the room.
  // not-a-token: a camera distance in metres.
  static const double _neighbours = 18000000;

  /// Closer, the simplified outlines would miss Apple's coastlines.
  // not-a-token: a camera distance in metres.
  static const double _closest = 1200000;

  /// The coast of Antarctica. Farther south, MapKit shows only ice, or it goes
  /// somewhere else.
  // not-a-token: a latitude in degrees.
  static const double _southernmost = -67;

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
    final isAnimated = !MediaQuery.disableAnimationsOf(context);
    final controller = useRef<Option<WorldGlobeController>>(const None());
    final dots = useMemoized(
      () => [
        for (final MapEntry(key: code, value: position)
            in outline.positions.entries)
          if (position.isDot) (code: code, center: position.center),
      ],
      [outline],
    );
    final land = useMemoized(
      () => GlobeLand(
        shapes: [
          for (final shape in outline.shapes)
            [
              for (final OutlinePolygon(:border, :holes) in shape.polygons)
                [border.unlockView, for (final hole in holes) hole.unlockView],
            ],
        ],
        dots: [for (final dot in dots) dot.center],
        dotRadius: _dotRadius,
      ),
      [outline],
    );
    final looks = useMemoized(
      () => [
        for (final shape in outline.shapes) _shapeLook(shape.place),
        for (final dot in dots) _dotLook(dot.code),
      ],
      [outline, lit, selected],
    );

    final camera = (
      center: (lat: max(aim.center.lat, _southernmost), lng: aim.center.lng),
      distance: aim.span.match(
        () => _farthest,
        (span) =>
            (span * _metresPerDegree * 5.5).clamp(_closest * 2, _neighbours),
      ),
      span: aim.span.getOrElse(() => 0),
    );
    useValueChanged<GlobeAim, void>(
      aim,
      (_, _) => controller.value.map(
        (globe) => globe.move(camera, isAnimated: isAnimated),
      ),
    );
    // MapKit on macOS cannot be told what is covered, and its legal link must
    // stay in sight. There the globe gets only the free part.
    final hasMargins = defaultTargetPlatform == TargetPlatform.iOS;
    return Stack(
      fit: StackFit.expand,
      children: [
        ExcludeSemantics(
          child: Padding(
            padding: hasMargins ? EdgeInsets.zero : covered,
            child: WorldGlobe(
              land: land,
              looks: looks,
              start: camera,
              closest: _closest,
              covered: hasMargins ? covered : EdgeInsets.zero,
              onCreated: (globe) => controller.value = Some(globe),
              onTap: (point, reach) =>
                  placeAt(outline, point, reach: reach).map(onSelected),
            ),
          ),
        ),
        if (covered.horizontal > 0)
          GlobeZoomButtons(
            onZoom: (times) => controller.value.map(
              (globe) => globe.zoom(times, isAnimated: isAnimated),
            ),
          ),
      ],
    );
  }

  GlobeLook _shapeLook(Option<PlaceCode> place) {
    final color = place.map((code) => lit[code]).toNullable();
    final isSelected = selected.isSome() && place == selected;
    return (
      fill: color?.withValues(alpha: MapColors.litOpacity) ?? MapColors.unlit,
      border: isSelected
          ? MapColors.selectedBorder
          : color?.withValues(alpha: MapColors.litBorderOpacity) ??
                MapColors.unlitBorder,
      borderWidth: isSelected
          ? 1.8
          : color == null
          ? 0.5
          : 0.8,
      isOnTop: isSelected,
    );
  }

  GlobeLook _dotLook(PlaceCode place) {
    final color = lit[place] ?? MapColors.unlitBorder;
    final isSelected = selected == Some(place);
    return (
      fill: color,
      border: isSelected ? MapColors.selectedBorder : color,
      borderWidth: 3,
      isOnTop: isSelected,
    );
  }
}
