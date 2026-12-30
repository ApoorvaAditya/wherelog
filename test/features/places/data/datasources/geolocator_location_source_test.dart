import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart';
import 'package:mocktail/mocktail.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:wherelog/features/places/data/datasources/geolocator_location_source.dart';
import 'package:wherelog/features/places/domain/repositories/i_location_source.dart';

class _MockPlatform extends Mock
    with MockPlatformInterfaceMixin
    implements GeolocatorPlatform;

Position _at(double latitude, double longitude) => Position(
  latitude: latitude,
  longitude: longitude,
  timestamp: DateTime.utc(2026, 12, 30),
  accuracy: 3000,
  altitude: 0,
  altitudeAccuracy: 0,
  heading: 0,
  headingAccuracy: 0,
  speed: 0,
  speedAccuracy: 0,
);

void main() {
  const notice = (title: 'Finding places', text: 'Turn it off in the app');
  late _MockPlatform platform;
  late GeolocatorLocationSource source;

  setUpAll(() => registerFallbackValue(const LocationSettings()));

  setUp(() {
    platform = _MockPlatform();
    source = GeolocatorLocationSource.withPlatform(
      platform,
      target: TargetPlatform.android,
    );
    when(platform.isLocationServiceEnabled).thenAnswer((_) async => true);
  });

  group('access', () {
    test('asks only when it has not been decided', () async {
      when(platform.checkPermission)
          .thenAnswer((_) async => LocationPermission.denied);
      when(platform.requestPermission)
          .thenAnswer((_) async => LocationPermission.always);
      expect(await source.requestAccess(), LocationAccess.always);

      when(platform.checkPermission)
          .thenAnswer((_) async => LocationPermission.whileInUse);
      expect(await source.requestAccess(), LocationAccess.whileOpen);
      verify(platform.requestPermission).called(1);
    });

    test('says when it was refused', () async {
      for (final (permission, access) in [
        (LocationPermission.deniedForever, LocationAccess.deniedForever),
        (LocationPermission.unableToDetermine, LocationAccess.denied),
      ]) {
        when(platform.checkPermission).thenAnswer((_) async => permission);
        expect(await source.requestAccess(), access);
      }
      when(platform.checkPermission)
          .thenAnswer((_) async => LocationPermission.denied);
      when(platform.requestPermission)
          .thenAnswer((_) async => LocationPermission.denied);
      expect(await source.requestAccess(), LocationAccess.denied);
    });

    test('location that is off, or a platform error, is unavailable', () async {
      when(platform.isLocationServiceEnabled).thenAnswer((_) async => false);
      expect(await source.requestAccess(), LocationAccess.unavailable);
      when(platform.isLocationServiceEnabled)
          .thenAnswer((_) => Future.error(Exception('no plugin')));
      expect(await source.requestAccess(), LocationAccess.unavailable);
    });
  });

  group('watching', () {
    test('passes on points, skipping ones off the Earth', () async {
      when(
        () => platform.getPositionStream(
          locationSettings: any(named: 'locationSettings'),
        ),
      ).thenAnswer(
        (_) => Stream.fromIterable([_at(41.88, -87.63), _at(95, 0)]),
      );
      final points = await source.watch(notice).toList();
      expect(
        [for (final point in points) (point.latitude, point.longitude)],
        [(41.88, -87.63)],
      );
    });

    test('ends quietly when the location fails', () async {
      final positions = StreamController<Position>();
      when(
        () => platform.getPositionStream(
          locationSettings: any(named: 'locationSettings'),
        ),
      ).thenAnswer((_) => positions.stream);
      final points = source.watch(notice).toList();
      positions
        ..add(_at(48.85, 2.34))
        ..addError(const PermissionDeniedException('revoked'));
      expect(await points, hasLength(1));
      await positions.close();
    });

    test('a platform that cannot start is no points', () async {
      when(
        () => platform.getPositionStream(
          locationSettings: any(named: 'locationSettings'),
        ),
      ).thenThrow(UnimplementedError());
      expect(await source.watch(notice).toList(), isEmpty);
    });

    test('the default source uses the platform instance', () {
      expect(GeolocatorLocationSource(), isA<ILocationSource>());
    });
  });

  group('settings', () {
    LocationSettings on(TargetPlatform platform, {bool web = false}) =>
        GeolocatorLocationSource.settingsFor(
          platform,
          web: web,
          notice: notice,
        );

    test('Android reads in the background with a notice', () {
      final settings = on(TargetPlatform.android);
      expect(
        settings,
        isA<AndroidSettings>()
            .having(
              (s) => s.foregroundNotificationConfig?.notificationTitle,
              'title',
              'Finding places',
            )
            .having((s) => s.distanceFilter, 'distance', 5000),
      );
    });

    test('iPhones read in the background, approximately', () {
      expect(
        on(TargetPlatform.iOS),
        isA<AppleSettings>()
            .having((s) => s.allowBackgroundLocationUpdates, 'background', true)
            .having((s) => s.accuracy, 'accuracy', LocationAccuracy.reduced),
      );
      expect(
        on(TargetPlatform.macOS),
        isA<AppleSettings>().having(
          (s) => s.allowBackgroundLocationUpdates,
          'background',
          false,
        ),
      );
    });

    test('the web and desktops use plain settings', () {
      for (final settings in [
        on(TargetPlatform.android, web: true),
        on(TargetPlatform.linux),
        on(TargetPlatform.windows),
        on(TargetPlatform.fuchsia),
      ]) {
        expect(settings.runtimeType, LocationSettings);
        expect(settings.accuracy, LocationAccuracy.low);
      }
    });
  });
}
