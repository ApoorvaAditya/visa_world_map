import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:visa_world_map/features/favorites/data/models/favorites_model.dart';

/// Local storage contract for favorites. Never throws: every problem is a
/// [StorageFailure].
abstract interface class FavoritesLocalDataSource {
  /// The stored favorites, `None` when nothing is stored, or
  /// `StorageFailure.corrupted` when what is stored cannot be understood.
  @useResult
  Future<Either<StorageFailure, Option<FavoritesModel>>> getFavorites();

  /// Stores [model], replacing previous favorites.
  @useResult
  Future<Either<StorageFailure, Unit>> saveFavorites(FavoritesModel model);
}
