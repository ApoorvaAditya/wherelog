import 'package:wherelog/features/places/presentation/bloc/places_bloc.dart';
import 'package:wherelog/l10n/l10n.dart';

/// What to tell people when the places screen could not load.
extension PlacesLoadFailureMessage on PlacesLoadFailure {
  /// The message. Every cause reads the same: retrying is all one can do.
  String message(AppLocalizations l10n) => switch (this) {
    PlacesMapLoadFailure() || PlacesVisitsLoadFailure() => l10n.placesLoadError,
  };
}
