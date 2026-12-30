import 'package:meta/meta.dart';
import 'package:wherelog/features/places/domain/value_objects/geo_point.dart';

/// What the phone lets the app know about where it is.
enum LocationAccess {
  /// Also while the app is in the background.
  always,

  /// Only while the app is open.
  whileOpen,

  /// Not allowed; the app may ask again.
  denied,

  /// Not allowed, and only the phone's settings can change that.
  deniedForever,

  /// Location is turned off on the phone, or the platform has none.
  unavailable,
}

/// The phone's location, coarse and occasional, to save battery.
abstract interface class ILocationSource {
  /// Asks for location access (in the background where the platform
  /// allows) and says what was given. Never throws.
  @useResult
  Future<LocationAccess> requestAccess();

  /// Where the phone is each time it has moved a few kilometres. Ends,
  /// without an error, when the location cannot be read. Where the
  /// platform shows a notice while the location is read in the background
  /// (Android), it shows [notice].
  Stream<GeoPoint> watch(LocationNotice notice);
}

/// The words of the notice shown while the location is read in the
/// background.
typedef LocationNotice = ({String title, String text});
