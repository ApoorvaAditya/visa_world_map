// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'friends_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FriendsModel _$FriendsModelFromJson(Map<String, dynamic> json) =>
    _FriendsModel(
      friends: (json['friends'] as List<dynamic>)
          .map((e) => FriendModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FriendsModelToJson(_FriendsModel instance) =>
    <String, dynamic>{'friends': instance.friends};

_FriendModel _$FriendModelFromJson(Map<String, dynamic> json) => _FriendModel(
  id: json['id'] as String,
  name: json['name'] as String,
  documents: TravelDocumentsModel.fromJson(
    json['documents'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$FriendModelToJson(_FriendModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'documents': instance.documents,
    };
