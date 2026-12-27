import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:visa_world_map/features/travel_documents/data/models/travel_document_model.dart';

/// Local storage contract for travel documents. Never throws: every problem
/// is a [StorageFailure].
abstract interface class TravelDocumentsLocalDataSource {
  /// The stored documents, `None` when nothing is stored, or
  /// `StorageFailure.corrupted` when what is stored cannot be understood.
  @useResult
  Future<Either<StorageFailure, Option<TravelDocumentsModel>>> read();

  /// Stores [model], replacing what was stored.
  @useResult
  Future<Either<StorageFailure, Unit>> write(TravelDocumentsModel model);
}
