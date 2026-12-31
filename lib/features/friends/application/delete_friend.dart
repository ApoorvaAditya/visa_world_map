import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/friends/application/change_friends.dart';
import 'package:visa_world_map/features/friends/domain/entities/friends.dart';
import 'package:visa_world_map/features/friends/domain/failures/friends_failure.dart';
import 'package:visa_world_map/features/friends/domain/repositories/i_friends_repository.dart';

/// Removes a friend and saves the rest.
@injectable
class DeleteFriend implements UseCase<FriendsFailure, Friends, UniqueId> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final IFriendsRepository _repository;

  @override
  Future<Either<FriendsFailure, Friends>> call(UniqueId params) =>
      changeFriends(_repository, (friends) => friends.without(params));
}
