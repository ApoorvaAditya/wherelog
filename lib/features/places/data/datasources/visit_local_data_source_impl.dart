import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/features/places/data/datasources/visit_local_data_source.dart';
import 'package:wherelog/features/places/data/models/visit_record_model.dart';
import 'package:wherelog/features/places/data/places_data_module.dart';

/// [VisitLocalDataSource] that keeps every record, as one JSON list, under
/// [recordsKey] of the places feature's own [KeyValueStorage].
@LazySingleton(as: VisitLocalDataSource)
final class VisitLocalDataSourceImpl implements VisitLocalDataSource {
  /// Creates the data source on top of the places feature's [_storage].
  new(@Named(placesStorage) this._storage);

  /// The key the record list is stored under.
  static const String recordsKey = 'records';

  final KeyValueStorage _storage;

  @override
  Future<Either<StorageFailure, StoredVisitRecords>> getRecords() async =>
      (await _storage.read(recordsKey)).flatMap(
        (stored) => switch (stored) {
          None() => right(const StoredVisitRecords(models: [], unreadable: 0)),
          Some(value: final raw) => decodeJsonList(raw).match(
            () => left(const StorageFailure.corrupted()),
            (items) {
              final models = <Option<VisitRecordModel>>[
                for (final item in items)
                  switch (item) {
                    final Map<String, dynamic> json => Option.tryCatch(
                      () => VisitRecordModel.fromJson(json),
                    ),
                    _ => const None(),
                  },
              ];
              final readable = [
                for (final model in models)
                  if (model case Some(:final value)) value,
              ];
              return right(
                StoredVisitRecords(
                  models: readable,
                  unreadable: items.length - readable.length,
                ),
              );
            },
          ),
        },
      );

  @override
  Future<Either<StorageFailure, Unit>> saveRecords(
    List<VisitRecordModel> models,
  ) => _storage.write(
    recordsKey,
    jsonEncode([for (final model in models) model.toJson()]),
  );
}
