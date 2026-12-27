import 'dart:math';

import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/world_outline.dart';

part 'globe_aim.freezed.dart';

/// What the globe shows in its middle.
///
/// Every aim is a new wish, also one for the same place: whoever opens a
/// country again wants to see it again. So two aims are never equal.
@Freezed(equal: false)
abstract class GlobeAim with _$GlobeAim {
  /// Creates an aim.
  const factory({
    required GeoPoint center,

    /// How many degrees fit; `None` for the whole globe.
    required Option<double> span,
  }) = _GlobeAim;

  /// The whole globe, with [place] in front.
  factory whole(WorldOutline outline, Option<PlaceCode> place) => GlobeAim(
    center: place
        .flatMap((code) => Option.fromNullable(outline.positions[code]))
        .match(
          () => (lat: 20, lng: 20),
          // Close to a pole, the globe would show mostly ice.
          (position) => (
            lat: position.center.lat.clamp(-_maxTilt, _maxTilt),
            lng: position.center.lng,
          ),
        ),
    span: const None(),
  );

  /// One place with some of its neighbours.
  factory place(PlacePosition position) {
    final PlacePosition(:center, :southWest, :northEast) = position;
    return GlobeAim(
      center: center,
      span: Some(
        max(
          max(
            northEast.lat - southWest.lat,
            (northEast.lng - southWest.lng) * cos(center.lat * pi / 180),
          ),
          _minSpan,
        ),
      ),
    );
  }

  static const double _maxTilt = 35;
  static const double _minSpan = 8;
}
