part of 'friends_bloc.dart';

/// State of [FriendsBloc].
@freezed
sealed class FriendsState with _$FriendsState {
  const new _();

  /// Friends have not been loaded yet.
  const factory initial() = FriendsInitial;

  /// The [friends] in effect. [failure] holds the last failed operation, if
  /// any, and [added] who the last event has just added.
  const factory ready(
    Friends friends, {
    @Default(None()) Option<FriendsFailure> failure,
    @Default(None()) Option<UniqueId> added,
  }) = FriendsReady;

  /// The friends to show: none until loaded.
  Friends get inEffect => switch (this) {
    FriendsInitial() => Friends.none,
    FriendsReady(:final friends) => friends,
  };
}
