import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/infrastructure/storage/app_storage_namespace.dart';

/// DI name of the travel documents feature's [KeyValueStorage] (the store
/// itself is [AppStorageNamespace.travelDocuments]).
const String travelDocumentsStorage = 'travel_documents';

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
}
