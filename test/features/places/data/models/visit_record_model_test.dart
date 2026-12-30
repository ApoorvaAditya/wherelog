import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wherelog/features/places/data/models/visit_record_model.dart';
import 'package:wherelog/features/places/domain/entities/visit_record.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';

import '../../../../helpers/places_fixtures.dart';

void main() {
  final date = CalendarDate.parse('2026-07-04').getOrElse((f) => fail('$f'));
  final record = recordOf(
    chicago,
    VisitLevel.stayedOvernight,
    date: Some(date),
    source: VisitSource.detected,
  );
  final model = VisitRecordModel.fromDomain(record);

  test('wire codes of levels and sources are pinned', () {
    expect(VisitLevel.values.map(VisitRecordModel.levelCode), [
      'airport_only',
      'passed_through',
      'visited',
      'stayed_overnight',
      'lived',
    ]);
    expect(VisitSource.values.map(VisitRecordModel.sourceCode), [
      'manual',
      'detected',
    ]);
  });

  test('stores a record in its wire form', () {
    expect(model.toJson(), {
      'id': record.id.value,
      'place': 'city:4887398@us-county:17031',
      'level': 'stayed_overnight',
      'source': 'detected',
      'updatedAt': '2026-12-29T12:00:00.000Z',
      'date': '2026-07-04',
      'removed': null,
    });
  });

  test('a cleared record keeps that it was cleared', () {
    final cleared = recordOf(
      france,
      VisitLevel.visited,
    ).copyWith(removed: true);
    final json = VisitRecordModel.fromDomain(cleared).toJson();
    expect(json['removed'], isTrue);
    expect(VisitRecordModel.fromJson(json).toDomain(), Some(cleared));
  });

  test('round-trips a record, with and without a date', () {
    expect(VisitRecordModel.fromJson(model.toJson()).toDomain(), Some(record));
    final undated = recordOf(france, VisitLevel.visited);
    expect(VisitRecordModel.fromDomain(undated).toDomain(), Some(undated));
  });

  for (final (field, value) in [
    ('id', 'not-a-uuid'),
    ('place', 'planet:earth'),
    ('level', 'Lived'),
    ('source', 'imported'),
    ('updatedAt', 'yesterday'),
    ('updatedAt', '2026-12-29T12:00:00'),
    ('date', '2026-02-30'),
  ]) {
    test('rejects an invalid $field ("$value")', () {
      final json = {...model.toJson(), field: value};
      expect(VisitRecordModel.fromJson(json).toDomain(), const None());
    });
  }
}
