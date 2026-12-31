import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/friends/domain/entities/friend.dart';
import 'package:visa_world_map/features/friends/domain/value_objects/friend_name.dart';

part 'friends.freezed.dart';

/// Your friends: no two with the same name or id.
///
/// `copyWith` is disabled: it would let callers add a name twice.
@Freezed(copyWith: false)
abstract class Friends with _$Friends {
  const new _();

  const factory _internal(IList<Friend> all) = _Friends;

  /// No friend yet.
  static const Friends none = Friends._internal(IListConst<Friend>([]));

  /// Those of [friends], in order. `None` when two share a name or an id.
  static Option<Friends> fromList(List<Friend> friends) {
    final distinct =
        {for (final friend in friends) friend.id}.length == friends.length &&
        {for (final friend in friends) friend.name.value.toLowerCase()}
                .length ==
            friends.length;
    return distinct ? Some(Friends._internal(friends.lock)) : const None();
  }

  /// The one with [id].
  Option<Friend> withId(UniqueId id) =>
      all.where((friend) => friend.id == id).firstOption;

  /// Those with one of [ids], in the order of [all]. Ids of nobody are left
  /// out.
  IList<Friend> withIds(ISet<UniqueId> ids) =>
      all.where((friend) => ids.contains(friend.id)).toIList();

  /// The one called [name], in any case of letters.
  Option<Friend> named(FriendName name) =>
      all.where((friend) => friend.name.matches(name)).firstOption;

  /// These with [friend]. Somebody with the same name is replaced, in the
  /// same place and under the old id; see [named].
  Friends adding(Friend friend) => named(friend.name).match(
    () => Friends._internal(all.add(friend)),
    (old) => Friends._internal(
      all.replaceFirstWhere(
        (other) => other.id == old.id,
        (_) => friend.copyWith(id: old.id),
      ),
    ),
  );

  /// These without the one with [id].
  Friends without(UniqueId id) =>
      Friends._internal(all.removeWhere((friend) => friend.id == id));
}
