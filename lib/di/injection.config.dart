// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:app_core/app_core.dart' as _i130;
import 'package:app_url/app_url.dart' as _i1063;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:share_plus/share_plus.dart' as _i998;
import 'package:visa_world_map/config/app_config.dart' as _i1036;
import 'package:visa_world_map/features/favorites/application/get_favorites.dart'
    as _i419;
import 'package:visa_world_map/features/favorites/application/toggle_favorite.dart'
    as _i630;
import 'package:visa_world_map/features/favorites/data/datasources/favorites_local_data_source.dart'
    as _i186;
import 'package:visa_world_map/features/favorites/data/datasources/favorites_local_data_source_impl.dart'
    as _i611;
import 'package:visa_world_map/features/favorites/data/favorites_data_module.dart'
    as _i470;
import 'package:visa_world_map/features/favorites/data/repositories/favorites_repository_impl.dart'
    as _i1016;
import 'package:visa_world_map/features/favorites/domain/repositories/i_favorites_repository.dart'
    as _i248;
import 'package:visa_world_map/features/favorites/presentation/bloc/favorites_bloc.dart'
    as _i602;
import 'package:visa_world_map/features/friends/application/add_friend.dart'
    as _i771;
import 'package:visa_world_map/features/friends/application/delete_friend.dart'
    as _i345;
import 'package:visa_world_map/features/friends/application/get_friends.dart'
    as _i661;
import 'package:visa_world_map/features/friends/data/datasources/friends_local_data_source.dart'
    as _i352;
import 'package:visa_world_map/features/friends/data/datasources/friends_local_data_source_impl.dart'
    as _i192;
import 'package:visa_world_map/features/friends/data/friends_data_module.dart'
    as _i501;
import 'package:visa_world_map/features/friends/data/repositories/friends_repository_impl.dart'
    as _i1047;
import 'package:visa_world_map/features/friends/data/repositories/share_codes_impl.dart'
    as _i846;
import 'package:visa_world_map/features/friends/data/repositories/system_pasteboard.dart'
    as _i653;
import 'package:visa_world_map/features/friends/data/repositories/system_text_sharer.dart'
    as _i933;
import 'package:visa_world_map/features/friends/domain/repositories/i_friends_repository.dart'
    as _i494;
import 'package:visa_world_map/features/friends/domain/repositories/i_pasteboard.dart'
    as _i428;
import 'package:visa_world_map/features/friends/domain/repositories/i_share_codes.dart'
    as _i150;
import 'package:visa_world_map/features/friends/domain/repositories/i_text_sharer.dart'
    as _i748;
import 'package:visa_world_map/features/friends/presentation/bloc/friends_bloc.dart'
    as _i100;
import 'package:visa_world_map/features/reminders/application/schedule_reminders.dart'
    as _i249;
import 'package:visa_world_map/features/reminders/data/local_reminder_scheduler.dart'
    as _i595;
import 'package:visa_world_map/features/reminders/domain/repositories/i_reminder_scheduler.dart'
    as _i393;
import 'package:visa_world_map/features/settings/application/get_settings.dart'
    as _i1012;
import 'package:visa_world_map/features/settings/application/update_haptics_preference.dart'
    as _i738;
import 'package:visa_world_map/features/settings/application/update_locale_preference.dart'
    as _i936;
import 'package:visa_world_map/features/settings/application/update_map_palette.dart'
    as _i915;
import 'package:visa_world_map/features/settings/application/update_reminders_preference.dart'
    as _i1037;
import 'package:visa_world_map/features/settings/data/datasources/settings_local_data_source.dart'
    as _i79;
import 'package:visa_world_map/features/settings/data/datasources/settings_local_data_source_impl.dart'
    as _i447;
import 'package:visa_world_map/features/settings/data/repositories/settings_repository_impl.dart'
    as _i1034;
import 'package:visa_world_map/features/settings/data/settings_data_module.dart'
    as _i783;
import 'package:visa_world_map/features/settings/domain/repositories/i_settings_repository.dart'
    as _i116;
import 'package:visa_world_map/features/settings/presentation/bloc/settings_bloc.dart'
    as _i685;
import 'package:visa_world_map/features/travel_documents/application/delete_travel_document.dart'
    as _i616;
import 'package:visa_world_map/features/travel_documents/application/get_travel_documents.dart'
    as _i769;
import 'package:visa_world_map/features/travel_documents/application/save_travel_document.dart'
    as _i893;
import 'package:visa_world_map/features/travel_documents/data/datasources/travel_documents_local_data_source.dart'
    as _i337;
import 'package:visa_world_map/features/travel_documents/data/datasources/travel_documents_local_data_source_impl.dart'
    as _i487;
import 'package:visa_world_map/features/travel_documents/data/repositories/demo_travel_documents_repository.dart'
    as _i749;
import 'package:visa_world_map/features/travel_documents/data/repositories/travel_documents_repository_impl.dart'
    as _i851;
import 'package:visa_world_map/features/travel_documents/data/travel_documents_data_module.dart'
    as _i146;
import 'package:visa_world_map/features/travel_documents/domain/repositories/i_demo_travel_documents_repository.dart'
    as _i204;
import 'package:visa_world_map/features/travel_documents/domain/repositories/i_travel_documents_repository.dart'
    as _i827;
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart'
    as _i404;
import 'package:visa_world_map/features/visa_map/application/load_visa_map.dart'
    as _i277;
import 'package:visa_world_map/features/visa_map/data/datasources/visa_map_asset_source.dart'
    as _i135;
import 'package:visa_world_map/features/visa_map/data/repositories/visa_map_repository_impl.dart'
    as _i782;
import 'package:visa_world_map/features/visa_map/domain/repositories/i_visa_map_repository.dart'
    as _i267;
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart'
    as _i1043;
import 'package:visa_world_map/infrastructure/app/app_info_module.dart'
    as _i347;
import 'package:visa_world_map/infrastructure/app/flutter_app_lifecycle.dart'
    as _i351;
import 'package:visa_world_map/infrastructure/logging/logging_module.dart'
    as _i761;
import 'package:visa_world_map/infrastructure/network/connectivity_plus_service.dart'
    as _i976;
import 'package:visa_world_map/infrastructure/network/network_module.dart'
    as _i155;
import 'package:visa_world_map/infrastructure/network/no_token_refresher.dart'
    as _i708;
import 'package:visa_world_map/infrastructure/network/secure_storage_access_token_provider.dart'
    as _i103;
import 'package:visa_world_map/infrastructure/offline/offline_module.dart'
    as _i757;
import 'package:visa_world_map/infrastructure/reporting/reporting_module.dart'
    as _i384;
import 'package:visa_world_map/infrastructure/session/no_session_status.dart'
    as _i510;
import 'package:visa_world_map/infrastructure/session/session_data_cleaner.dart'
    as _i902;
import 'package:visa_world_map/infrastructure/session/session_module.dart'
    as _i521;
import 'package:visa_world_map/infrastructure/storage/data_erasure_module.dart'
    as _i1025;
import 'package:visa_world_map/infrastructure/storage/flutter_secure_storage_impl.dart'
    as _i423;
import 'package:visa_world_map/infrastructure/storage/hive_key_value_storage_factory.dart'
    as _i1035;
import 'package:visa_world_map/infrastructure/time/time_module.dart' as _i624;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    await _i1063.AppUrlPackageModule().init(gh);
    final appInfoModule = _$AppInfoModule();
    final friendsDataModule = _$FriendsDataModule();
    final offlineModule = _$OfflineModule();
    final sessionModule = _$SessionModule();
    final timeModule = _$TimeModule();
    final loggingModule = _$LoggingModule();
    final settingsDataModule = _$SettingsDataModule();
    final reportingModule = _$ReportingModule();
    final travelDocumentsDataModule = _$TravelDocumentsDataModule();
    final favoritesDataModule = _$FavoritesDataModule();
    final networkModule = _$NetworkModule();
    final dataErasureModule = _$DataErasureModule();
    await gh.singletonAsync<_i130.AppInfo>(
      () => appInfoModule.appInfo(),
      preResolve: true,
    );
    gh.lazySingleton<_i998.SharePlus>(() => friendsDataModule.sharePlus);
    gh.lazySingleton<_i130.OfflinePolicy>(() => offlineModule.offlinePolicy());
    gh.lazySingleton<_i130.AuthRoutePolicy>(
      () => sessionModule.authRoutePolicy(),
    );
    gh.lazySingleton<_i130.Clock>(() => timeModule.clock());
    gh.lazySingleton<_i130.RandomSource>(() => timeModule.randomSource());
    gh.lazySingleton<_i135.VisaMapAssetSource>(
      () => _i135.VisaMapAssetSourceImpl.root(),
    );
    gh.lazySingleton<_i130.LogPolicy>(
      () => loggingModule.logPolicy(gh<_i1036.AppConfig>()),
    );
    gh.lazySingleton<_i130.SessionStatus>(() => const _i510.NoSessionStatus());
    gh.lazySingleton<_i130.IdGenerator>(
      () => timeModule.idGenerator(gh<_i130.RandomSource>()),
    );
    gh.lazySingleton<_i130.ConnectivityService>(
      () => _i976.ConnectivityPlusService.create(),
    );
    gh.lazySingleton<_i130.AppLifecycle>(
      () => _i351.FlutterAppLifecycle.create(),
    );
    gh.lazySingleton<_i130.SecureStorage>(
      () => _i423.FlutterSecureStorageImpl.create(),
    );
    gh.lazySingleton<_i150.IShareCodes>(
      () => _i846.ShareCodesImpl(gh<_i130.IdGenerator>()),
    );
    gh.lazySingleton<_i130.SessionExpiryListener>(
      () => const _i708.NoSessionExpiryListener(),
    );
    gh.lazySingleton<_i130.TokenRefresher>(
      () => const _i708.NoTokenRefresher(),
    );
    await gh.singletonAsync<_i130.KeyValueStorageFactory>(
      () => _i1035.HiveKeyValueStorageFactory.create(),
      preResolve: true,
    );
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => settingsDataModule.settingsKeyValueStorage(
        gh<_i130.KeyValueStorageFactory>(),
      ),
      instanceName: 'settings',
      preResolve: true,
    );
    await gh.singletonAsync<_i130.CrashReporter>(
      () => reportingModule.crashReporter(
        gh<_i1036.AppConfig>(),
        gh<_i130.AppInfo>(),
      ),
      preResolve: true,
    );
    gh.lazySingleton<_i130.AccessTokenProvider>(
      () => _i103.SecureStorageAccessTokenProvider(gh<_i130.SecureStorage>()),
    );
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => offlineModule.offlineCacheStore(gh<_i130.KeyValueStorageFactory>()),
      instanceName: 'offline_cache',
      preResolve: true,
    );
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => travelDocumentsDataModule.travelDocumentsKeyValueStorage(
        gh<_i130.KeyValueStorageFactory>(),
      ),
      instanceName: 'travel_documents',
      preResolve: true,
    );
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => friendsDataModule.friendsKeyValueStorage(
        gh<_i130.KeyValueStorageFactory>(),
      ),
      instanceName: 'friends',
      preResolve: true,
    );
    gh.lazySingleton<_i352.FriendsLocalDataSource>(
      () => _i192.FriendsLocalDataSourceImpl(
        gh<_i130.KeyValueStorage>(instanceName: 'friends'),
      ),
    );
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => favoritesDataModule.favoritesKeyValueStorage(
        gh<_i130.KeyValueStorageFactory>(),
      ),
      instanceName: 'favorites',
      preResolve: true,
    );
    gh.lazySingleton<_i79.SettingsLocalDataSource>(
      () => _i447.SettingsLocalDataSourceImpl(
        gh<_i130.KeyValueStorage>(instanceName: 'settings'),
      ),
    );
    gh.lazySingleton<_i130.OfflineCache>(
      () => offlineModule.offlineCache(
        gh<_i130.KeyValueStorage>(instanceName: 'offline_cache'),
      ),
    );
    gh.lazySingleton<_i130.AppLogger>(
      () => loggingModule.appLogger(
        gh<_i130.CrashReporter>(),
        gh<_i130.LogPolicy>(),
        gh<_i130.Clock>(),
        gh<_i130.IdGenerator>(),
      ),
    );
    gh.lazySingleton<_i186.FavoritesLocalDataSource>(
      () => _i611.FavoritesLocalDataSourceImpl(
        gh<_i130.KeyValueStorage>(instanceName: 'favorites'),
      ),
    );
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.dio(
        gh<_i1036.AppConfig>(),
        gh<_i130.AccessTokenProvider>(),
        gh<_i130.TokenRefresher>(),
        gh<_i130.SessionExpiryListener>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.lazySingleton<_i428.IPasteboard>(
      () => _i653.SystemPasteboard(gh<_i130.AppLogger>()),
    );
    gh.lazySingleton<_i494.IFriendsRepository>(
      () => _i1047.FriendsRepositoryImpl(
        gh<_i352.FriendsLocalDataSource>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.lazySingleton<_i248.IFavoritesRepository>(
      () => _i1016.FavoritesRepositoryImpl(
        gh<_i186.FavoritesLocalDataSource>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.lazySingleton<_i130.LocalDataEraser>(
      () => dataErasureModule.userDataEraserFor(
        gh<_i130.KeyValueStorageFactory>(),
        gh<_i130.AppLogger>(),
      ),
      instanceName: 'user_data_eraser',
    );
    gh.lazySingleton<_i337.TravelDocumentsLocalDataSource>(
      () => _i487.TravelDocumentsLocalDataSourceImpl(
        gh<_i130.KeyValueStorage>(instanceName: 'travel_documents'),
      ),
    );
    gh.lazySingleton<_i748.ITextSharer>(
      () =>
          _i933.SystemTextSharer(gh<_i998.SharePlus>(), gh<_i130.AppLogger>()),
    );
    gh.lazySingleton<_i267.IVisaMapRepository>(
      () => _i782.VisaMapRepositoryImpl(
        gh<_i135.VisaMapAssetSource>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.lazySingleton<_i393.IReminderScheduler>(
      () => _i595.LocalReminderScheduler.create(
        gh<_i130.Clock>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.factory<_i419.GetFavorites>(
      () => _i419.GetFavorites(gh<_i248.IFavoritesRepository>()),
    );
    gh.factory<_i630.ToggleFavorite>(
      () => _i630.ToggleFavorite(gh<_i248.IFavoritesRepository>()),
    );
    gh.lazySingleton<_i130.LocalDataEraser>(
      () => dataErasureModule.localDataEraser(
        gh<_i130.KeyValueStorageFactory>(),
        gh<_i130.SecureStorage>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.factory<_i345.DeleteFriend>(
      () => _i345.DeleteFriend(gh<_i494.IFriendsRepository>()),
    );
    gh.factory<_i661.GetFriends>(
      () => _i661.GetFriends(gh<_i494.IFriendsRepository>()),
    );
    gh.lazySingleton<_i116.ISettingsRepository>(
      () => _i1034.SettingsRepositoryImpl(
        gh<_i79.SettingsLocalDataSource>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.singleton<_i902.SessionDataCleaner>(
      () => _i902.SessionDataCleaner(
        gh<_i130.SessionStatus>(),
        gh<_i130.LocalDataEraser>(instanceName: 'user_data_eraser'),
        gh<_i130.AppLogger>(),
      ),
      dispose: (i) => i.dispose(),
    );
    gh.factory<_i602.FavoritesBloc>(
      () => _i602.FavoritesBloc(
        gh<_i419.GetFavorites>(),
        gh<_i630.ToggleFavorite>(),
      ),
    );
    gh.factory<_i771.AddFriend>(
      () => _i771.AddFriend(
        gh<_i494.IFriendsRepository>(),
        gh<_i130.IdGenerator>(),
      ),
    );
    gh.factory<_i277.LoadVisaMap>(
      () => _i277.LoadVisaMap(gh<_i267.IVisaMapRepository>()),
    );
    gh.lazySingleton<_i827.ITravelDocumentsRepository>(
      () => _i851.TravelDocumentsRepositoryImpl(
        gh<_i337.TravelDocumentsLocalDataSource>(),
        gh<_i130.AppLogger>(),
      ),
      instanceName: 'stored_travel_documents',
    );
    gh.factory<_i249.ScheduleReminders>(
      () => _i249.ScheduleReminders(gh<_i393.IReminderScheduler>()),
    );
    gh.lazySingleton<_i204.IDemoTravelDocumentsRepository>(
      () => _i749.DemoTravelDocumentsRepository(
        gh<_i827.ITravelDocumentsRepository>(
          instanceName: 'stored_travel_documents',
        ),
      ),
    );
    gh.lazySingleton<_i827.ITravelDocumentsRepository>(
      () => travelDocumentsDataModule.travelDocumentsRepository(
        gh<_i204.IDemoTravelDocumentsRepository>(),
      ),
    );
    gh.factory<_i1037.UpdateRemindersPreference>(
      () => _i1037.UpdateRemindersPreference(
        gh<_i116.ISettingsRepository>(),
        gh<_i393.IReminderScheduler>(),
      ),
    );
    gh.factory<_i1012.GetSettings>(
      () => _i1012.GetSettings(gh<_i116.ISettingsRepository>()),
    );
    gh.factory<_i738.UpdateHapticsPreference>(
      () => _i738.UpdateHapticsPreference(gh<_i116.ISettingsRepository>()),
    );
    gh.factory<_i936.UpdateLocalePreference>(
      () => _i936.UpdateLocalePreference(gh<_i116.ISettingsRepository>()),
    );
    gh.factory<_i915.UpdateMapPalette>(
      () => _i915.UpdateMapPalette(gh<_i116.ISettingsRepository>()),
    );
    gh.factory<_i100.FriendsBloc>(
      () => _i100.FriendsBloc(
        gh<_i661.GetFriends>(),
        gh<_i771.AddFriend>(),
        gh<_i345.DeleteFriend>(),
      ),
    );
    gh.factory<_i1043.VisaMapBloc>(
      () => _i1043.VisaMapBloc(gh<_i277.LoadVisaMap>(), gh<_i130.Clock>()),
    );
    gh.factory<_i685.SettingsBloc>(
      () => _i685.SettingsBloc(
        gh<_i1012.GetSettings>(),
        gh<_i936.UpdateLocalePreference>(),
        gh<_i915.UpdateMapPalette>(),
        gh<_i738.UpdateHapticsPreference>(),
        gh<_i1037.UpdateRemindersPreference>(),
      ),
    );
    gh.factory<_i616.DeleteTravelDocument>(
      () => _i616.DeleteTravelDocument(gh<_i827.ITravelDocumentsRepository>()),
    );
    gh.factory<_i769.GetTravelDocuments>(
      () => _i769.GetTravelDocuments(gh<_i827.ITravelDocumentsRepository>()),
    );
    gh.factory<_i893.SaveTravelDocument>(
      () => _i893.SaveTravelDocument(gh<_i827.ITravelDocumentsRepository>()),
    );
    gh.factory<_i404.TravelDocumentsBloc>(
      () => _i404.TravelDocumentsBloc(
        gh<_i769.GetTravelDocuments>(),
        gh<_i893.SaveTravelDocument>(),
        gh<_i616.DeleteTravelDocument>(),
        gh<_i204.IDemoTravelDocumentsRepository>(),
      ),
    );
    return this;
  }
}

class _$AppInfoModule extends _i347.AppInfoModule {}

class _$FriendsDataModule extends _i501.FriendsDataModule {}

class _$OfflineModule extends _i757.OfflineModule {}

class _$SessionModule extends _i521.SessionModule {}

class _$TimeModule extends _i624.TimeModule {}

class _$LoggingModule extends _i761.LoggingModule {}

class _$SettingsDataModule extends _i783.SettingsDataModule {}

class _$ReportingModule extends _i384.ReportingModule {}

class _$TravelDocumentsDataModule extends _i146.TravelDocumentsDataModule {}

class _$FavoritesDataModule extends _i470.FavoritesDataModule {}

class _$NetworkModule extends _i155.NetworkModule {}

class _$DataErasureModule extends _i1025.DataErasureModule {}
