import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/favorites/data/datasources/favorites_local_data_source.dart';
import 'package:visa_world_map/features/favorites/data/models/favorites_model.dart';
import 'package:visa_world_map/features/favorites/domain/entities/favorites.dart';
import 'package:visa_world_map/features/favorites/domain/failures/favorites_failure.dart';
import 'package:visa_world_map/features/favorites/domain/repositories/i_favorites_repository.dart';

/// [IFavoritesRepository] backed by a [FavoritesLocalDataSource]. The data
/// source never throws; this maps its `StorageFailure`s (and stored data that
/// is not valid favorites) to a [FavoritesFailure], logging each.
@LazySingleton(as: IFavoritesRepository)
final class FavoritesRepositoryImpl implements IFavoritesRepository {
  /// Creates the repository.
  new(this._localDataSource, this._logger);

  final FavoritesLocalDataSource _localDataSource;
  final AppLogger _logger;

  @override
  Future<Either<FavoritesFailure, Favorites>> getFavorites() async =>
      (await _localDataSource.getFavorites())
          .mapLeft((failure) {
            _logger.error('Failed to read favorites: $failure');
            return _failureOf(failure);
          })
          .flatMap(
            (model) => model.match<Either<FavoritesFailure, Favorites>>(
              () => right(Favorites.none),
              (model) => model.toDomain().toEither(() {
                // Not the content: what the user likes is theirs.
                _logger.warning('Stored favorites are invalid');
                return const FavoritesFailure.corruptedData();
              }),
            ),
          );

  @override
  Future<Either<FavoritesFailure, Unit>> saveFavorites(
    Favorites favorites,
  ) async =>
      (await _localDataSource.saveFavorites(
        FavoritesModel.fromDomain(favorites),
      )).mapLeft((failure) {
        _logger.error('Failed to save favorites: $failure');
        return _failureOf(failure);
      });

  static FavoritesFailure _failureOf(StorageFailure failure) =>
      switch (failure) {
        StorageUnavailable() => const FavoritesFailure.storage(),
        StorageCorrupted() => const FavoritesFailure.corruptedData(),
      };
}
