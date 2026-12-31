import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/travel_documents/data/datasources/travel_documents_local_data_source.dart';
import 'package:visa_world_map/features/travel_documents/data/models/travel_document_model.dart';
import 'package:visa_world_map/features/travel_documents/data/travel_documents_data_module.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/failures/travel_documents_failure.dart';
import 'package:visa_world_map/features/travel_documents/domain/repositories/i_travel_documents_repository.dart';

/// [ITravelDocumentsRepository] backed by a [TravelDocumentsLocalDataSource].
/// Maps its `StorageFailure`s (and stored data that is not valid) to a
/// [TravelDocumentsFailure], logging each without the documents themselves.
@Named(storedTravelDocuments)
@LazySingleton(as: ITravelDocumentsRepository)
final class TravelDocumentsRepositoryImpl
    implements ITravelDocumentsRepository {
  /// Creates the repository.
  new(this._localDataSource, this._logger);

  final TravelDocumentsLocalDataSource _localDataSource;
  final AppLogger _logger;

  @override
  Future<Either<TravelDocumentsFailure, List<TravelDocument>>> getAll() async =>
      (await _localDataSource.read())
          .mapLeft((failure) {
            _logger.error('Failed to read travel documents: $failure');
            return _failureOf(failure);
          })
          .flatMap(
            (stored) => stored
                .match<Either<TravelDocumentsFailure, List<TravelDocument>>>(
                  () => right(const []),
                  (model) => model.toDomain().toEither(() {
                    _logger.warning('Stored travel documents are invalid');
                    return const TravelDocumentsFailure.corruptedData();
                  }),
                ),
          );

  @override
  Future<Either<TravelDocumentsFailure, Unit>> saveAll(
    List<TravelDocument> documents,
  ) async =>
      (await _localDataSource.write(TravelDocumentsModel.fromDomain(documents)))
          .mapLeft((failure) {
            _logger.error('Failed to save travel documents: $failure');
            return _failureOf(failure);
          });

  @override
  Future<Either<TravelDocumentsFailure, Unit>> setAside() async =>
      (await _localDataSource.setAside()).mapLeft((failure) {
        _logger.error('Failed to set travel documents aside: $failure');
        return _failureOf(failure);
      });

  static TravelDocumentsFailure _failureOf(StorageFailure failure) =>
      switch (failure) {
        StorageUnavailable() => const TravelDocumentsFailure.storage(),
        StorageCorrupted() => const TravelDocumentsFailure.corruptedData(),
      };
}
