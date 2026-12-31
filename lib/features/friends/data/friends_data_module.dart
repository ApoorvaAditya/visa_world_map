import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:share_plus/share_plus.dart';
import 'package:visa_world_map/infrastructure/storage/app_storage_namespace.dart';

/// DI name of the friends feature's [KeyValueStorage] (the store itself is
/// [AppStorageNamespace.friends]).
const String friendsStorage = 'friends';

/// Registers the friends feature's own storage, opened before the app starts,
/// and the system's share sheet.
@module
abstract class FriendsDataModule {
  /// The friends feature's isolated store.
  @preResolve
  @singleton
  @Named(friendsStorage)
  Future<KeyValueStorage> friendsKeyValueStorage(
    KeyValueStorageFactory factory,
  ) => factory.open(AppStorageNamespace.friends);

  /// The share sheet.
  // Only the plugin's own instance: nothing to test.
  // coverage:ignore-start
  @lazySingleton
  SharePlus get sharePlus => SharePlus.instance;
  // coverage:ignore-end
}
