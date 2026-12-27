import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';

part 'world_outline.freezed.dart';

/// A point on the globe, in degrees.
typedef GeoPoint = ({double lat, double lng});

/// One piece of land.
@freezed
abstract class OutlinePolygon with _$OutlinePolygon {
  /// Creates a polygon from its border and the [holes] in it.
  const factory({
    required List<GeoPoint> border,
    required List<List<GeoPoint>> holes,
  }) = _OutlinePolygon;
}

/// The land of a place. Several shapes may belong to one place.
@freezed
abstract class OutlineShape with _$OutlineShape {
  /// Creates a shape. [place] is `None` for land that belongs to nobody the
  /// app knows.
  const factory({
    required Option<PlaceCode> place,
    required List<OutlinePolygon> polygons,
  }) = _OutlineShape;
}

/// Where to find a place on the map.
@freezed
abstract class PlacePosition with _$PlacePosition {
  /// Creates a position.
  const factory({
    /// Where a dot or a label goes.
    required GeoPoint center,

    /// Corners of its main landmass.
    required GeoPoint southWest,

    /// Corners of its main landmass.
    required GeoPoint northEast,

    /// Whether it is too small to tap, so it also gets a dot.
    required bool isDot,
  }) = _PlacePosition;
}

/// The shapes of the world map.
@freezed
abstract class WorldOutline with _$WorldOutline {
  /// Creates an outline.
  const factory({
    required List<OutlineShape> shapes,
    required Map<PlaceCode, PlacePosition> positions,
  }) = _WorldOutline;
}
