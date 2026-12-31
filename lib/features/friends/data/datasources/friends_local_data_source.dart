import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:visa_world_map/features/friends/data/models/friends_model.dart';

/// Local storage contract for friends. Never throws: every problem is a
/// [StorageFailure].
abstract interface class FriendsLocalDataSource {
  /// The stored friends, `None` when nothing is stored, or
  /// `StorageFailure.corrupted` when what is stored cannot be understood.
  @useResult
  Future<Either<StorageFailure, Option<FriendsModel>>> getFriends();

  /// Stores [model], replacing previous friends.
  @useResult
  Future<Either<StorageFailure, Unit>> saveFriends(FriendsModel model);
}
