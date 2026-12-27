// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:app_core/app_core.dart' as _i130;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:visa_world_map/config/app_config.dart' as _i1036;
import 'package:visa_world_map/features/counter/application/decrement_counter.dart'
    as _i59;
import 'package:visa_world_map/features/counter/application/get_counter.dart'
    as _i1044;
import 'package:visa_world_map/features/counter/application/increment_counter.dart'
    as _i805;
import 'package:visa_world_map/features/counter/data/counter_data_module.dart'
    as _i764;
import 'package:visa_world_map/features/counter/data/datasources/counter_local_data_source.dart'
    as _i148;
import 'package:visa_world_map/features/counter/data/datasources/counter_local_data_source_impl.dart'
    as _i514;
import 'package:visa_world_map/features/counter/data/repositories/counter_repository_impl.dart'
    as _i965;
import 'package:visa_world_map/features/counter/domain/repositories/i_counter_repository.dart'
    as _i946;
import 'package:visa_world_map/features/counter/presentation/bloc/counter_bloc.dart'
    as _i259;
import 'package:visa_world_map/features/offline_data/application/clear_offline_data.dart'
    as _i364;
import 'package:visa_world_map/features/offline_data/presentation/bloc/offline_data_bloc.dart'
    as _i636;
import 'package:visa_world_map/features/posts/application/get_posts.dart'
    as _i532;
import 'package:visa_world_map/features/posts/data/datasources/posts_api.dart'
    as _i16;
import 'package:visa_world_map/features/posts/data/datasources/posts_remote_data_source.dart'
    as _i1009;
import 'package:visa_world_map/features/posts/data/datasources/posts_remote_data_source_impl.dart'
    as _i335;
import 'package:visa_world_map/features/posts/data/posts_data_module.dart'
    as _i895;
import 'package:visa_world_map/features/posts/data/repositories/posts_repository_impl.dart'
    as _i742;
import 'package:visa_world_map/features/posts/domain/repositories/i_posts_repository.dart'
    as _i837;
import 'package:visa_world_map/features/posts/presentation/bloc/posts_bloc.dart'
    as _i795;
import 'package:visa_world_map/features/settings/application/get_settings.dart'
    as _i1012;
import 'package:visa_world_map/features/settings/application/update_locale_preference.dart'
    as _i936;
import 'package:visa_world_map/features/settings/application/update_theme_preference.dart'
    as _i392;
import 'package:visa_world_map/features/settings/data/datasources/settings_local_data_source.dart'
    as _i79;
import 'package:visa_world_map/features/settings/data/datasources/settings_local_data_source_impl.dart'
    as _i447;
import 'package:visa_world_map/features/settings/data/repositories/settings_repository_impl.dart'
    as _i1034;
import 'package:visa_world_map/features/settings/data/settings_data_module.dart'
    as _i782;
import 'package:visa_world_map/features/settings/domain/repositories/i_settings_repository.dart'
    as _i116;
import 'package:visa_world_map/features/settings/presentation/bloc/settings_bloc.dart'
    as _i685;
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
    final appInfoModule = _$AppInfoModule();
    final offlineModule = _$OfflineModule();
    final sessionModule = _$SessionModule();
    final timeModule = _$TimeModule();
    final loggingModule = _$LoggingModule();
    final settingsDataModule = _$SettingsDataModule();
    final reportingModule = _$ReportingModule();
    final counterDataModule = _$CounterDataModule();
    final networkModule = _$NetworkModule();
    final dataErasureModule = _$DataErasureModule();
    final postsDataModule = _$PostsDataModule();
    await gh.singletonAsync<_i130.AppInfo>(
      () => appInfoModule.appInfo(),
      preResolve: true,
    );
    gh.lazySingleton<_i130.OfflinePolicy>(() => offlineModule.offlinePolicy());
    gh.lazySingleton<_i130.AuthRoutePolicy>(
      () => sessionModule.authRoutePolicy(),
    );
    gh.lazySingleton<_i130.Clock>(() => timeModule.clock());
    gh.lazySingleton<_i130.RandomSource>(() => timeModule.randomSource());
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
      () => counterDataModule.counterKeyValueStorage(
        gh<_i130.KeyValueStorageFactory>(),
      ),
      instanceName: 'counter',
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
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.dio(
        gh<_i1036.AppConfig>(),
        gh<_i130.AccessTokenProvider>(),
        gh<_i130.TokenRefresher>(),
        gh<_i130.SessionExpiryListener>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.factory<_i364.ClearOfflineData>(
      () => _i364.ClearOfflineData(gh<_i130.OfflineCache>()),
    );
    gh.lazySingleton<_i130.LocalDataEraser>(
      () => dataErasureModule.userDataEraserFor(
        gh<_i130.KeyValueStorageFactory>(),
        gh<_i130.AppLogger>(),
      ),
      instanceName: 'user_data_eraser',
    );
    gh.lazySingleton<_i148.CounterLocalDataSource>(
      () => _i514.CounterLocalDataSourceImpl(
        gh<_i130.KeyValueStorage>(instanceName: 'counter'),
      ),
    );
    gh.lazySingleton<_i130.LocalDataEraser>(
      () => dataErasureModule.localDataEraser(
        gh<_i130.KeyValueStorageFactory>(),
        gh<_i130.SecureStorage>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.lazySingleton<_i16.PostsApi>(
      () => postsDataModule.postsApi(gh<_i361.Dio>()),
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
    gh.lazySingleton<_i1009.PostsRemoteDataSource>(
      () => _i335.PostsRemoteDataSourceImpl(gh<_i16.PostsApi>()),
    );
    gh.factory<_i636.OfflineDataBloc>(
      () => _i636.OfflineDataBloc(gh<_i364.ClearOfflineData>()),
    );
    gh.lazySingleton<_i946.ICounterRepository>(
      () => _i965.CounterRepositoryImpl(
        gh<_i148.CounterLocalDataSource>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.factory<_i59.DecrementCounter>(
      () => _i59.DecrementCounter(gh<_i946.ICounterRepository>()),
    );
    gh.factory<_i1044.GetCounter>(
      () => _i1044.GetCounter(gh<_i946.ICounterRepository>()),
    );
    gh.factory<_i805.IncrementCounter>(
      () => _i805.IncrementCounter(gh<_i946.ICounterRepository>()),
    );
    gh.factory<_i1012.GetSettings>(
      () => _i1012.GetSettings(gh<_i116.ISettingsRepository>()),
    );
    gh.factory<_i936.UpdateLocalePreference>(
      () => _i936.UpdateLocalePreference(gh<_i116.ISettingsRepository>()),
    );
    gh.factory<_i392.UpdateThemePreference>(
      () => _i392.UpdateThemePreference(gh<_i116.ISettingsRepository>()),
    );
    gh.lazySingleton<_i837.IPostsRepository>(
      () => _i742.PostsRepositoryImpl(
        gh<_i1009.PostsRemoteDataSource>(),
        gh<_i130.OfflineCache>(),
        gh<_i130.OfflinePolicy>(),
        gh<_i130.AppLogger>(),
        gh<_i130.Clock>(),
      ),
    );
    gh.factory<_i685.SettingsBloc>(
      () => _i685.SettingsBloc(
        gh<_i1012.GetSettings>(),
        gh<_i392.UpdateThemePreference>(),
        gh<_i936.UpdateLocalePreference>(),
      ),
    );
    gh.factory<_i259.CounterBloc>(
      () => _i259.CounterBloc(
        gh<_i1044.GetCounter>(),
        gh<_i805.IncrementCounter>(),
        gh<_i59.DecrementCounter>(),
      ),
    );
    gh.factory<_i532.GetPosts>(
      () => _i532.GetPosts(gh<_i837.IPostsRepository>()),
    );
    gh.factory<_i795.PostsBloc>(() => _i795.PostsBloc(gh<_i532.GetPosts>()));
    return this;
  }
}

class _$AppInfoModule extends _i347.AppInfoModule {}

class _$OfflineModule extends _i757.OfflineModule {}

class _$SessionModule extends _i521.SessionModule {}

class _$TimeModule extends _i624.TimeModule {}

class _$LoggingModule extends _i761.LoggingModule {}

class _$SettingsDataModule extends _i782.SettingsDataModule {}

class _$ReportingModule extends _i384.ReportingModule {}

class _$CounterDataModule extends _i764.CounterDataModule {}

class _$NetworkModule extends _i155.NetworkModule {}

class _$DataErasureModule extends _i1025.DataErasureModule {}

class _$PostsDataModule extends _i895.PostsDataModule {}
