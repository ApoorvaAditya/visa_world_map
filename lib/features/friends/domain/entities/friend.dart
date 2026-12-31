import 'package:app_core/app_core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/friends/domain/value_objects/friend_name.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';

part 'friend.freezed.dart';

/// Somebody whose documents you compare with yours.
@freezed
abstract class Friend with _$Friend {
  /// Creates the friend.
  const factory({
    required UniqueId id,
    required FriendName name,
    required NonEmptyList<TravelDocument> documents,
  }) = _Friend;
}
