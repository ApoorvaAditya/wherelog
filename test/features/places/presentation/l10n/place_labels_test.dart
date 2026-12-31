import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/failures/map_failure.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/services/place_milestones.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';
import 'package:wherelog/features/places/presentation/bloc/places_bloc.dart';
import 'package:wherelog/features/places/presentation/l10n/place_labels.dart';
import 'package:wherelog/features/places/presentation/l10n/places_failure_message.dart';
import 'package:wherelog/features/places/presentation/l10n/us_state_postal.dart';
import 'package:wherelog/l10n/gen/app_localizations_en.dart';
import 'package:wherelog/l10n/gen/app_localizations_es.dart';

import '../../../../helpers/places_fixtures.dart';

void main() {
  final l10n = AppLocalizationsEn();

  test('every level has a name and says whether it counts', () {
    expect(VisitLevel.values.map((l) => l.label(l10n)), [
      'Airport only',
      'Passed through',
      'Visited',
      'Stayed overnight',
      'Lived',
    ]);
    expect(VisitLevel.lived.countsLabel(l10n), 'Counts as visited');
    expect(VisitLevel.airportOnly.countsLabel(l10n), "Kept, but doesn't count");
  });

  test("a country's regions are named after it", () {
    final canada = MapView.regions(
      countryOf('CA'),
      const PlaceName(en: 'Canada', es: 'Canadá'),
    );
    expect(canada.label(l10n), 'Regions of Canada');
    expect(canada.label(AppLocalizationsEs()), 'Regiones de Canadá');
  });

  test('every milestone has a name', () {
    expect(PlaceMilestones.goals.map((goal) => goal.label(l10n)), [
      '10 countries',
      '25 countries',
      '50 countries',
      '100 countries',
      '3 continents',
      'Every continent',
      '10 states',
      'Half the states',
      'All 50 states',
      'Great Lakes states',
      'West Coast',
      'Four Corners',
      '100 counties',
      '500 counties',
      '1,000 counties',
      'Every county in a state',
    ]);
  });

  test('every map has a name', () {
    expect(MapView.values.map((v) => v.label(l10n)), [
      'World',
      'US states',
      'US counties',
      'Cities',
    ]);
  });

  test('names come in the app language, English otherwise', () {
    const name = PlaceName(en: 'Germany', es: 'Alemania');
    expect(name.inLocale(const Locale('es')), ('Alemania', const Locale('es')));
    expect(name.inLocale(const Locale('fr')), ('Germany', const Locale('en')));
  });

  test('states have postal abbreviations', () {
    expect(usStatePostal(stateOf('17')), const Some('IL'));
    expect(usStatePostal(stateOf('99')), const None());
  });

  test('every load failure has a message', () {
    for (final failure in [
      const PlacesLoadFailure.map(MapFailure.unreadable()),
      const PlacesLoadFailure.visits(VisitFailure.corruptedData()),
    ]) {
      expect(failure.message(l10n), 'Your places could not be loaded.');
    }
  });
}
