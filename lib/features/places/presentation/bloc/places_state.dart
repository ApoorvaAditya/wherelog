part of 'places_bloc.dart';

/// What the places screen shows.
@freezed
sealed class PlacesState with _$PlacesState {
  /// Nothing asked for yet.
  const factory initial() = PlacesInitial;

  /// Loading [view].
  const factory loading(MapView view) = PlacesLoading;

  /// [view]'s [map], with the levels of [log]. [regionCountries] can open a
  /// map of their regions. [saveFailure] is the last change that could not
  /// be saved, if any.
  const factory loaded({
    required MapView view,
    required PlaceMap map,
    required PlaceLog log,
    required Set<CountryCode> regionCountries,
    required Option<VisitFailure> saveFailure,
  }) = PlacesLoaded;

  /// [view] could not be loaded.
  const factory error(MapView view, PlacesLoadFailure failure) = PlacesError;
}

/// Why the places screen could not load.
@freezed
sealed class PlacesLoadFailure with _$PlacesLoadFailure {
  /// The map could not be read.
  const factory map(MapFailure failure) = PlacesMapLoadFailure;

  /// The saved places could not be read.
  const factory visits(VisitFailure failure) = PlacesVisitsLoadFailure;
}
