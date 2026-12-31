import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:visa_world_map/features/favorites/data/datasources/favorites_local_data_source_impl.dart';
import 'package:visa_world_map/features/favorites/data/models/favorites_model.dart';
import 'package:visa_world_map/features/favorites/data/repositories/favorites_repository_impl.dart';
import 'package:visa_world_map/features/favorites/domain/entities/favorites.dart';
import 'package:visa_world_map/features/favorites/domain/failures/favorites_failure.dart';

import '../../../helpers/map_app.dart';

class _MockLogger extends Mock implements AppLogger;

void main() {
  const key = FavoritesLocalDataSourceImpl.key;
  late FakeStorage storage;
  late _MockLogger logger;

  FavoritesRepositoryImpl repository() =>
      FavoritesRepositoryImpl(FavoritesLocalDataSourceImpl(storage), logger);

  setUp(() {
    storage = FakeStorage();
    logger = _MockLogger();
  });

  test('the wire format is pinned', () async {
    expect(FavoritesModel.fromDomain(favoritesOf(['MEX', 'NPL'])).toJson(), {
      'places': ['MEX', 'NPL'],
    });
    final _ = await repository().saveFavorites(favoritesOf(['MEX']));
    expect(storage.data[key], '{"places":["MEX"]}');
    expect(key, 'favorite_places');
  });

  test('the model round trips', () {
    final favorites = favoritesOf(['MEX', 'NPL']);
    final model = FavoritesModel.fromDomain(favorites);
    expect(FavoritesModel.fromJson(model.toJson()).toDomain(), Some(favorites));
  });

  test('saved favorites are read again', () async {
    final _ = await repository().saveFavorites(favoritesOf(['MEX']));
    expect(
      await repository().getFavorites(),
      right<FavoritesFailure, Favorites>(favoritesOf(['MEX'])),
    );
  });

  test('nothing stored is none', () async {
    expect(
      await repository().getFavorites(),
      right<FavoritesFailure, Favorites>(Favorites.none),
    );
  });

  test('what cannot be understood is corrupted, and logged', () async {
    for (final raw in [
      'nope',
      '[]',
      '{}',
      '{"places":[1]}',
      '{"places":["MEX","mexico"]}',
    ]) {
      storage.data[key] = raw;
      expect(
        await repository().getFavorites(),
        left<FavoritesFailure, Favorites>(
          const FavoritesFailure.corruptedData(),
        ),
        reason: raw,
      );
    }
    verify(() => logger.warning('Stored favorites are invalid')).called(1);
    verify(() => logger.error(any())).called(4);
  });

  test('unavailable storage is a storage failure', () async {
    storage.failAll(const Some(StorageFailure.unavailable()));
    expect(
      await repository().getFavorites(),
      left<FavoritesFailure, Favorites>(const FavoritesFailure.storage()),
    );
    expect(
      await repository().saveFavorites(Favorites.none),
      left<FavoritesFailure, Unit>(const FavoritesFailure.storage()),
    );
    verify(() => logger.error(any())).called(2);
  });
}
