import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/visa_map/data/models/wire.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/world_outline.dart';

part 'world_model.freezed.dart';
part 'world_model.g.dart';

/// `assets/map/world.json`, written by `tool/data/build_map.py`. Raw and
/// unvalidated.
@freezed
abstract class WorldModel with _$WorldModel {
  /// Creates a model from raw fields.
  const factory({
    required List<ShapeModel> shapes,
    required Map<String, PositionModel> places,
  }) = _WorldModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$WorldModelFromJson(json);

  /// Validates the raw data. `None` when anything is invalid.
  Option<WorldOutline> toDomain() => Option.Do(
    ($) => WorldOutline(
      shapes: $(Option.traverseList(shapes, (model) => model.toDomain())).lock,
      positions: {
        for (final MapEntry(key: code, value: model) in places.entries)
          $(PlaceCode.create(code).toOption()): $(model.toDomain()),
      }.lock,
    ),
  );
}

/// One entry of `shapes`. Raw and unvalidated.
///
/// A ring is a flat list of longitudes and latitudes in hundredths of a
/// degree. The first pair is absolute, each next one relative to the pair
/// before it.
@freezed
abstract class ShapeModel with _$ShapeModel {
  /// Creates a model from raw fields.
  const factory({required List<List<List<int>>> polygons, String? code}) =
      _ShapeModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$ShapeModelFromJson(json);

  /// Validates the raw data.
  Option<OutlineShape> toDomain() =>
      optionalFromWire(code, (raw) => PlaceCode.create(raw).toOption()).map2(
        Option.traverseList(polygons, _polygon),
        (place, polygons) =>
            OutlineShape(place: place, polygons: polygons.lock),
      );

  static Option<OutlinePolygon> _polygon(List<List<int>> rings) =>
      switch (rings) {
        [final border, ...final holes] => _ring(border).map2(
          Option.traverseList(holes, _ring),
          (border, holes) => OutlinePolygon(
            border: border.lock,
            holes: [for (final hole in holes) hole.lock].lock,
          ),
        ),
        _ => const None(),
      };

  static Option<List<GeoPoint>> _ring(List<int> deltas) {
    // Three points at least, or it encloses nothing.
    if (deltas.length < 6 || deltas.length.isOdd) return const None();
    var lng = 0;
    var lat = 0;
    return Some([
      for (var i = 0; i < deltas.length; i += 2)
        (lng: (lng += deltas[i]) / 100, lat: (lat += deltas[i + 1]) / 100),
    ]).filter((points) => points.every(_isOnEarth));
  }
}

/// One entry of `places`. Raw and unvalidated.
@freezed
abstract class PositionModel with _$PositionModel {
  /// Creates a model from raw fields.
  const factory({
    required List<double> center,
    required List<double> bounds,
    required bool dot,
  }) = _PositionModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$PositionModelFromJson(json);

  /// Validates the raw data.
  Option<PlacePosition> toDomain() => switch ((center, bounds)) {
    ([final lat, final lng], [final w, final s, final e, final n])
        when w <= e &&
            s <= n &&
            [
              (lat: lat, lng: lng),
              (lat: s, lng: w),
              (lat: n, lng: e),
            ].every(_isOnEarth) =>
      Some(
        PlacePosition(
          center: (lat: lat, lng: lng),
          southWest: (lat: s, lng: w),
          northEast: (lat: n, lng: e),
          isDot: dot,
        ),
      ),
    _ => const None(),
  };
}

bool _isOnEarth(GeoPoint point) =>
    point.lat.abs() <= 90 && point.lng.abs() <= 180;
