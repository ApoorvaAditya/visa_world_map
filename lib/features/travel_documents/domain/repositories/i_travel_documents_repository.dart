import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/failures/travel_documents_failure.dart';

/// Persistence contract for the user's travel documents. Never throws.
abstract interface class ITravelDocumentsRepository {
  /// The saved documents, oldest first; empty when nothing is saved.
  @useResult
  Future<Either<TravelDocumentsFailure, List<TravelDocument>>> getAll();

  /// Replaces the saved documents with [documents].
  @useResult
  Future<Either<TravelDocumentsFailure, Unit>> saveAll(
    List<TravelDocument> documents,
  );
}
