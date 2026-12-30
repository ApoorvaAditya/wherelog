import 'package:freezed_annotation/freezed_annotation.dart';

part 'map_failure.freezed.dart';

/// Why a map could not be shown.
@freezed
sealed class MapFailure with _$MapFailure {
  /// The bundled map data is missing or cannot be read.
  const factory unreadable() = MapUnreadableFailure;
}
