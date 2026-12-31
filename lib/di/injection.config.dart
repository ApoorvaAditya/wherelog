// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:app_auth/app_auth.dart' as _i267;
import 'package:app_core/app_core.dart' as _i130;
import 'package:app_share/app_share.dart' as _i288;
import 'package:dio/dio.dart' as _i361;
import 'package:flutter/services.dart' as _i281;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:wherelog/config/app_config.dart' as _i784;
import 'package:wherelog/features/account/presentation/bloc/account_bloc.dart'
    as _i114;
import 'package:wherelog/features/offline_data/application/clear_offline_data.dart'
    as _i655;
import 'package:wherelog/features/offline_data/presentation/bloc/offline_data_bloc.dart'
    as _i804;
import 'package:wherelog/features/places/application/clear_place.dart' as _i608;
import 'package:wherelog/features/places/application/detect_place.dart'
    as _i741;
import 'package:wherelog/features/places/application/detection_use_cases.dart'
    as _i843;
import 'package:wherelog/features/places/application/get_place_log.dart'
    as _i211;
import 'package:wherelog/features/places/application/get_place_milestones.dart'
    as _i249;
import 'package:wherelog/features/places/application/get_place_stats.dart'
    as _i917;
import 'package:wherelog/features/places/application/load_map.dart' as _i952;
import 'package:wherelog/features/places/application/load_region_countries.dart'
    as _i166;
import 'package:wherelog/features/places/application/locate_place.dart'
    as _i1073;
import 'package:wherelog/features/places/application/mark_place.dart' as _i555;
import 'package:wherelog/features/places/application/share_print.dart' as _i783;
import 'package:wherelog/features/places/application/sync_visits.dart' as _i914;
import 'package:wherelog/features/places/data/datasources/geolocator_location_source.dart'
    as _i841;
import 'package:wherelog/features/places/data/datasources/map_asset_source.dart'
    as _i729;
import 'package:wherelog/features/places/data/datasources/visit_local_data_source.dart'
    as _i903;
import 'package:wherelog/features/places/data/datasources/visit_local_data_source_impl.dart'
    as _i598;
import 'package:wherelog/features/places/data/places_data_module.dart' as _i12;
import 'package:wherelog/features/places/data/repositories/detection_repository_impl.dart'
    as _i205;
import 'package:wherelog/features/places/data/repositories/map_repository_impl.dart'
    as _i345;
import 'package:wherelog/features/places/data/repositories/visit_repository_impl.dart'
    as _i171;
import 'package:wherelog/features/places/domain/repositories/i_detection_repository.dart'
    as _i945;
import 'package:wherelog/features/places/domain/repositories/i_location_source.dart'
    as _i22;
import 'package:wherelog/features/places/domain/repositories/i_map_repository.dart'
    as _i863;
import 'package:wherelog/features/places/domain/repositories/i_sync_remote.dart'
    as _i317;
import 'package:wherelog/features/places/domain/repositories/i_visit_repository.dart'
    as _i611;
import 'package:wherelog/features/places/presentation/bloc/detection_bloc.dart'
    as _i812;
import 'package:wherelog/features/places/presentation/bloc/milestones_bloc.dart'
    as _i321;
import 'package:wherelog/features/places/presentation/bloc/places_bloc.dart'
    as _i1029;
import 'package:wherelog/features/places/presentation/bloc/print_bloc.dart'
    as _i283;
import 'package:wherelog/features/places/presentation/bloc/stats_bloc.dart'
    as _i968;
import 'package:wherelog/features/places/presentation/bloc/sync_bloc.dart'
    as _i671;
import 'package:wherelog/features/settings/application/get_settings.dart'
    as _i845;
import 'package:wherelog/features/settings/application/update_locale_preference.dart'
    as _i969;
import 'package:wherelog/features/settings/application/update_theme_preference.dart'
    as _i844;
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
import 'package:wherelog/infrastructure/network/network_module.dart' as _i255;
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
import 'package:wherelog/infrastructure/sync/sync_module.dart' as _i510;
import 'package:wherelog/infrastructure/sync/sync_server.dart' as _i623;
import 'package:wherelog/infrastructure/time/time_module.dart' as _i642;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    await _i288.AppSharePackageModule().init(gh);
    final placesDataModule = _$PlacesDataModule();
    final appInfoModule = _$AppInfoModule();
    final offlineModule = _$OfflineModule();
    final sessionModule = _$SessionModule();
    final timeModule = _$TimeModule();
    final reportingModule = _$ReportingModule();
    final settingsDataModule = _$SettingsDataModule();
    final loggingModule = _$LoggingModule();
    final syncServerModule = _$SyncServerModule();
    final dataErasureModule = _$DataErasureModule();
    final syncModule = _$SyncModule();
    final networkModule = _$NetworkModule();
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
    gh.factory<_i783.SharePrint>(
      () => _i783.SharePrint(gh<_i288.ShareService>()),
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
    gh.lazySingleton<_i22.ILocationSource>(
      () => _i841.GeolocatorLocationSource(),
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
    await gh.singletonAsync<_i623.SyncServer>(
      () => syncServerModule.syncServer(
        gh<_i784.AppConfig>(),
        gh<_i130.SecureStorage>(),
      ),
      preResolve: true,
    );
    gh.lazySingleton<_i729.MapAssetSource>(
      () => _i729.BundleMapAssetSource(gh<_i281.AssetBundle>()),
    );
    gh.lazySingleton<_i130.AccessTokenProvider>(
      () => _i641.SecureStorageAccessTokenProvider(gh<_i130.SecureStorage>()),
    );
    gh.factory<_i843.RequestLocationAccess>(
      () => _i843.RequestLocationAccess(gh<_i22.ILocationSource>()),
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
    gh.factory<_i211.GetPlaceLog>(
      () => _i211.GetPlaceLog(gh<_i611.IVisitRepository>()),
    );
    gh.lazySingleton<_i945.IDetectionRepository>(
      () => _i205.DetectionRepositoryImpl(
        gh<_i130.KeyValueStorage>(instanceName: 'places'),
        gh<_i130.AppLogger>(),
      ),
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
    gh.factory<_i843.GetDetection>(
      () => _i843.GetDetection(gh<_i945.IDetectionRepository>()),
    );
    gh.factory<_i843.SetDetecting>(
      () => _i843.SetDetecting(gh<_i945.IDetectionRepository>()),
    );
    gh.factory<_i843.DismissDetectedPlace>(
      () => _i843.DismissDetectedPlace(gh<_i945.IDetectionRepository>()),
    );
    gh.factory<_i249.GetPlaceMilestones>(
      () => _i249.GetPlaceMilestones(gh<_i211.GetPlaceLog>()),
    );
    gh.factory<_i917.GetPlaceStats>(
      () => _i917.GetPlaceStats(gh<_i211.GetPlaceLog>()),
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
    gh.factory<_i608.ClearPlace>(
      () => _i608.ClearPlace(gh<_i611.IVisitRepository>(), gh<_i130.Clock>()),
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
    gh.factory<_i166.LoadRegionCountries>(
      () => _i166.LoadRegionCountries(gh<_i863.IMapRepository>()),
    );
    gh.lazySingleton<_i267.AuthService>(
      () =>
          syncModule.authService(gh<_i623.SyncServer>(), gh<_i130.AppLogger>()),
    );
    gh.lazySingleton<_i317.ISyncRemote>(
      () =>
          syncModule.syncRemote(gh<_i623.SyncServer>(), gh<_i130.AppLogger>()),
    );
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
    gh.factory<_i844.UpdateThemePreference>(
      () => _i844.UpdateThemePreference(gh<_i918.ISettingsRepository>()),
    );
    gh.factory<_i1073.LocatePlace>(
      () => _i1073.LocatePlace(gh<_i863.IMapRepository>()),
    );
    gh.factory<_i741.DetectPlace>(
      () => _i741.DetectPlace(
        gh<_i1073.LocatePlace>(),
        gh<_i211.GetPlaceLog>(),
        gh<_i945.IDetectionRepository>(),
        gh<_i130.Clock>(),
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
    gh.factory<_i968.StatsBloc>(
      () => _i968.StatsBloc(gh<_i917.GetPlaceStats>()),
    );
    gh.factory<_i843.ConfirmDetectedPlace>(
      () => _i843.ConfirmDetectedPlace(
        gh<_i555.MarkPlace>(),
        gh<_i945.IDetectionRepository>(),
      ),
    );
    gh.factory<_i321.MilestonesBloc>(
      () => _i321.MilestonesBloc(gh<_i249.GetPlaceMilestones>()),
    );
    gh.factory<_i1029.PlacesBloc>(
      () => _i1029.PlacesBloc(
        gh<_i952.LoadMap>(),
        gh<_i211.GetPlaceLog>(),
        gh<_i555.MarkPlace>(),
        gh<_i608.ClearPlace>(),
        gh<_i166.LoadRegionCountries>(),
      ),
    );
    gh.factory<_i114.AccountBloc>(
      () => _i114.AccountBloc(gh<_i267.AuthService>(), gh<_i784.AppConfig>()),
    );
    gh.factory<_i283.PrintBloc>(
      () => _i283.PrintBloc(
        gh<_i952.LoadMap>(),
        gh<_i211.GetPlaceLog>(),
        gh<_i783.SharePrint>(),
      ),
    );
    gh.factory<_i914.SyncVisits>(
      () => _i914.SyncVisits(
        gh<_i611.IVisitRepository>(),
        gh<_i317.ISyncRemote>(),
      ),
    );
    gh.factory<_i815.SettingsBloc>(
      () => _i815.SettingsBloc(
        gh<_i845.GetSettings>(),
        gh<_i844.UpdateThemePreference>(),
        gh<_i969.UpdateLocalePreference>(),
      ),
    );
    gh.factory<_i843.WatchDetectedPlaces>(
      () => _i843.WatchDetectedPlaces(
        gh<_i22.ILocationSource>(),
        gh<_i741.DetectPlace>(),
      ),
    );
    gh.factory<_i812.DetectionBloc>(
      () => _i812.DetectionBloc(
        gh<_i843.GetDetection>(),
        gh<_i843.SetDetecting>(),
        gh<_i843.RequestLocationAccess>(),
        gh<_i843.WatchDetectedPlaces>(),
        gh<_i843.ConfirmDetectedPlace>(),
        gh<_i843.DismissDetectedPlace>(),
      ),
    );
    gh.factory<_i671.SyncBloc>(
      () => _i671.SyncBloc(gh<_i914.SyncVisits>(), gh<_i267.AuthService>()),
    );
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

class _$SyncServerModule extends _i623.SyncServerModule {}

class _$DataErasureModule extends _i1030.DataErasureModule {}

class _$SyncModule extends _i510.SyncModule {}

class _$NetworkModule extends _i255.NetworkModule {}
