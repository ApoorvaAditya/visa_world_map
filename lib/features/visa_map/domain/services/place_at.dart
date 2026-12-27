import 'dart:math';

import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/world_outline.dart';

/// The place at [point], or `None` for the sea.
///
/// Small places win within [reach] degrees of their centre: they are smaller
/// than a finger.
Option<PlaceCode> placeAt(
  WorldOutline outline,
  GeoPoint point, {
  required double reach,
}) {
  final near = [
    for (final MapEntry(key: code, value: position)
        in outline.positions.entries)
      if (position.isDot)
        if (_distance(position.center, point) case final distance
            when distance <= reach)
          (code, distance),
  ]..sort((a, b) => a.$2.compareTo(b.$2));
  if (near case [(final code, _), ...]) return Some(code);
  for (final shape in outline.shapes) {
    if (shape.place.isSome() &&
        shape.polygons.any(
          (polygon) =>
              _isInside(polygon.border, point) &&
              !polygon.holes.any((hole) => _isInside(hole, point)),
        )) {
      return shape.place;
    }
  }
  return const None();
}

/// In degrees; good enough for the few that a finger covers.
double _distance(GeoPoint a, GeoPoint b) {
  final across = (a.lng - b.lng).abs();
  final lng = min(across, 360 - across) * cos(b.lat * pi / 180);
  final lat = a.lat - b.lat;
  return sqrt(lng * lng + lat * lat);
}

/// Counts how often a line from [point] to the east crosses the [ring].
bool _isInside(List<GeoPoint> ring, GeoPoint point) {
  var inside = false;
  for (var i = 0, j = ring.length - 1; i < ring.length; j = i++) {
    final a = ring[i];
    final b = ring[j];
    if ((a.lat > point.lat) != (b.lat > point.lat) &&
        point.lng <
            (b.lng - a.lng) * (point.lat - a.lat) / (b.lat - a.lat) + a.lng) {
      inside = !inside;
    }
  }
  return inside;
}
