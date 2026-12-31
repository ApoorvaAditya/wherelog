import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wherelog/features/places/domain/entities/visit_record.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';

part 'record_merge.freezed.dart';

/// The outcome of merging this device's marks with the server's.
@freezed
abstract class RecordMerge with _$RecordMerge {
  /// [records] are the marks to keep here; [toPush] the ones the server
  /// lacks or has older; [pulled] how many came from the server.
  const factory({
    required List<VisitRecord> records,
    required List<VisitRecord> toPush,
    required int pulled,
  }) = _RecordMerge;

  /// Merges by place: the mark changed last wins, and on a tie this
  /// device's. A clear is a change like any other, so it wins over an older
  /// mark.
  factory of({
    required List<VisitRecord> local,
    required List<VisitRecord> remote,
  }) {
    final mine = _latestByPlace(local);
    final theirs = _latestByPlace(remote);
    final records = <VisitRecord>[];
    final toPush = <VisitRecord>[];
    var pulled = 0;
    for (final place in {...mine.keys, ...theirs.keys}) {
      final here = mine[place];
      final there = theirs[place];
      final keepHere =
          here != null &&
          (there == null || !there.updatedAt.isAfter(here.updatedAt));
      if (keepHere) {
        records.add(here);
        if (there != here) toPush.add(here);
      } else if (there != null) {
        records.add(there);
        if (there != here) pulled++;
      }
    }
    return RecordMerge(records: records, toPush: toPush, pulled: pulled);
  }

  static Map<PlaceRef, VisitRecord> _latestByPlace(List<VisitRecord> records) {
    final latest = <PlaceRef, VisitRecord>{};
    for (final record in records) {
      final kept = latest[record.place];
      if (kept == null || record.updatedAt.isAfter(kept.updatedAt)) {
        latest[record.place] = record;
      }
    }
    return latest;
  }
}
