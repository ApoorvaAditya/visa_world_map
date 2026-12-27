import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/travel_documents/application/update_travel_documents.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/failures/travel_documents_failure.dart';
import 'package:visa_world_map/features/travel_documents/domain/repositories/i_travel_documents_repository.dart';

/// Removes the travel document with an id. Returns the ones that are left.
@injectable
class DeleteTravelDocument
    implements UseCase<TravelDocumentsFailure, List<TravelDocument>, UniqueId> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final ITravelDocumentsRepository _repository;

  @override
  Future<Either<TravelDocumentsFailure, List<TravelDocument>>> call(
    UniqueId params,
  ) => updateTravelDocuments(
    _repository,
    (current) => [
      for (final document in current)
        if (document.id != params) document,
    ],
  );
}
