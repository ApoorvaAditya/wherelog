import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:injectable/injectable.dart';
import 'package:wherelog/features/places/domain/repositories/i_location_source.dart';
import 'package:wherelog/features/places/domain/value_objects/geo_point.dart';

/// [ILocationSource] over `geolocator`: coarse fixes, only after the phone
/// has moved [distanceFilterMetres].
@LazySingleton(as: ILocationSource)
final class GeolocatorLocationSource implements ILocationSource {
  /// Uses the platform's location.
  new() : _platform = GeolocatorPlatform.instance, _target = null;

  /// Uses the given platform on the given target (tests).
  @visibleForTesting
  const new withPlatform(this._platform, {required this._target});

  /// How far the phone moves between fixes.
  static const int distanceFilterMetres = 5000;

  final GeolocatorPlatform _platform;
  final TargetPlatform? _target;

  @override
  Future<LocationAccess> requestAccess() async {
    try {
      if (!await _platform.isLocationServiceEnabled()) {
        return LocationAccess.unavailable;
      }
      final current = await _platform.checkPermission();
      final permission = current == LocationPermission.denied
          ? await _platform.requestPermission()
          : current;
      return switch (permission) {
        LocationPermission.always => LocationAccess.always,
        LocationPermission.whileInUse => LocationAccess.whileOpen,
        LocationPermission.denied ||
        LocationPermission.unableToDetermine => LocationAccess.denied,
        LocationPermission.deniedForever => LocationAccess.deniedForever,
      };
    } on Object {
      return LocationAccess.unavailable;
    }
  }

  @override
  Stream<GeoPoint> watch(LocationNotice notice) {
    final Stream<Position> positions;
    try {
      positions = _platform.getPositionStream(
        locationSettings: settingsFor(
          _target ?? defaultTargetPlatform,
          web: kIsWeb,
          notice: notice,
        ),
      );
    } on Object {
      return const Stream.empty();
    }
    return positions
        .transform(
          StreamTransformer<Position, Position>.fromHandlers(
            handleError: (_, _, sink) => sink.close(),
          ),
        )
        .expand(
          (position) => GeoPoint.create(
            position.latitude,
            position.longitude,
          ).match((_) => const <GeoPoint>[], (point) => [point]),
        );
  }

  /// Coarse, battery-light settings for [platform], reading in the
  /// background where the platform allows.
  static LocationSettings settingsFor(
    TargetPlatform platform, {
    required bool web,
    required LocationNotice notice,
  }) => switch (platform) {
    _ when web => const LocationSettings(
      accuracy: LocationAccuracy.low,
      distanceFilter: distanceFilterMetres,
    ),
    TargetPlatform.iOS => AppleSettings(
      accuracy: LocationAccuracy.reduced,
      distanceFilter: distanceFilterMetres,
      pauseLocationUpdatesAutomatically: true,
    ),
    TargetPlatform.android => AndroidSettings(
      accuracy: LocationAccuracy.low,
      distanceFilter: distanceFilterMetres,
      intervalDuration: const Duration(minutes: 15),
      foregroundNotificationConfig: ForegroundNotificationConfig(
        notificationTitle: notice.title,
        notificationText: notice.text,
      ),
    ),
    TargetPlatform.macOS => AppleSettings(
      accuracy: LocationAccuracy.reduced,
      distanceFilter: distanceFilterMetres,
      allowBackgroundLocationUpdates: false,
    ),
    TargetPlatform.fuchsia ||
    TargetPlatform.linux ||
    TargetPlatform.windows => const LocationSettings(
      accuracy: LocationAccuracy.low,
      distanceFilter: distanceFilterMetres,
    ),
  };
}
