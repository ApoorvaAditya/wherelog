import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/features/places/domain/failures/sync_failure.dart';
import 'package:wherelog/features/places/domain/repositories/i_sync_remote.dart';
import 'package:wherelog/features/places/domain/repositories/i_visit_repository.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/services/record_merge.dart';

part 'sync_visits.freezed.dart';

/// What a sync did.
@freezed
abstract class SyncReport with _$SyncReport {
  /// [pulled] marks came from the server, [pushed] went to it, and [log] is
  /// what this device shows now.
  const factory({
    required int pulled,
    required int pushed,
    required PlaceLog log,
  }) = _SyncReport;
}

/// Syncs this device's marks with the server: the mark changed last wins.
///
/// The server is read first, then this device, so an edit made while the
/// server answers is merged rather than lost.
@injectable
class SyncVisits implements UseCase<SyncFailure, SyncReport, NoParams> {
  /// Creates the use case.
  const new(this._local, this._remote);

  final IVisitRepository _local;
  final ISyncRemote _remote;

  @override
  Future<Either<SyncFailure, SyncReport>> call(NoParams params) async {
    final remote = await _remote.pull();
    final local = await _local.getRecords();
    return switch ((remote, local)) {
      (Left(value: final failure), _) => left(failure),
      (_, Left(value: final failure)) => left(SyncFailure.storage(failure)),
      (Right(value: final remote), Right(value: final local)) => await _merge(
        RecordMerge.of(local: local, remote: remote),
      ),
    };
  }

  Future<Either<SyncFailure, SyncReport>> _merge(RecordMerge merge) async {
    if (merge.pulled > 0) {
      final saved = await _local.saveRecords(merge.records);
      if (saved case Left(value: final failure)) {
        return left(SyncFailure.storage(failure));
      }
    }
    if (merge.toPush.isNotEmpty) {
      final pushed = await _remote.push(merge.toPush);
      if (pushed case Left(value: final failure)) return left(failure);
    }
    return right(
      SyncReport(
        pulled: merge.pulled,
        pushed: merge.toPush.length,
        log: PlaceLog.of(merge.records),
      ),
    );
  }
}
