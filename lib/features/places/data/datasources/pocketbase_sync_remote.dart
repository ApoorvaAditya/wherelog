import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:pocketbase/pocketbase.dart';
import 'package:wherelog/features/places/data/models/place_ref_codec.dart';
import 'package:wherelog/features/places/data/models/visit_record_model.dart';
import 'package:wherelog/features/places/domain/entities/visit_record.dart';
import 'package:wherelog/features/places/domain/failures/sync_failure.dart';
import 'package:wherelog/features/places/domain/repositories/i_sync_remote.dart';

/// The collection that holds everyone's marks, one row per person and
/// place (see `pocketbase/pb_migrations`).
const String visitsCollection = 'visits';

/// [ISyncRemote] over the signed-in person's rows in [visitsCollection].
/// Rows that no longer parse are skipped and logged. Never throws.
final class PocketBaseSyncRemote implements ISyncRemote {
  /// Syncs through [_client].
  const new(this._client, this._logger);

  final PocketBase _client;
  final AppLogger _logger;

  RecordService get _visits => _client.collection(visitsCollection);

  Option<String> get _userId =>
      Option.fromNullable(_client.authStore.record)
          .filter((_) => _client.authStore.isValid)
          .map((user) => user.id);

  @override
  Future<Either<SyncFailure, List<VisitRecord>>> pull() =>
      _signedIn('read the marks', (user) async {
        final rows = await _visits.getFullList(
          batch: 500,
          filter: _client.filter('user = {:user}', {'user': user}),
        );
        final records = [
          for (final row in rows)
            if (recordOf(row) case Some(:final value)) value,
        ];
        if (records.length < rows.length) {
          _logger.warning(
            'Skipped unreadable synced marks',
            fields: {'count': rows.length - records.length},
          );
        }
        return right(records);
      });

  @override
  Future<Either<SyncFailure, Unit>> push(List<VisitRecord> records) =>
      _signedIn('save the marks', (user) async {
        final existing = await _visits.getFullList(
          batch: 500,
          fields: 'id,place',
          filter: _client.filter('user = {:user}', {'user': user}),
        );
        final idOf = {
          for (final row in existing) row.getStringValue('place'): row.id,
        };
        for (final record in records) {
          final body = bodyOf(record, user);
          final _ = await switch (idOf[body['place']]) {
            final String id => _visits.update(id, body: body),
            null => _visits.create(body: body),
          };
        }
        return right(unit);
      });

  Future<Either<SyncFailure, T>> _signedIn<T>(
    String what,
    Future<Either<SyncFailure, T>> Function(String user) run,
  ) async {
    try {
      return await _userId.match(
        () => Future.syncValue(left(const SyncFailure.notSignedIn())),
        run,
      );
    } on ClientException catch (error) {
      return left(failureOf(error));
    } on Object catch (error, stackTrace) {
      _logger.error('Could not $what', error: error, stackTrace: stackTrace);
      return left(const SyncFailure.rejected());
    }
  }

  /// What [error] means for a sync.
  static SyncFailure failureOf(ClientException error) =>
      switch (error.statusCode) {
        0 || >= 500 => const SyncFailure.unavailable(),
        401 => const SyncFailure.notSignedIn(),
        _ => const SyncFailure.rejected(),
      };

  /// The row stored for [record], owned by [user].
  static Map<String, dynamic> bodyOf(VisitRecord record, String user) {
    final model = VisitRecordModel.fromDomain(record);
    return {
      'user': user,
      'uid': model.id,
      'place': PlaceRefCodec.encode(record.place),
      'level': model.level,
      'source': model.source,
      'date': model.date ?? '',
      'changed_at': model.updatedAt,
      'removed': record.removed,
    };
  }

  /// The record [row] stores, or `None` when a field does not parse.
  static Option<VisitRecord> recordOf(RecordModel row) {
    final date = row.getStringValue('date');
    return VisitRecordModel(
      id: row.getStringValue('uid'),
      place: row.getStringValue('place'),
      level: row.getStringValue('level'),
      source: row.getStringValue('source'),
      updatedAt: row.getStringValue('changed_at'),
      date: date.isEmpty ? null : date,
      removed: row.getBoolValue('removed'),
    ).toDomain();
  }
}
