import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:pocketbase/pocketbase.dart';
import 'package:wherelog/config/app_config.dart';

/// The sync server this build talks to, if it has one.
sealed class SyncServer {
  const new();
}

/// A build without a sync server: marks stay on the device.
final class NoSyncServer extends SyncServer {
  /// Creates the value.
  const new();
}

/// A PocketBase server, with the sign-in restored from the last run.
final class PocketBaseServer extends SyncServer {
  /// Talks to the server through [client].
  const new(this.client);

  /// The PocketBase client.
  final PocketBase client;
}

/// Where the sign-in to the sync server is kept between runs.
const String syncSessionKey = 'sync_session';

/// Opens the sync server named in the build's config.
@module
abstract class SyncServerModule {
  /// The server, with the saved sign-in loaded before the app starts.
  @preResolve
  @singleton
  Future<SyncServer> syncServer(AppConfig config, SecureStorage secure) =>
      openSyncServer(config.syncUrl, secure);
}

/// Opens [url] with the sign-in kept in [secure], or no server for `None`.
/// A sign-in that cannot be read starts signed out.
@visibleForTesting
Future<SyncServer> openSyncServer(
  Option<HttpUrl> url,
  SecureStorage secure, {
  http.Client Function()? httpClient,
}) async {
  switch (url) {
    case None():
      return const NoSyncServer();
    case Some(value: final url):
      final saved = (await secure.read(syncSessionKey))
          .getOrElse((_) => const None());
      final store = AsyncAuthStore(
        initial: saved.toNullable(),
        save: (data) async {
          final _ = await secure.write(syncSessionKey, data);
        },
        clear: () async {
          final _ = await secure.delete(syncSessionKey);
        },
      );
      return PocketBaseServer(
        PocketBase(
          url.toString(),
          authStore: store,
          httpClientFactory: httpClient,
        ),
      );
  }
}
