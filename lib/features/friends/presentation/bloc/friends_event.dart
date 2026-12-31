part of 'friends_bloc.dart';

/// Inputs to [FriendsBloc].
@freezed
sealed class FriendsEvent with _$FriendsEvent {
  /// Load the saved friends.
  const factory started() = FriendsStarted;

  /// Add a friend, or give the one of this name new documents.
  const factory added(FriendName name, NonEmptyList<TravelDocument> documents) =
      FriendsAdded;

  /// Remove the friend with [id].
  const factory deleted(UniqueId id) = FriendsDeleted;
}
