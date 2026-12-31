import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/favorites/domain/entities/favorites.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';

part 'favorites_model.freezed.dart';
part 'favorites_model.g.dart';

/// Storage representation of [Favorites]: the three-letter codes of the
/// countries. Raw and unvalidated.
@freezed
abstract class FavoritesModel with _$FavoritesModel {
  /// Creates a model from raw [places].
  const factory({required List<String> places}) = _FavoritesModel;

  const new _();

  /// Builds a model from domain [favorites]. Cannot fail.
  factory fromDomain(Favorites favorites) =>
      FavoritesModel(places: [for (final code in favorites.places) code.value]);

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$FavoritesModelFromJson(json);

  /// Validates the raw data. `None` when any code is invalid.
  Option<Favorites> toDomain() => places.fold(
    const Some(Favorites.none),
    (result, raw) => result.flatMap(
      (favorites) =>
          PlaceCode.create(raw)
              .toOption()
              .map((code) => Favorites(favorites.places.add(code))),
    ),
  );
}
