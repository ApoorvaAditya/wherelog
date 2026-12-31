part of 'places_bloc.dart';

/// What can happen on the places screen.
@freezed
sealed class PlacesEvent with _$PlacesEvent {
  /// The screen opened.
  const factory started() = PlacesStarted;

  /// Another map was chosen.
  const factory viewChanged(MapView view) = PlacesViewChanged;

  /// Loading failed and the user asked to try again.
  const factory retried() = PlacesRetried;

  /// A place was marked at a level.
  const factory marked(PlaceRef place, VisitLevel level) = PlacesMarked;

  /// A place's mark was removed.
  const factory cleared(PlaceRef place) = PlacesCleared;

  /// The marks changed elsewhere (a detected place was confirmed).
  const factory logChanged(PlaceLog log) = PlacesLogChanged;
}
