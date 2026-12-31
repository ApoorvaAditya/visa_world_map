import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';

part 'favorites.freezed.dart';

/// The countries the user likes, each at most once.
@freezed
abstract class Favorites with _$Favorites {
  /// Creates the favorites from [places].
  const factory(ISet<PlaceCode> places) = _Favorites;

  const new _();

  /// No favorite yet.
  static const Favorites none = Favorites(ISetConst(<PlaceCode>{}));

  /// Whether [code] is a favorite.
  bool contains(PlaceCode code) => places.contains(code);

  /// These favorites with [code] added, or without it if it was one.
  Favorites toggled(PlaceCode code) =>
      Favorites(contains(code) ? places.remove(code) : places.add(code));
}
