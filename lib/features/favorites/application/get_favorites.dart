import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/favorites/domain/entities/favorites.dart';
import 'package:visa_world_map/features/favorites/domain/failures/favorites_failure.dart';
import 'package:visa_world_map/features/favorites/domain/repositories/i_favorites_repository.dart';

/// Loads the favorite countries.
@injectable
class GetFavorites implements UseCase<FavoritesFailure, Favorites, NoParams> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final IFavoritesRepository _repository;

  @override
  Future<Either<FavoritesFailure, Favorites>> call(NoParams params) =>
      _repository.getFavorites();
}
