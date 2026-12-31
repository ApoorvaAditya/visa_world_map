import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/favorites/data/datasources/favorites_local_data_source.dart';
import 'package:visa_world_map/features/favorites/data/favorites_data_module.dart';
import 'package:visa_world_map/features/favorites/data/models/favorites_model.dart';

/// [FavoritesLocalDataSource] storing favorites as one JSON document in the
/// favorites feature's [KeyValueStorage].
@LazySingleton(as: FavoritesLocalDataSource)
final class FavoritesLocalDataSourceImpl implements FavoritesLocalDataSource {
  /// Creates the data source on top of the favorites feature's [_storage].
  new(@Named(favoritesStorage) this._storage);

  /// Key of the favorites document.
  static const String key = 'favorite_places';

  final KeyValueStorage _storage;

  @override
  Future<Either<StorageFailure, Option<FavoritesModel>>> getFavorites() async =>
      (await _storage.read(key)).flatMap(
        (stored) => switch (stored) {
          None() => right(const None()),
          Some(value: final raw) =>
            decodeJsonModel(raw, FavoritesModel.fromJson).match(
              () => left(const StorageFailure.corrupted()),
              (model) => right(Some(model)),
            ),
        },
      );

  @override
  Future<Either<StorageFailure, Unit>> saveFavorites(FavoritesModel model) =>
      _storage.write(key, jsonEncode(model.toJson()));
}
