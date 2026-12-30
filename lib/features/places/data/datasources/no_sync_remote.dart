import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/features/places/domain/entities/visit_record.dart';
import 'package:wherelog/features/places/domain/failures/sync_failure.dart';
import 'package:wherelog/features/places/domain/repositories/i_sync_remote.dart';

/// [ISyncRemote] for a build with no sync server: nobody can be signed in,
/// so every sync stops there and the marks stay on this device.
@LazySingleton(as: ISyncRemote)
final class NoSyncRemote implements ISyncRemote {
  /// Creates the remote.
  const new();

  @override
  Future<Either<SyncFailure, List<VisitRecord>>> pull() async =>
      left(const SyncFailure.notSignedIn());

  @override
  Future<Either<SyncFailure, Unit>> push(List<VisitRecord> records) async =>
      left(const SyncFailure.notSignedIn());
}
