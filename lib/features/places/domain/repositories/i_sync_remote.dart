import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:wherelog/features/places/domain/entities/visit_record.dart';
import 'package:wherelog/features/places/domain/failures/sync_failure.dart';

/// The signed-in person's marks on the sync server.
abstract interface class ISyncRemote {
  /// Every mark on the server, cleared ones included.
  @useResult
  Future<Either<SyncFailure, List<VisitRecord>>> pull();

  /// Saves [records] on the server, replacing its mark of the same place.
  @useResult
  Future<Either<SyncFailure, Unit>> push(List<VisitRecord> records);
}
