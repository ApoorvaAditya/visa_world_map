import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/favorites/domain/entities/favorites.dart';
import 'package:visa_world_map/features/favorites/domain/failures/favorites_failure.dart';
import 'package:visa_world_map/features/favorites/domain/repositories/i_favorites_repository.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';

/// Adds a country to the favorites, or takes it out if it is one, and saves
/// the result.
///
/// Corrupted stored favorites are replaced (starting from [Favorites.none])
/// rather than blocking every future change; storage failures are returned,
/// so that what is saved is never overwritten unread.
@injectable
class ToggleFavorite
    implements UseCase<FavoritesFailure, Favorites, PlaceCode> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final IFavoritesRepository _repository;

  @override
  Future<Either<FavoritesFailure, Favorites>> call(PlaceCode params) =>
      TaskEither<FavoritesFailure, Favorites>(_repository.getFavorites)
          .orElse<FavoritesFailure>(
            (failure) => switch (failure) {
              FavoritesCorruptedDataFailure() =>
                TaskEither<FavoritesFailure, Favorites>.right(Favorites.none),
              FavoritesStorageFailure() =>
                TaskEither<FavoritesFailure, Favorites>.left(failure),
            },
          )
          .map((favorites) => favorites.toggled(params))
          .flatMap(
            (updated) => TaskEither<FavoritesFailure, Unit>(
              () => _repository.saveFavorites(updated),
            ).map((_) => updated),
          )
          .run();
}
