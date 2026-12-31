import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/friends/data/datasources/friends_local_data_source.dart';
import 'package:visa_world_map/features/friends/data/models/friends_model.dart';
import 'package:visa_world_map/features/friends/domain/entities/friends.dart';
import 'package:visa_world_map/features/friends/domain/failures/friends_failure.dart';
import 'package:visa_world_map/features/friends/domain/repositories/i_friends_repository.dart';

/// [IFriendsRepository] backed by a [FriendsLocalDataSource]. Maps its
/// failures, and stored data that is not valid, to a [FriendsFailure].
@LazySingleton(as: IFriendsRepository)
final class FriendsRepositoryImpl implements IFriendsRepository {
  /// Creates the repository.
  new(this._localDataSource, this._logger);

  final FriendsLocalDataSource _localDataSource;
  final AppLogger _logger;

  @override
  Future<Either<FriendsFailure, Friends>> getFriends() async =>
      (await _localDataSource.getFriends())
          .mapLeft((failure) {
            _logger.error('Failed to read friends: $failure');
            return _failureOf(failure);
          })
          .flatMap(
            (model) => model.match<Either<FriendsFailure, Friends>>(
              () => right(Friends.none),
              (model) => model.toDomain().toEither(() {
                // Not the content: these are other people's documents.
                _logger.warning('Stored friends are invalid');
                return const FriendsFailure.corruptedData();
              }),
            ),
          );

  @override
  Future<Either<FriendsFailure, Unit>> saveFriends(Friends friends) async =>
      (await _localDataSource.saveFriends(FriendsModel.fromDomain(friends)))
          .mapLeft((failure) {
            _logger.error('Failed to save friends: $failure');
            return _failureOf(failure);
          });

  static FriendsFailure _failureOf(StorageFailure failure) => switch (failure) {
    StorageUnavailable() => const FriendsFailure.storage(),
    StorageCorrupted() => const FriendsFailure.corruptedData(),
  };
}
