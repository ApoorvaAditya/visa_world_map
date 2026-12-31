import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:visa_world_map/features/friends/domain/entities/friends.dart';
import 'package:visa_world_map/features/friends/domain/failures/friends_failure.dart';

/// Persistence contract for [Friends]. Never throws.
abstract interface class IFriendsRepository {
  /// The saved friends, or [Friends.none] when nothing is saved.
  @useResult
  Future<Either<FriendsFailure, Friends>> getFriends();

  /// Persists [friends].
  @useResult
  Future<Either<FriendsFailure, Unit>> saveFriends(Friends friends);
}
