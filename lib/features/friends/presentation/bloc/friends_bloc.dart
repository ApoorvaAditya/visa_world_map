import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/friends/application/add_friend.dart';
import 'package:visa_world_map/features/friends/application/delete_friend.dart';
import 'package:visa_world_map/features/friends/application/get_friends.dart';
import 'package:visa_world_map/features/friends/domain/entities/friends.dart';
import 'package:visa_world_map/features/friends/domain/failures/friends_failure.dart';
import 'package:visa_world_map/features/friends/domain/value_objects/friend_name.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';

part 'friends_bloc.freezed.dart';
part 'friends_event.dart';
part 'friends_state.dart';

/// Your friends, provided above the router: the list, the comparison and the
/// globe use them.
///
/// Once loaded it is always [FriendsReady]: a failure keeps the last good (or
/// no) friends and exposes the failure for the UI to report.
@injectable
class FriendsBloc extends Bloc<FriendsEvent, FriendsState> {
  /// Creates the bloc. Dispatch [FriendsEvent.started] to load.
  new(this._getFriends, this._addFriend, this._deleteFriend)
    : super(const FriendsState.initial()) {
    on<FriendsEvent>(_onEvent, transformer: sequential());
  }

  final GetFriends _getFriends;
  final AddFriend _addFriend;
  final DeleteFriend _deleteFriend;

  Future<void> _onEvent(FriendsEvent event, Emitter<FriendsState> emit) =>
      switch (event) {
        FriendsStarted() => _onStarted(emit),
        FriendsAdded(:final name, :final documents) => _onAdded(
          AddFriendParams(name: name, documents: documents),
          emit,
        ),
        FriendsDeleted(:final id) => _onDeleted(id, emit),
      };

  Future<void> _onStarted(Emitter<FriendsState> emit) async {
    final previous = state.inEffect;
    emit(
      (await _getFriends(const NoParams())).match(
        (failure) => FriendsState.ready(previous, failure: Some(failure)),
        FriendsState.ready,
      ),
    );
  }

  Future<void> _onAdded(
    AddFriendParams params,
    Emitter<FriendsState> emit,
  ) async {
    final previous = state.inEffect;
    // Clears what an earlier event left, so that the same is reported again.
    emit(FriendsState.ready(previous));
    emit(
      (await _addFriend(params)).match(
        (failure) => FriendsState.ready(previous, failure: Some(failure)),
        (added) => FriendsState.ready(added.friends, added: Some(added.id)),
      ),
    );
  }

  Future<void> _onDeleted(UniqueId id, Emitter<FriendsState> emit) async {
    final previous = state.inEffect;
    // At once, without waiting for storage.
    emit(FriendsState.ready(previous.without(id)));
    emit(
      (await _deleteFriend(id)).match(
        (failure) => FriendsState.ready(previous, failure: Some(failure)),
        FriendsState.ready,
      ),
    );
  }
}
