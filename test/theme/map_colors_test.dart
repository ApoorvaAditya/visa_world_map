import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/theme/app_theme.dart';
import 'package:visa_world_map/theme/map_colors.dart';
import 'package:visa_world_map/theme/theme_context.dart';

import '../helpers/pump_app.dart';

typedef _Rgb = (double, double, double);
typedef _Matrix = (_Rgb, _Rgb, _Rgb);

const _Matrix _normal = ((1, 0, 0), (0, 1, 0), (0, 0, 1));

// Machado, Oliveira and Fernandes (2009), complete red and green blindness.
const _Matrix _redBlind = (
  (0.152286, 1.052583, -0.204868),
  (0.114503, 0.786281, 0.099216),
  (-0.003882, -0.048116, 1.051998),
);
const _Matrix _greenBlind = (
  (0.367322, 0.860646, -0.227968),
  (0.280085, 0.672501, 0.047413),
  (-0.011820, 0.042940, 0.968881),
);

double _dot(_Rgb a, _Rgb b) => a.$1 * b.$1 + a.$2 * b.$2 + a.$3 * b.$3;

double _linear(double c) =>
    c <= 0.04045 ? c / 12.92 : pow((c + 0.055) / 1.055, 2.4).toDouble();

_Rgb _okLab(Color color, _Matrix vision) {
  final rgb = (_linear(color.r), _linear(color.g), _linear(color.b));
  double seen(_Rgb row) => _dot(row, rgb).clamp(0, 1).toDouble();
  final s = (seen(vision.$1), seen(vision.$2), seen(vision.$3));
  double root(_Rgb row) => pow(_dot(row, s), 1 / 3).toDouble();
  final lms = (
    root((0.4122214708, 0.5363325363, 0.0514459929)),
    root((0.2119034982, 0.6806995451, 0.1073969566)),
    root((0.0883024619, 0.2817188376, 0.6299787005)),
  );
  return (
    _dot((0.2104542553, 0.7936177850, -0.0040720468), lms),
    _dot((1.9779984951, -2.4285922050, 0.4505937099), lms),
    _dot((0.0259040371, 0.7827717662, -0.8086757660), lms),
  );
}

double _difference(Color a, Color b, _Matrix vision) {
  final (l1, a1, b1) = _okLab(a, vision);
  final (l2, a2, b2) = _okLab(b, vision);
  return 100 * sqrt(pow(l1 - l2, 2) + pow(a1 - a2, 2) + pow(b1 - b2, 2));
}

void main() {
  const dark = MapColors.dark;
  const light = MapColors.light;

  List<Color> all(MapColors c) => [
    c.sea,
    c.land,
    c.border,
    c.outline,
    c.home,
    c.noVisa,
    c.covered,
    c.onArrival,
    c.online,
    c.embassy,
    c.restricted,
    c.expiring,
  ];

  for (final (name, colors) in [('dark', dark), ('light', light)]) {
    test(
      'any two $name fills can be neighbours, for colour-blind users too',
      () {
        final fills = [
          colors.land,
          colors.home,
          colors.noVisa,
          colors.covered,
          colors.onArrival,
          colors.online,
          colors.embassy,
          colors.restricted,
        ];
        for (final (i, a) in fills.indexed) {
          for (final b in fills.skip(i + 1)) {
            expect(
              _difference(a, b, _normal),
              greaterThan(19),
              reason: '$a and $b',
            );
            for (final vision in [_redBlind, _greenBlind]) {
              expect(
                _difference(a, b, vision),
                greaterThan(11),
                reason: '$a and $b, colour-blind',
              );
            }
          }
        }
      },
    );
  }

  test('copyWith replaces only the given values', () {
    expect(all(light.copyWith()), all(light));
    expect(light.copyWith(sea: dark.sea).sea, dark.sea);
    expect(light.copyWith(sea: dark.sea).land, light.land);
  });

  test('lerp goes from one set to the other', () {
    expect(all(light.lerp(dark, 0)), all(light));
    expect(all(light.lerp(dark, 1)), all(dark));
    expect(light.lerp(null, 0.5), same(light));
  });

  testWidgets('each theme brings its own set', (tester) async {
    for (final (theme, expected) in [
      (AppTheme.light(), light),
      (AppTheme.dark(), dark),
      (AppTheme.highContrastLight(), light),
      (AppTheme.highContrastDark(), dark),
    ]) {
      late MapColors found;
      await tester.pumpApp(
        Builder(
          builder: (context) {
            found = context.mapColors;
            return const SizedBox.shrink();
          },
        ),
        theme: theme,
      );
      await tester.pumpAndSettle();
      expect(found, same(expected));
    }
  });
}
