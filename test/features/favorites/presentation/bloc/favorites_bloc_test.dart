import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:visa_world_map/features/favorites/application/get_favorites.dart';
import 'package:visa_world_map/features/favorites/application/toggle_favorite.dart';
import 'package:visa_world_map/features/favorites/domain/entities/favorites.dart';
import 'package:visa_world_map/features/favorites/domain/failures/favorites_failure.dart';
import 'package:visa_world_map/features/favorites/presentation/bloc/favorites_bloc.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/map_app.dart';

void main() {
  const storage = FavoritesFailure.storage();
  late MemoryFavoritesRepository repository;

  setUp(() => repository = MemoryFavoritesRepository(favoritesOf(['MEX'])));

  FavoritesBloc build() =>
      FavoritesBloc(GetFavorites(repository), ToggleFavorite(repository));

  test('has none until loaded', () {
    final bloc = build();
    addTearDown(bloc.close);
    expect(bloc.state, const FavoritesState.initial());
    expect(bloc.state.inEffect, Favorites.none);
  });

  blocTest<FavoritesBloc, FavoritesState>(
    'loads and toggles',
    build: build,
    act: (bloc) => bloc
      ..add(const FavoritesEvent.started())
      ..add(FavoritesEvent.toggled(placeOf('NPL'))),
    expect: () => [
      FavoritesState.ready(favoritesOf(['MEX'])),
      FavoritesState.ready(favoritesOf(['MEX', 'NPL'])),
    ],
  );

  blocTest<FavoritesBloc, FavoritesState>(
    'toggles at once, takes it back and reports each failed save',
    setUp: () => repository.saveFailure = const Some(storage),
    build: build,
    seed: () => FavoritesState.ready(favoritesOf(['MEX'])),
    act: (bloc) => bloc
      ..add(FavoritesEvent.toggled(placeOf('NPL')))
      ..add(FavoritesEvent.toggled(placeOf('NPL'))),
    expect: () => [
      for (var i = 0; i < 2; i++) ...[
        FavoritesState.ready(favoritesOf(['MEX', 'NPL'])),
        FavoritesState.ready(
          favoritesOf(['MEX']),
          failure: const Some(storage),
        ),
      ],
    ],
  );

  blocTest<FavoritesBloc, FavoritesState>(
    'a failed load keeps none and reports it',
    build: () {
      final failing = _Unreadable();
      return FavoritesBloc(GetFavorites(failing), ToggleFavorite(failing));
    },
    act: (bloc) => bloc.add(const FavoritesEvent.started()),
    expect: () => [
      const FavoritesState.ready(Favorites.none, failure: Some(storage)),
    ],
  );
}

final class _Unreadable extends MemoryFavoritesRepository {
  new() : super(Favorites.none);

  @override
  Future<Either<FavoritesFailure, Favorites>> getFavorites() async =>
      left(const FavoritesFailure.storage());
}
