part of 'print_bloc.dart';

/// What the print screen asks for.
@freezed
sealed class PrintEvent with _$PrintEvent {
  /// Load the log and the map for [view].
  const factory shown(MapView view) = PrintShown;

  /// Share the print. [image] is `None` when the print could not be drawn.
  const factory shared(Option<ShareImage> image, ShareAnchor anchor) =
      PrintShared;
}
