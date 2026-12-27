import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/failures/travel_documents_failure.dart';
import 'package:visa_world_map/features/travel_documents/domain/repositories/i_travel_documents_repository.dart';

/// Loads the documents, applies [change] and saves the result.
///
/// Documents that cannot be read are set aside and replaced (starting from
/// none) rather than blocking every future change; storage failures are
/// returned.
Future<Either<TravelDocumentsFailure, List<TravelDocument>>>
updateTravelDocuments(
  ITravelDocumentsRepository repository,
  List<TravelDocument> Function(List<TravelDocument> current) change,
) =>
    TaskEither<TravelDocumentsFailure, List<TravelDocument>>(repository.getAll)
        .orElse<TravelDocumentsFailure>(
          (failure) => switch (failure) {
            TravelDocumentsCorruptedDataFailure() => TaskEither(
              repository.setAside,
            ).map((_) => const []),
            TravelDocumentsStorageFailure() => TaskEither.left(failure),
          },
        )
        .map(change)
        .flatMap(
          (updated) => TaskEither<TravelDocumentsFailure, Unit>(
            () => repository.saveAll(updated),
          ).map((_) => updated),
        )
        .run();
