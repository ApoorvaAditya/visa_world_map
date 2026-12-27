import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/theme/map_colors.dart';

typedef _Rgb = (double, double, double);
typedef _Matrix = (_Rgb, _Rgb, _Rgb);

const _Matrix _normal = ((1, 0, 0), (0, 1, 0), (0, 0, 1));

// Machado, Oliveira and Fernandes (2009), complete red, green and blue
// blindness.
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

const _Matrix _blueBlind = (
  (1.255528, -0.076749, -0.178779),
  (-0.078411, 0.930809, 0.147602),
  (0.004733, 0.691367, 0.303900),
);

double _dot(_Rgb a, _Rgb b) => a.$1 * b.$1 + a.$2 * b.$2 + a.$3 * b.$3;

double _linear(double c) =>
    c <= 0.04045 ? c / 12.92 : pow((c + 0.055) / 1.055, 2.4).toDouble();

_Rgb _okLab(_Rgb rgb, _Matrix vision) {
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

double _difference(_Rgb a, _Rgb b, _Matrix vision) {
  final (l1, a1, b1) = _okLab(a, vision);
  final (l2, a2, b2) = _okLab(b, vision);
  return 100 * sqrt(pow(l1 - l2, 2) + pow(a1 - a2, 2) + pow(b1 - b2, 2));
}

/// What the eye gets when [color] covers part of the ground.
_Rgb _over(Color color, double opacity, Color ground) {
  double mix(double a, double b) =>
      _linear(a) * opacity + _linear(b) * (1 - opacity);
  return (
    mix(color.r, ground.r),
    mix(color.g, ground.g),
    mix(color.b, ground.b),
  );
}

void main() {
  // The globe is dark at night and shows forests and deserts by day.
  const grounds = [Color(0xFF10141F), Color(0xFF3C4A30), Color(0xFF8A7A5C)];
  const blind = [_redBlind, _greenBlind, _blueBlind];

  for (final (name, colors, forEveryone, forColourBlind) in [
    ('green to blue', MapColors.greenToBlue, 15, 9),
    // Red and green are its point; the third set is for those who mix them up.
    ('green to red', MapColors.greenToRed, 9.5, 0),
    ('colour-blind', MapColors.colorBlind, 15, 12),
  ]) {
    test('any two $name colours can be neighbours', () {
      for (final ground in grounds) {
        final seen = [
          _over(MapColors.unlit, MapColors.unlit.a, ground),
          for (final lit in [
            MapColors.home,
            colors.noVisa,
            colors.covered,
            colors.onArrival,
            colors.online,
            colors.restricted,
            ?colors.embassy,
          ])
            _over(lit, MapColors.litOpacity, ground),
        ];
        for (final (i, a) in seen.indexed) {
          for (final (j, b) in seen.indexed.skip(i + 1)) {
            final reason = '$i and $j over $ground';
            expect(
              _difference(a, b, _normal),
              greaterThan(forEveryone),
              reason: reason,
            );
            for (final vision in blind) {
              expect(
                _difference(a, b, vision),
                greaterThan(forColourBlind),
                reason: '$reason, colour-blind',
              );
            }
          }
        }
      }
    });
  }

  test('a set changes at once, not in steps', () {
    const from = MapColors.greenToBlue;
    const to = MapColors.greenToRed;
    expect(from.lerp(to, 0.4), same(from));
    expect(from.lerp(to, 0.6), same(to));
    expect(from.lerp(null, 1), same(from));
    expect(from.copyWith(), same(from));
  });
}
