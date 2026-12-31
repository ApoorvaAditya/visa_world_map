import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/friends/domain/entities/friends.dart';
import 'package:visa_world_map/features/friends/domain/failures/friends_failure.dart';
import 'package:visa_world_map/features/friends/domain/repositories/i_friends_repository.dart';

/// Reads the friends, applies [change] and saves the result.
///
/// Corrupted stored friends are replaced (starting from [Friends.none]) rather
/// than blocking every future change; storage failures are returned, so that
/// what is saved is never overwritten unread.
Future<Either<FriendsFailure, Friends>> changeFriends(
  IFriendsRepository repository,
  Friends Function(Friends friends) change,
) => TaskEither<FriendsFailure, Friends>(repository.getFriends)
    .orElse<FriendsFailure>(
      (failure) => switch (failure) {
        FriendsCorruptedDataFailure() =>
          TaskEither<FriendsFailure, Friends>.right(Friends.none),
        FriendsStorageFailure() => TaskEither<FriendsFailure, Friends>.left(
          failure,
        ),
      },
    )
    .map(change)
    .flatMap(
      (updated) => TaskEither<FriendsFailure, Unit>(
        () => repository.saveFriends(updated),
      ).map((_) => updated),
    )
    .run();
