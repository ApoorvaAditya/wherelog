import 'dart:convert';

import 'package:app_auth/app_auth.dart';
import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pocketbase/pocketbase.dart';
import 'package:wherelog/config/app_config.dart';
import 'package:wherelog/features/places/data/datasources/no_sync_remote.dart';
import 'package:wherelog/features/places/data/datasources/pocketbase_sync_remote.dart';
import 'package:wherelog/infrastructure/sync/pocketbase_auth_service.dart';
import 'package:wherelog/infrastructure/sync/sync_module.dart';
import 'package:wherelog/infrastructure/sync/sync_server.dart';

import '../../helpers/pocketbase_server.dart';

class _MockLogger extends Mock implements AppLogger;

class _Module extends SyncModule;

class _ServerModule extends SyncServerModule;

HttpUrl _url() =>
    HttpUrl.create('https://sync.example.com').getOrElse((f) => fail('$f'));

void main() {
  late FakeStorage secure;

  setUp(() => secure = FakeStorage());

  test('no address is no server', () async {
    expect(await openSyncServer(const None(), secure), isA<NoSyncServer>());
  });

  test('restores the last sign-in, and keeps the next one', () async {
    secure.data[syncSessionKey] = jsonEncode({
      'token': validToken,
      'model': userRecord(),
    });
    final server = await openSyncServer(Some(_url()), secure);
    final client = switch (server) {
      PocketBaseServer(:final client) => client,
      NoSyncServer() => fail('no server'),
    };
    expect(client.baseURL, 'https://sync.example.com');
    expect(client.authStore.isValid, isTrue);
    expect(client.authStore.record?.id, 'user12345');

    client.authStore.clear();
    await Future<void>.delayed(Duration.zero);
    expect(secure.data.containsKey(syncSessionKey), isFalse);

    client.authStore.save(validToken, RecordModel.fromJson(userRecord()));
    await Future<void>.delayed(Duration.zero);
    expect(secure.data[syncSessionKey], contains(validToken));
  });

  test('a sign-in that cannot be read starts signed out', () async {
    secure.readFailure = const Some(StorageFailure.unavailable());
    final server = await openSyncServer(Some(_url()), secure);
    expect(switch (server) {
      PocketBaseServer(:final client) => client.authStore.isValid,
      NoSyncServer() => true,
    }, isFalse);
  });

  test('the module opens the configured server', () async {
    final config = AppConfig.parse(
      appEnv: '',
      apiBaseUrl: '',
      sentryDsn: '',
      syncUrl: 'https://sync.example.com',
    ).getOrElse((f) => fail('$f'));
    expect(
      await _ServerModule().syncServer(config, secure),
      isA<PocketBaseServer>(),
    );
  });

  test('sign-in and sync follow the server, or stay on the device', () {
    final logger = _MockLogger();
    final module = _Module();
    const none = NoSyncServer();
    final pocketBase = PocketBaseServer(PocketBase('https://sync.example.com'));
    expect(module.authService(none, logger), isA<NoAuthService>());
    expect(module.syncRemote(none, logger), isA<NoSyncRemote>());
    expect(
      module.authService(pocketBase, logger),
      isA<PocketBaseAuthService>(),
    );
    expect(module.syncRemote(pocketBase, logger), isA<PocketBaseSyncRemote>());
    expect(module.authService(none, logger), isA<AuthService>());
  });
}
