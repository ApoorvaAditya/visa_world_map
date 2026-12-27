import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/failures/travel_documents_failure.dart';
import 'package:visa_world_map/features/travel_documents/domain/repositories/i_travel_documents_repository.dart';

/// Loads the saved travel documents.
@injectable
class GetTravelDocuments
    implements UseCase<TravelDocumentsFailure, List<TravelDocument>, NoParams> {
  /// Creates the use case on top of [_repository].
  const new(this._repository);

  final ITravelDocumentsRepository _repository;

  @override
  Future<Either<TravelDocumentsFailure, List<TravelDocument>>> call(
    NoParams params,
  ) => _repository.getAll();
}
