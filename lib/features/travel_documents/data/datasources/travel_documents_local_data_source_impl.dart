import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/travel_documents/data/datasources/travel_documents_local_data_source.dart';
import 'package:visa_world_map/features/travel_documents/data/models/travel_document_model.dart';
import 'package:visa_world_map/features/travel_documents/data/travel_documents_data_module.dart';

/// [TravelDocumentsLocalDataSource] storing all documents as one JSON
/// document in the feature's [KeyValueStorage].
@LazySingleton(as: TravelDocumentsLocalDataSource)
final class TravelDocumentsLocalDataSourceImpl
    implements TravelDocumentsLocalDataSource {
  /// Creates the data source on top of the feature's [_storage].
  new(@Named(travelDocumentsStorage) this._storage);

  /// Key of the documents.
  static const String key = 'documents';

  /// Key of the copy that [setAside] makes.
  static const String setAsideKey = 'documents_unreadable';

  final KeyValueStorage _storage;

  @override
  Future<Either<StorageFailure, Option<TravelDocumentsModel>>> read() async =>
      (await _storage.read(key)).flatMap(
        (stored) => switch (stored) {
          None() => right(const None()),
          Some(value: final raw) =>
            decodeJsonModel(raw, TravelDocumentsModel.fromJson).match(
              () => left(const StorageFailure.corrupted()),
              (model) => right(Some(model)),
            ),
        },
      );

  @override
  Future<Either<StorageFailure, Unit>> setAside() =>
      TaskEither(() => _storage.read(key))
          .flatMap(
            (stored) => stored.match(
              () => TaskEither<StorageFailure, Unit>.right(unit),
              (raw) => TaskEither(() => _storage.write(setAsideKey, raw)),
            ),
          )
          .run();

  @override
  Future<Either<StorageFailure, Unit>> write(TravelDocumentsModel model) =>
      _storage.write(key, jsonEncode(model.toJson()));
}
