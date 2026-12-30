import 'package:app_auth/app_auth.dart';
import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/features/places/data/datasources/no_sync_remote.dart';
import 'package:wherelog/features/places/data/datasources/pocketbase_sync_remote.dart';
import 'package:wherelog/features/places/domain/repositories/i_sync_remote.dart';
import 'package:wherelog/infrastructure/sync/pocketbase_auth_service.dart';
import 'package:wherelog/infrastructure/sync/sync_server.dart';

/// Sign-in and sync for the server this build talks to, or stand-ins that
/// keep everything on the device when it has none.
@module
abstract class SyncModule {
  /// Signs in to the sync server.
  @lazySingleton
  AuthService authService(SyncServer server, AppLogger logger) =>
      switch (server) {
        NoSyncServer() => const NoAuthService(),
        PocketBaseServer(:final client) => PocketBaseAuthService(
          client,
          logger,
        ),
      };

  /// The signed-in person's marks on the sync server.
  @lazySingleton
  ISyncRemote syncRemote(SyncServer server, AppLogger logger) =>
      switch (server) {
        NoSyncServer() => const NoSyncRemote(),
        PocketBaseServer(:final client) => PocketBaseSyncRemote(client, logger),
      };
}
