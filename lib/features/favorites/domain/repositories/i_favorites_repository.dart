import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:visa_world_map/features/favorites/domain/entities/favorites.dart';
import 'package:visa_world_map/features/favorites/domain/failures/favorites_failure.dart';

/// Persistence contract for [Favorites]. Never throws.
abstract interface class IFavoritesRepository {
  /// The saved favorites, or [Favorites.none] when nothing is saved.
  @useResult
  Future<Either<FavoritesFailure, Favorites>> getFavorites();

  /// Persists [favorites].
  @useResult
  Future<Either<FavoritesFailure, Unit>> saveFavorites(Favorites favorites);
}
