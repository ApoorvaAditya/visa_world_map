import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/friends/data/datasources/friends_local_data_source.dart';
import 'package:visa_world_map/features/friends/data/friends_data_module.dart';
import 'package:visa_world_map/features/friends/data/models/friends_model.dart';

/// [FriendsLocalDataSource] storing all friends as one JSON document in the
/// friends feature's [KeyValueStorage].
@LazySingleton(as: FriendsLocalDataSource)
final class FriendsLocalDataSourceImpl implements FriendsLocalDataSource {
  /// Creates the data source on top of the friends feature's [_storage].
  new(@Named(friendsStorage) this._storage);

  /// Key of the friends document.
  static const String key = 'friends';

  final KeyValueStorage _storage;

  @override
  Future<Either<StorageFailure, Option<FriendsModel>>> getFriends() async =>
      (await _storage.read(key)).flatMap(
        (stored) => switch (stored) {
          None() => right(const None()),
          Some(value: final raw) =>
            decodeJsonModel(raw, FriendsModel.fromJson).match(
              () => left(const StorageFailure.corrupted()),
              (model) => right(Some(model)),
            ),
        },
      );

  @override
  Future<Either<StorageFailure, Unit>> saveFriends(FriendsModel model) =>
      _storage.write(key, jsonEncode(model.toJson()));
}
