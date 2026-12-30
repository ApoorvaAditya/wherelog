import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wherelog/infrastructure/storage/flutter_secure_storage_impl.dart';

/// The real platform keystore (Keychain, Keystore, libsecret, ...): write,
/// read, delete and clear a secret. Device-only; the unit tests mock the
/// plugin, so this is what proves the platform setup (entitlements,
/// permissions) is right.
///
/// It runs inside `app_test.dart`, after the app flow, and not as a file of
/// its own: a desktop run of a file this quick ends before the test runner
/// starts listening, and the runner then reports that no tests were found.
void defineKeystoreTest() {
  testWidgets('secrets round-trip through the real keystore', (_) async {
    final SecureStorage storage = FlutterSecureStorageImpl.create();
    const key = 'integration_test/secret';
    expect(
      await storage.read(key),
      right<StorageFailure, Option<String>>(const None()),
    );

    expect(
      await storage.write(key, 's3cret'),
      right<StorageFailure, Unit>(unit),
    );
    expect(
      await storage.read(key),
      right<StorageFailure, Option<String>>(const Some('s3cret')),
    );

    expect(
      await storage.write(key, 'rotated'),
      right<StorageFailure, Unit>(unit),
    );
    expect(
      await storage.read(key),
      right<StorageFailure, Option<String>>(const Some('rotated')),
    );

    expect(await storage.delete(key), right<StorageFailure, Unit>(unit));
    expect(
      await storage.read(key),
      right<StorageFailure, Option<String>>(const None()),
    );
  });
}
