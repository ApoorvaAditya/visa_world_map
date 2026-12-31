import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/infrastructure/storage/app_storage_namespace.dart';

/// DI name of the favorites feature's [KeyValueStorage] (the store itself is
/// [AppStorageNamespace.favorites]).
const String favoritesStorage = 'favorites';

/// Registers the favorites feature's own storage (its own Hive box), opened
/// before the app starts.
@module
abstract class FavoritesDataModule {
  /// The favorites feature's isolated store.
  @preResolve
  @singleton
  @Named(favoritesStorage)
  Future<KeyValueStorage> favoritesKeyValueStorage(
    KeyValueStorageFactory factory,
  ) => factory.open(AppStorageNamespace.favorites);
}
