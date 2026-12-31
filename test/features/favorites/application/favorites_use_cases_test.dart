import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:visa_world_map/features/favorites/application/get_favorites.dart';
import 'package:visa_world_map/features/favorites/application/toggle_favorite.dart';
import 'package:visa_world_map/features/favorites/domain/entities/favorites.dart';
import 'package:visa_world_map/features/favorites/domain/failures/favorites_failure.dart';
import 'package:visa_world_map/features/favorites/domain/repositories/i_favorites_repository.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/map_app.dart';

class _MockRepository extends Mock implements IFavoritesRepository;

void main() {
  late _MockRepository repository;

  setUpAll(() => registerFallbackValue(Favorites.none));

  setUp(() {
    repository = _MockRepository();
    when(() => repository.saveFavorites(any()))
        .thenAnswer((_) async => right(unit));
  });

  void stored(Either<FavoritesFailure, Favorites> answer) =>
      when(repository.getFavorites).thenAnswer((_) async => answer);

  test('gets what is stored', () async {
    stored(right(favoritesOf(['MEX'])));
    expect(
      await GetFavorites(repository)(const NoParams()),
      right<FavoritesFailure, Favorites>(favoritesOf(['MEX'])),
    );
  });

  test('adds to what is stored and saves it', () async {
    stored(right(favoritesOf(['MEX'])));
    expect(
      await ToggleFavorite(repository)(placeOf('NPL')),
      right<FavoritesFailure, Favorites>(favoritesOf(['MEX', 'NPL'])),
    );
    verify(() => repository.saveFavorites(favoritesOf(['MEX', 'NPL'])));
  });

  test('replaces corrupted favorites', () async {
    stored(left(const FavoritesFailure.corruptedData()));
    expect(
      await ToggleFavorite(repository)(placeOf('NPL')),
      right<FavoritesFailure, Favorites>(favoritesOf(['NPL'])),
    );
  });

  test('never overwrites what cannot be read', () async {
    stored(left(const FavoritesFailure.storage()));
    expect(
      await ToggleFavorite(repository)(placeOf('NPL')),
      left<FavoritesFailure, Favorites>(const FavoritesFailure.storage()),
    );
    verifyNever(() => repository.saveFavorites(any()));
  });

  test('reports a failed save', () async {
    stored(right(Favorites.none));
    when(() => repository.saveFavorites(any()))
        .thenAnswer((_) async => left(const FavoritesFailure.storage()));
    expect(
      await ToggleFavorite(repository)(placeOf('NPL')),
      left<FavoritesFailure, Favorites>(const FavoritesFailure.storage()),
    );
  });
}
