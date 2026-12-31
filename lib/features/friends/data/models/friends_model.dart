import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/friends/domain/entities/friend.dart';
import 'package:visa_world_map/features/friends/domain/entities/friends.dart';
import 'package:visa_world_map/features/friends/domain/value_objects/friend_name.dart';
import 'package:visa_world_map/features/travel_documents/data/models/travel_document_model.dart';

part 'friends_model.freezed.dart';
part 'friends_model.g.dart';

/// Storage representation of [Friends]. Raw and unvalidated.
@freezed
abstract class FriendsModel with _$FriendsModel {
  /// Creates a model from raw entries.
  const factory({required List<FriendModel> friends}) = _FriendsModel;

  const new _();

  /// Builds a model from domain [friends]. Cannot fail.
  factory fromDomain(Friends friends) => FriendsModel(
    friends: [for (final friend in friends.all) FriendModel.fromDomain(friend)],
  );

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$FriendsModelFromJson(json);

  /// Validates the raw data. `None` when any friend is invalid, or two share
  /// a name or an id.
  Option<Friends> toDomain() => Option.traverseList(
    friends,
    (model) => model.toDomain(),
  ).flatMap(Friends.fromList);
}

/// Storage representation of a [Friend].
@freezed
abstract class FriendModel with _$FriendModel {
  /// Creates a model from raw fields.
  const factory({
    required String id,
    required String name,
    required TravelDocumentsModel documents,
  }) = _FriendModel;

  const new _();

  /// Builds a model from a domain [friend]. Cannot fail.
  factory fromDomain(Friend friend) => FriendModel(
    id: friend.id.value,
    name: friend.name.value,
    documents: TravelDocumentsModel.fromDomain(friend.documents.items.toList()),
  );

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$FriendModelFromJson(json);

  /// Validates the raw data. `None` when any field is invalid.
  Option<Friend> toDomain() => Option.Do(($) {
    final id = $(UniqueId.create(this.id).toOption());
    final name = $(FriendName.create(this.name).toOption());
    final documents = $(
      this.documents.toDomain().flatMap(NonEmptyList.fromList),
    );
    return Friend(id: id, name: name, documents: documents);
  });
}
