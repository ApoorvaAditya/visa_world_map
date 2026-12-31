import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/travel_documents/domain/repositories/i_demo_travel_documents_repository.dart';
import 'package:visa_world_map/features/travel_documents/domain/repositories/i_travel_documents_repository.dart';
import 'package:visa_world_map/infrastructure/storage/app_storage_namespace.dart';

/// DI name of the travel documents feature's [KeyValueStorage] (the store
/// itself is [AppStorageNamespace.travelDocuments]).
const String travelDocumentsStorage = 'travel_documents';

/// DI name of the repository that reads and writes the saved documents, behind
/// the one with the demo mode that everything else uses.
const String storedTravelDocuments = 'stored_travel_documents';

/// Registers the travel documents feature's own storage, opened before the
/// app starts.
@module
abstract class TravelDocumentsDataModule {
  /// The travel documents feature's isolated store.
  @preResolve
  @singleton
  @Named(travelDocumentsStorage)
  Future<KeyValueStorage> travelDocumentsKeyValueStorage(
    KeyValueStorageFactory factory,
  ) => factory.open(AppStorageNamespace.travelDocuments);

  /// The repository the use cases work with: the one with the demo mode, the
  /// same instance, so that they follow it.
  @lazySingleton
  ITravelDocumentsRepository travelDocumentsRepository(
    IDemoTravelDocumentsRepository repository,
  ) => repository;
}
