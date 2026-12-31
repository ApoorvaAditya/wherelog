import 'package:flutter_test/flutter_test.dart';
import 'package:wherelog/features/places/domain/entities/visit_record.dart';
import 'package:wherelog/features/places/domain/services/record_merge.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';

import '../../../../helpers/places_fixtures.dart';

VisitRecord _later(VisitRecord record, int minutes) =>
    record.copyWith(updatedAt: fixtureTime.add(Duration(minutes: minutes)));

void main() {
  final chicagoHere = recordOf(chicago, VisitLevel.lived);
  final franceHere = recordOf(france, VisitLevel.visited, n: 2);

  test('the same marks on both sides change nothing', () {
    final merge = RecordMerge.of(
      local: [chicagoHere, franceHere],
      remote: [chicagoHere, franceHere],
    );
    expect(merge.records, [chicagoHere, franceHere]);
    expect(merge.toPush, isEmpty);
    expect(merge.pulled, 0);
  });

  test('marks only here are pushed, marks only there are pulled', () {
    final merge = RecordMerge.of(local: [chicagoHere], remote: [franceHere]);
    expect(merge.records, [chicagoHere, franceHere]);
    expect(merge.toPush, [chicagoHere]);
    expect(merge.pulled, 1);
  });

  test('the mark changed last wins, whichever side it is on', () {
    final chicagoThere = _later(recordOf(chicago, VisitLevel.visited, n: 9), 5);
    final franceLater = _later(franceHere.copyWith(removed: true), 5);
    final merge = RecordMerge.of(
      local: [chicagoHere, franceLater],
      remote: [chicagoThere, franceHere],
    );
    expect(merge.records, [chicagoThere, franceLater]);
    expect(merge.toPush, [franceLater]);
    expect(merge.pulled, 1);
  });

  test('on a tie this device wins', () {
    final chicagoThere = recordOf(chicago, VisitLevel.visited, n: 9);
    final merge = RecordMerge.of(local: [chicagoHere], remote: [chicagoThere]);
    expect(merge.records, [chicagoHere]);
    expect(merge.toPush, [chicagoHere]);
  });

  test('two marks of one place on a side count as the later one', () {
    final older = recordOf(chicago, VisitLevel.visited, n: 3);
    final merge = RecordMerge.of(
      local: const [],
      remote: [_later(chicagoHere, 1), older],
    );
    expect(merge.records, [_later(chicagoHere, 1)]);
  });
}
