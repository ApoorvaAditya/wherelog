import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/features/places/data/models/detected_place_model.dart';
import 'package:wherelog/features/places/data/places_data_module.dart';
import 'package:wherelog/features/places/domain/entities/detected_place.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/repositories/i_detection_repository.dart';

/// [IDetectionRepository] in the places storage. Entries that no longer
/// parse are dropped (and logged), so one bad entry never hides the rest.
@LazySingleton(as: IDetectionRepository)
final class DetectionRepositoryImpl implements IDetectionRepository {
  /// Creates the repository.
  new(@Named(placesStorage) this._storage, this._logger);

  /// Where the places waiting for review are kept.
  static const String pendingKey = 'detected';

  /// Where the on or off switch is kept.
  static const String onKey = 'detecting';

  final KeyValueStorage _storage;
  final AppLogger _logger;

  @override
  Future<Either<VisitFailure, List<DetectedPlace>>> pending() async =>
      (await _storage.read(pendingKey))
          .mapLeft(_failureOf)
          .flatMap(
            (stored) => switch (stored) {
              None() => right(const <DetectedPlace>[]),
              Some(value: final raw) => decodeJsonList(raw).match(
                () => left(const VisitFailure.corruptedData()),
                (items) {
                  final places = [
                    for (final item in items)
                      if (_parse(item) case Some(:final value)) value,
                  ];
                  if (places.length < items.length) {
                    _logger.warning(
                      'Dropped unreadable detected places',
                      fields: {'count': items.length - places.length},
                    );
                  }
                  return right(places);
                },
              ),
            },
          );

  static Option<DetectedPlace> _parse(Object? item) => switch (item) {
    final Map<String, dynamic> json => Option.tryCatch(
      () => DetectedPlaceModel.fromJson(json),
    ).flatMap((model) => model.toDomain()),
    _ => const None(),
  };

  @override
  Future<Either<VisitFailure, Unit>> savePending(
    List<DetectedPlace> places,
  ) async => (await _storage.write(
    pendingKey,
    jsonEncode([
      for (final place in places) DetectedPlaceModel.fromDomain(place).toJson(),
    ]),
  )).mapLeft(_failureOf);

  @override
  Future<Either<VisitFailure, bool>> isOn() async =>
      (await _storage.read(onKey))
          .mapLeft(_failureOf)
          .map((stored) => stored == const Some('on'));

  @override
  Future<Either<VisitFailure, Unit>> setOn({required bool on}) async =>
      (await _storage.write(onKey, on ? 'on' : 'off')).mapLeft(_failureOf);

  VisitFailure _failureOf(StorageFailure failure) {
    _logger.error('Detected places storage failed: $failure');
    return switch (failure) {
      StorageUnavailable() => const VisitFailure.storage(),
      StorageCorrupted() => const VisitFailure.corruptedData(),
    };
  }
}
