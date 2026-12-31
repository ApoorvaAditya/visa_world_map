part of 'favorites_bloc.dart';

/// State of [FavoritesBloc].
@freezed
sealed class FavoritesState with _$FavoritesState {
  const new _();

  /// Favorites have not been loaded yet.
  const factory initial() = FavoritesInitial;

  /// The [favorites] in effect. [failure] holds the last failed operation,
  /// if any, for the UI to report.
  const factory ready(
    Favorites favorites, {
    @Default(None()) Option<FavoritesFailure> failure,
  }) = FavoritesReady;

  /// The favorites to show: none until loaded.
  Favorites get inEffect => switch (this) {
    FavoritesInitial() => Favorites.none,
    FavoritesReady(:final favorites) => favorites,
  };
}
