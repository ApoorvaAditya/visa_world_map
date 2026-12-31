import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/friends/application/change_friends.dart';
import 'package:visa_world_map/features/friends/domain/entities/friend.dart';
import 'package:visa_world_map/features/friends/domain/entities/friends.dart';
import 'package:visa_world_map/features/friends/domain/failures/friends_failure.dart';
import 'package:visa_world_map/features/friends/domain/repositories/i_friends_repository.dart';
import 'package:visa_world_map/features/friends/domain/value_objects/friend_name.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';

part 'add_friend.freezed.dart';

/// Who to add, and what they hold.
@freezed
abstract class AddFriendParams with _$AddFriendParams {
  /// Creates the parameters.
  const factory({
    required FriendName name,
    required NonEmptyList<TravelDocument> documents,
  }) = _AddFriendParams;
}

/// The friends after somebody was added, and which of them that is.
typedef AddedFriend = ({Friends friends, UniqueId id});

/// Adds a friend and saves them. A friend of the same name gets the new
/// documents instead.
@injectable
class AddFriend
    implements UseCase<FriendsFailure, AddedFriend, AddFriendParams> {
  /// Creates the use case.
  const new(this._repository, this._ids);

  final IFriendsRepository _repository;
  final IdGenerator _ids;

  @override
  Future<Either<FriendsFailure, AddedFriend>> call(
    AddFriendParams params,
  ) async {
    final friend = Friend(
      id: _ids.next(),
      name: params.name,
      documents: params.documents,
    );
    return (await changeFriends(
      _repository,
      (friends) => friends.adding(friend),
    )).map(
      (friends) => (
        friends: friends,
        id: friends.named(params.name).match(() => friend.id, (f) => f.id),
      ),
    );
  }
}
