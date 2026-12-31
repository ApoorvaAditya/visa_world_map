import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/failures/travel_documents_failure.dart';
import 'package:visa_world_map/features/travel_documents/domain/repositories/i_travel_documents_repository.dart';

/// Which documents the repository answers with.
enum DocumentsMode {
  /// The saved ones.
  stored,

  /// Those of the demo, into which the saved ones can still be copied.
  demoCanCopy,

  /// Those of the demo, with nothing (left) to copy into it.
  demo;

  /// Whether the demo is on.
  bool get isDemo => switch (this) {
    stored => false,
    demoCanCopy || demo => true,
  };
}

/// An [ITravelDocumentsRepository] with a demo mode, to try other documents.
///
/// While the demo is on, its documents are in memory only: they are what
/// [getAll] returns and what [saveAll] replaces, [setAside] does nothing, and
/// nothing saved is written to or removed. Never throws.
abstract interface class IDemoTravelDocumentsRepository
    implements ITravelDocumentsRepository {
  /// What the repository answers with right now.
  DocumentsMode get mode;

  /// Starts a demo with no documents. Does nothing while one is on.
  Future<Unit> startDemo();

  /// Forgets the demo and goes back to the saved documents.
  Unit endDemo();

  /// Adds the saved documents to those of the demo, only reading them, and
  /// returns what there is then. Without a demo it returns the saved ones.
  @useResult
  Future<Either<TravelDocumentsFailure, List<TravelDocument>>> copyStored();
}
