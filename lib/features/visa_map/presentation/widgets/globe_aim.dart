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
///
/// `copyWith` is disabled: it would let callers skip the limits below.
@Freezed(
  equal: false,
  copyWith: false,
  // Its other constructors are not variants to tell apart.
  map: FreezedMapOptions.none,
  when: FreezedWhenOptions.none,
)
abstract class GlobeAim with _$GlobeAim {
  const factory _internal({
    required GeoPoint center,

    /// How many degrees fit; `None` for the whole globe.
    required Option<double> span,
  }) = _GlobeAim;

  /// The whole globe, with the middle of [places] in front. They lie close to
  /// each other: a country, or those of a zone.
  factory whole(WorldOutline outline, Set<PlaceCode> places) {
    final centers = [
      for (final code in places) ?outline.positions[code]?.center,
    ];
    double mean(double Function(GeoPoint center) of) =>
        centers.map(of).reduce((a, b) => a + b) / centers.length;
    return GlobeAim._internal(
      center: centers.isEmpty
          ? (lat: 20, lng: 20)
          : (
              // Close to a pole, the globe would show mostly ice.
              lat: mean((center) => center.lat).clamp(-_maxTilt, _maxTilt),
              lng: mean((center) => center.lng),
            ),
      span: const None(),
    );
  }

  /// One place with some of its neighbours.
  factory place(PlacePosition position) {
    final PlacePosition(:southWest, :northEast) = position;
    // Not where its label goes: for Russia that is near Moscow, and the other
    // half would be out of sight.
    final center = (
      lat: (southWest.lat + northEast.lat) / 2,
      lng: (southWest.lng + northEast.lng) / 2,
    );
    return GlobeAim._internal(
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
