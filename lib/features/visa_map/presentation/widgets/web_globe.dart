import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/world_outline.dart';
import 'package:visa_world_map/features/visa_map/domain/services/place_at.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/globe_aim.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/globe_frame.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/globe_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/globe_zoom_buttons.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/map_colors.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// A globe for platforms without Apple's: MapLibre in a web page that ships
/// with the app.
class WebGlobe extends HookWidget {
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
    // ignore: close_sinks (the hook closes it)
    final messages = useStreamController<String>();
    final page = useState(const GlobePage.loading());
    final load = page.value.listening;
    final isShown = page.value.isInSight;
    final names = context.placeNames;
    final animate = !MediaQuery.disableAnimationsOf(context);
    void send(String type, Map<String, Object?> body) =>
        messages.add(jsonEncode({'type': type, ...body}));

    useEffect(() {
      if (load.isSome()) send('shapes', _geoJson(outline, names));
      return null;
    }, [load, outline, names]);
    useEffect(() {
      if (load.isSome()) {
        send('colors', {
          'lit': {
            for (final MapEntry(key: code, value: color) in lit.entries)
              code.value: {
                'fill': _css(color, MapColors.litOpacity),
                'line': _css(color, 0.8),
              },
          },
        });
      }
      return null;
    }, [load, lit]);
    useEffect(() {
      if (load.isSome()) {
        send('select', {'code': selected.toNullable()?.value});
      }
      return null;
    }, [load, selected]);
    final padding = {
      'left': covered.left,
      'right': covered.right,
      'top': covered.top,
      'bottom': covered.bottom,
    };
    useValueChanged<EdgeInsets, void>(covered, (_, _) {
      if (load.isSome()) send('pad', {'padding': padding});
    });
    useEffect(() {
      if (load.isSome()) {
        send('turn', {
          'lat': aim.center.lat,
          'lng': aim.center.lng,
          'span': aim.span.toNullable(),
          'animate': animate && isShown,
          'padding': padding,
        });
      }
      return null;
    }, [load, aim]);

    void onMessage(String text) {
      switch (decodeJsonObject(text).toNullable()) {
        case {'type': 'ready'}:
          page.value = page.value.ready();
        case {'type': 'shown'}:
          page.value = page.value.shown();
        case {'type': 'failed'}:
          page.value = page.value.failedToShow();
        case {'type': 'space'}:
          onSelected(const None());
        case {
          'type': 'tap',
          'lat': final num lat,
          'lng': final num lng,
          'reach': final num reach,
        }:
          onSelected(
            placeAt(outline, (
              lat: lat.toDouble(),
              lng: lng.toDouble(),
            ), reach: reach.toDouble()),
          );
        case _:
      }
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        ExcludeSemantics(
          child: GlobeFrame(messages: messages.stream, onMessage: onMessage),
        ),
        // The globe is bare until its shapes are there.
        IgnorePointer(
          child: AnimatedOpacity(
            opacity: isShown ? 0 : 1,
            duration: animate
                ? const Duration(milliseconds: 500)
                : Duration.zero,
            child: ColoredBox(
              color: MapColors.space,
              child: switch (page.value) {
                GlobePageFailed() => Padding(
                  padding: covered + EdgeInsets.all(context.spacing.xl),
                  child: Center(
                    child: Text(
                      context.l10n.globeUnavailable,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
                GlobePageLoading() || GlobePageRunning() => null,
              },
            ),
          ),
        ),
        if (covered.horizontal > 0)
          GlobeZoomButtons(onZoom: (times) => send('zoom', {'times': times})),
      ],
    );
  }

  static String _css(Color color, double opacity) {
    int channel(double value) => (value * 255).round();
    return 'rgba(${channel(color.r)}, ${channel(color.g)}, '
        '${channel(color.b)}, $opacity)';
  }

  static Map<String, Object?> _geoJson(WorldOutline outline, PlaceNames names) {
    List<double> position(GeoPoint point) => [point.lng, point.lat];
    Map<String, Object?> properties(PlaceCode code) => {
      'code': code.value,
      'name': names.nameOf(code),
    };
    Map<String, Object?> collection(List<Object?> features) => {
      'type': 'FeatureCollection',
      'features': features,
    };
    return {
      'shapes': collection([
        for (final shape in outline.shapes)
          {
            'type': 'Feature',
            'properties': shape.place.match(
              () => const {'code': ''},
              properties,
            ),
            'geometry': {
              'type': 'MultiPolygon',
              'coordinates': [
                for (final polygon in shape.polygons)
                  [
                    for (final ring in [polygon.border, ...polygon.holes])
                      ring.map(position).toList(),
                  ],
              ],
            },
          },
      ]),
      'dots': collection([
        for (final MapEntry(key: code, value: place)
            in outline.positions.entries)
          if (place.isDot)
            {
              'type': 'Feature',
              'properties': properties(code),
              'geometry': {
                'type': 'Point',
                'coordinates': position(place.center),
              },
            },
      ]),
    };
  }
}
