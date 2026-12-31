part of 'print_bloc.dart';

/// The print screen.
@freezed
sealed class PrintState with _$PrintState {
  /// Loading [view].
  const factory loading(MapView view) = PrintLoading;

  /// The print of [view], ready to share. [shareFailure] is the last share
  /// that failed, if the last one did.
  const factory loaded({
    required MapView view,
    required PlaceMap map,
    required PlaceLog log,
    required Option<ShareFailure> shareFailure,
  }) = PrintLoaded;

  /// [view] could not be loaded.
  const factory error(MapView view, PlacesLoadFailure failure) = PrintError;
}
