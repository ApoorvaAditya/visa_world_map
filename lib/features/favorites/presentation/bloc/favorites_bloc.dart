import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/favorites/application/get_favorites.dart';
import 'package:visa_world_map/features/favorites/application/toggle_favorite.dart';
import 'package:visa_world_map/features/favorites/domain/entities/favorites.dart';
import 'package:visa_world_map/features/favorites/domain/failures/favorites_failure.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';

part 'favorites_bloc.freezed.dart';
part 'favorites_event.dart';
part 'favorites_state.dart';

/// The favorite countries, provided above the router because both the
/// countries tab and the country page use them.
///
/// Once loaded it is always [FavoritesReady]: a failure keeps the last good
/// (or no) favorites and exposes the failure for the UI to report.
@injectable
class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  /// Creates the bloc. Dispatch [FavoritesEvent.started] to load.
  new(this._getFavorites, this._toggleFavorite)
    : super(const FavoritesState.initial()) {
    on<FavoritesEvent>(_onEvent, transformer: sequential());
  }

  final GetFavorites _getFavorites;
  final ToggleFavorite _toggleFavorite;

  Future<void> _onEvent(FavoritesEvent event, Emitter<FavoritesState> emit) =>
      switch (event) {
        FavoritesStarted() => _onStarted(emit),
        FavoritesToggled(:final code) => _onToggled(code, emit),
      };

  Future<void> _onStarted(Emitter<FavoritesState> emit) async {
    final previous = state.inEffect;
    emit(
      (await _getFavorites(const NoParams())).match(
        (failure) => FavoritesState.ready(previous, failure: Some(failure)),
        FavoritesState.ready,
      ),
    );
  }

  Future<void> _onToggled(PlaceCode code, Emitter<FavoritesState> emit) async {
    final previous = state.inEffect;
    // At once, without waiting for storage. This also clears an earlier
    // failure, so that the same one is reported again.
    emit(FavoritesState.ready(previous.toggled(code)));
    emit(
      (await _toggleFavorite(code)).match(
        (failure) => FavoritesState.ready(previous, failure: Some(failure)),
        FavoritesState.ready,
      ),
    );
  }
}
