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
import 'package:flutter/services.dart' as _i281;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:wherelog/config/app_config.dart' as _i784;
import 'package:wherelog/features/counter/application/decrement_counter.dart'
    as _i270;
import 'package:wherelog/features/counter/application/get_counter.dart'
    as _i214;
import 'package:wherelog/features/counter/application/increment_counter.dart'
    as _i261;
import 'package:wherelog/features/counter/data/counter_data_module.dart'
    as _i489;
import 'package:wherelog/features/counter/data/datasources/counter_local_data_source.dart'
    as _i834;
import 'package:wherelog/features/counter/data/datasources/counter_local_data_source_impl.dart'
    as _i704;
import 'package:wherelog/features/counter/data/repositories/counter_repository_impl.dart'
    as _i55;
import 'package:wherelog/features/counter/domain/repositories/i_counter_repository.dart'
    as _i41;
import 'package:wherelog/features/counter/presentation/bloc/counter_bloc.dart'
    as _i405;
import 'package:wherelog/features/offline_data/application/clear_offline_data.dart'
    as _i655;
import 'package:wherelog/features/offline_data/presentation/bloc/offline_data_bloc.dart'
    as _i804;
import 'package:wherelog/features/places/application/clear_place.dart' as _i608;
import 'package:wherelog/features/places/application/get_place_log.dart'
    as _i211;
import 'package:wherelog/features/places/application/load_map.dart' as _i952;
import 'package:wherelog/features/places/application/mark_place.dart' as _i555;
import 'package:wherelog/features/places/data/datasources/map_asset_source.dart'
    as _i729;
import 'package:wherelog/features/places/data/datasources/visit_local_data_source.dart'
    as _i903;
import 'package:wherelog/features/places/data/datasources/visit_local_data_source_impl.dart'
    as _i598;
import 'package:wherelog/features/places/data/places_data_module.dart' as _i12;
import 'package:wherelog/features/places/data/repositories/map_repository_impl.dart'
    as _i345;
import 'package:wherelog/features/places/data/repositories/visit_repository_impl.dart'
    as _i171;
import 'package:wherelog/features/places/domain/repositories/i_map_repository.dart'
    as _i863;
import 'package:wherelog/features/places/domain/repositories/i_visit_repository.dart'
    as _i611;
import 'package:wherelog/features/places/presentation/bloc/places_bloc.dart'
    as _i1029;
import 'package:wherelog/features/posts/application/get_posts.dart' as _i561;
import 'package:wherelog/features/posts/data/datasources/posts_api.dart'
    as _i864;
import 'package:wherelog/features/posts/data/datasources/posts_remote_data_source.dart'
    as _i60;
import 'package:wherelog/features/posts/data/datasources/posts_remote_data_source_impl.dart'
    as _i280;
import 'package:wherelog/features/posts/data/posts_data_module.dart' as _i58;
import 'package:wherelog/features/posts/data/repositories/posts_repository_impl.dart'
    as _i775;
import 'package:wherelog/features/posts/domain/repositories/i_posts_repository.dart'
    as _i255;
import 'package:wherelog/features/posts/presentation/bloc/posts_bloc.dart'
    as _i83;
import 'package:wherelog/features/settings/application/get_settings.dart'
    as _i845;
import 'package:wherelog/features/settings/application/update_locale_preference.dart'
    as _i969;
import 'package:wherelog/features/settings/application/update_theme_preference.dart'
    as _i843;
import 'package:wherelog/features/settings/data/datasources/settings_local_data_source.dart'
    as _i491;
import 'package:wherelog/features/settings/data/datasources/settings_local_data_source_impl.dart'
    as _i1045;
import 'package:wherelog/features/settings/data/repositories/settings_repository_impl.dart'
    as _i347;
import 'package:wherelog/features/settings/data/settings_data_module.dart'
    as _i709;
import 'package:wherelog/features/settings/domain/repositories/i_settings_repository.dart'
    as _i918;
import 'package:wherelog/features/settings/presentation/bloc/settings_bloc.dart'
    as _i815;
import 'package:wherelog/infrastructure/app/app_info_module.dart' as _i43;
import 'package:wherelog/infrastructure/app/flutter_app_lifecycle.dart'
    as _i218;
import 'package:wherelog/infrastructure/logging/logging_module.dart' as _i547;
import 'package:wherelog/infrastructure/network/connectivity_plus_service.dart'
    as _i289;
import 'package:wherelog/infrastructure/network/network_module.dart' as _i256;
import 'package:wherelog/infrastructure/network/no_token_refresher.dart'
    as _i686;
import 'package:wherelog/infrastructure/network/secure_storage_access_token_provider.dart'
    as _i641;
import 'package:wherelog/infrastructure/offline/offline_module.dart' as _i396;
import 'package:wherelog/infrastructure/reporting/reporting_module.dart'
    as _i237;
import 'package:wherelog/infrastructure/session/no_session_status.dart'
    as _i1044;
import 'package:wherelog/infrastructure/session/session_data_cleaner.dart'
    as _i116;
import 'package:wherelog/infrastructure/session/session_module.dart' as _i977;
import 'package:wherelog/infrastructure/storage/data_erasure_module.dart'
    as _i1030;
import 'package:wherelog/infrastructure/storage/flutter_secure_storage_impl.dart'
    as _i456;
import 'package:wherelog/infrastructure/storage/hive_key_value_storage_factory.dart'
    as _i210;
import 'package:wherelog/infrastructure/time/time_module.dart' as _i642;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final placesDataModule = _$PlacesDataModule();
    final appInfoModule = _$AppInfoModule();
    final offlineModule = _$OfflineModule();
    final sessionModule = _$SessionModule();
    final timeModule = _$TimeModule();
    final reportingModule = _$ReportingModule();
    final settingsDataModule = _$SettingsDataModule();
    final loggingModule = _$LoggingModule();
    final counterDataModule = _$CounterDataModule();
    final dataErasureModule = _$DataErasureModule();
    final networkModule = _$NetworkModule();
    final postsDataModule = _$PostsDataModule();
    gh.factory<_i281.AssetBundle>(() => placesDataModule.assetBundle);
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
    await gh.singletonAsync<_i130.KeyValueStorageFactory>(
      () => _i210.HiveKeyValueStorageFactory.create(),
      preResolve: true,
    );
    gh.lazySingleton<_i130.SessionExpiryListener>(
      () => const _i686.NoSessionExpiryListener(),
    );
    gh.lazySingleton<_i130.TokenRefresher>(
      () => const _i686.NoTokenRefresher(),
    );
    gh.lazySingleton<_i130.IdGenerator>(
      () => timeModule.idGenerator(gh<_i130.RandomSource>()),
    );
    gh.lazySingleton<_i130.SecureStorage>(
      () => _i456.FlutterSecureStorageImpl.create(),
    );
    gh.lazySingleton<_i130.ConnectivityService>(
      () => _i289.ConnectivityPlusService.create(),
    );
    gh.lazySingleton<_i130.SessionStatus>(() => const _i1044.NoSessionStatus());
    gh.lazySingleton<_i130.AppLifecycle>(
      () => _i218.FlutterAppLifecycle.create(),
    );
    await gh.singletonAsync<_i130.CrashReporter>(
      () => reportingModule.crashReporter(
        gh<_i784.AppConfig>(),
        gh<_i130.AppInfo>(),
      ),
      preResolve: true,
    );
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => settingsDataModule.settingsKeyValueStorage(
        gh<_i130.KeyValueStorageFactory>(),
      ),
      instanceName: 'settings',
      preResolve: true,
    );
    gh.lazySingleton<_i130.LogPolicy>(
      () => loggingModule.logPolicy(gh<_i784.AppConfig>()),
    );
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => placesDataModule.placesKeyValueStorage(
        gh<_i130.KeyValueStorageFactory>(),
      ),
      instanceName: 'places',
      preResolve: true,
    );
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => offlineModule.offlineCacheStore(gh<_i130.KeyValueStorageFactory>()),
      instanceName: 'offline_cache',
      preResolve: true,
    );
    gh.lazySingleton<_i729.MapAssetSource>(
      () => _i729.BundleMapAssetSource(gh<_i281.AssetBundle>()),
    );
    gh.lazySingleton<_i130.AccessTokenProvider>(
      () => _i641.SecureStorageAccessTokenProvider(gh<_i130.SecureStorage>()),
    );
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => counterDataModule.counterKeyValueStorage(
        gh<_i130.KeyValueStorageFactory>(),
      ),
      instanceName: 'counter',
      preResolve: true,
    );
    gh.lazySingleton<_i491.SettingsLocalDataSource>(
      () => _i1045.SettingsLocalDataSourceImpl(
        gh<_i130.KeyValueStorage>(instanceName: 'settings'),
      ),
    );
    gh.lazySingleton<_i130.OfflineCache>(
      () => offlineModule.offlineCache(
        gh<_i130.KeyValueStorage>(instanceName: 'offline_cache'),
      ),
    );
    gh.lazySingleton<_i903.VisitLocalDataSource>(
      () => _i598.VisitLocalDataSourceImpl(
        gh<_i130.KeyValueStorage>(instanceName: 'places'),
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
    gh.lazySingleton<_i611.IVisitRepository>(
      () => _i171.VisitRepositoryImpl(
        gh<_i903.VisitLocalDataSource>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.factory<_i608.ClearPlace>(
      () => _i608.ClearPlace(gh<_i611.IVisitRepository>()),
    );
    gh.factory<_i211.GetPlaceLog>(
      () => _i211.GetPlaceLog(gh<_i611.IVisitRepository>()),
    );
    gh.factory<_i655.ClearOfflineData>(
      () => _i655.ClearOfflineData(gh<_i130.OfflineCache>()),
    );
    gh.lazySingleton<_i130.LocalDataEraser>(
      () => dataErasureModule.userDataEraserFor(
        gh<_i130.KeyValueStorageFactory>(),
        gh<_i130.AppLogger>(),
      ),
      instanceName: 'user_data_eraser',
    );
    gh.lazySingleton<_i834.CounterLocalDataSource>(
      () => _i704.CounterLocalDataSourceImpl(
        gh<_i130.KeyValueStorage>(instanceName: 'counter'),
      ),
    );
    gh.lazySingleton<_i863.IMapRepository>(
      () => _i345.MapRepositoryImpl(
        gh<_i729.MapAssetSource>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.factory<_i555.MarkPlace>(
      () => _i555.MarkPlace(
        gh<_i611.IVisitRepository>(),
        gh<_i130.Clock>(),
        gh<_i130.IdGenerator>(),
      ),
    );
    gh.lazySingleton<_i918.ISettingsRepository>(
      () => _i347.SettingsRepositoryImpl(
        gh<_i491.SettingsLocalDataSource>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.factory<_i804.OfflineDataBloc>(
      () => _i804.OfflineDataBloc(gh<_i655.ClearOfflineData>()),
    );
    gh.factory<_i952.LoadMap>(() => _i952.LoadMap(gh<_i863.IMapRepository>()));
    gh.lazySingleton<_i130.LocalDataEraser>(
      () => dataErasureModule.localDataEraser(
        gh<_i130.KeyValueStorageFactory>(),
        gh<_i130.SecureStorage>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.factory<_i845.GetSettings>(
      () => _i845.GetSettings(gh<_i918.ISettingsRepository>()),
    );
    gh.factory<_i969.UpdateLocalePreference>(
      () => _i969.UpdateLocalePreference(gh<_i918.ISettingsRepository>()),
    );
    gh.factory<_i843.UpdateThemePreference>(
      () => _i843.UpdateThemePreference(gh<_i918.ISettingsRepository>()),
    );
    gh.lazySingleton<_i41.ICounterRepository>(
      () => _i55.CounterRepositoryImpl(
        gh<_i834.CounterLocalDataSource>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.dio(
        gh<_i784.AppConfig>(),
        gh<_i130.AccessTokenProvider>(),
        gh<_i130.TokenRefresher>(),
        gh<_i130.SessionExpiryListener>(),
        gh<_i130.AppLogger>(),
      ),
    );
    gh.singleton<_i116.SessionDataCleaner>(
      () => _i116.SessionDataCleaner(
        gh<_i130.SessionStatus>(),
        gh<_i130.LocalDataEraser>(instanceName: 'user_data_eraser'),
        gh<_i130.AppLogger>(),
      ),
      dispose: (i) => i.dispose(),
    );
    gh.factory<_i1029.PlacesBloc>(
      () => _i1029.PlacesBloc(
        gh<_i952.LoadMap>(),
        gh<_i211.GetPlaceLog>(),
        gh<_i555.MarkPlace>(),
        gh<_i608.ClearPlace>(),
      ),
    );
    gh.factory<_i815.SettingsBloc>(
      () => _i815.SettingsBloc(
        gh<_i845.GetSettings>(),
        gh<_i843.UpdateThemePreference>(),
        gh<_i969.UpdateLocalePreference>(),
      ),
    );
    gh.factory<_i270.DecrementCounter>(
      () => _i270.DecrementCounter(gh<_i41.ICounterRepository>()),
    );
    gh.factory<_i214.GetCounter>(
      () => _i214.GetCounter(gh<_i41.ICounterRepository>()),
    );
    gh.factory<_i261.IncrementCounter>(
      () => _i261.IncrementCounter(gh<_i41.ICounterRepository>()),
    );
    gh.lazySingleton<_i864.PostsApi>(
      () => postsDataModule.postsApi(gh<_i361.Dio>()),
    );
    gh.factory<_i405.CounterBloc>(
      () => _i405.CounterBloc(
        gh<_i214.GetCounter>(),
        gh<_i261.IncrementCounter>(),
        gh<_i270.DecrementCounter>(),
      ),
    );
    gh.lazySingleton<_i60.PostsRemoteDataSource>(
      () => _i280.PostsRemoteDataSourceImpl(gh<_i864.PostsApi>()),
    );
    gh.lazySingleton<_i255.IPostsRepository>(
      () => _i775.PostsRepositoryImpl(
        gh<_i60.PostsRemoteDataSource>(),
        gh<_i130.OfflineCache>(),
        gh<_i130.OfflinePolicy>(),
        gh<_i130.AppLogger>(),
        gh<_i130.Clock>(),
      ),
    );
    gh.factory<_i561.GetPosts>(
      () => _i561.GetPosts(gh<_i255.IPostsRepository>()),
    );
    gh.factory<_i83.PostsBloc>(() => _i83.PostsBloc(gh<_i561.GetPosts>()));
    return this;
  }
}

class _$PlacesDataModule extends _i12.PlacesDataModule {}

class _$AppInfoModule extends _i43.AppInfoModule {}

class _$OfflineModule extends _i396.OfflineModule {}

class _$SessionModule extends _i977.SessionModule {}

class _$TimeModule extends _i642.TimeModule {}

class _$ReportingModule extends _i237.ReportingModule {}

class _$SettingsDataModule extends _i709.SettingsDataModule {}

class _$LoggingModule extends _i547.LoggingModule {}

class _$CounterDataModule extends _i489.CounterDataModule {}

class _$DataErasureModule extends _i1030.DataErasureModule {}

class _$NetworkModule extends _i256.NetworkModule {}

class _$PostsDataModule extends _i58.PostsDataModule {}
