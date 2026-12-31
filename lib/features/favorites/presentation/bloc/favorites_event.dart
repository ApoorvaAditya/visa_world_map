part of 'favorites_bloc.dart';

/// Inputs to [FavoritesBloc].
@freezed
sealed class FavoritesEvent with _$FavoritesEvent {
  /// Load the saved favorites.
  const factory started() = FavoritesStarted;

  /// The user added the country with [code], or took it out.
  const factory toggled(PlaceCode code) = FavoritesToggled;
}
