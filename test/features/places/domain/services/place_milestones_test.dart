import 'package:flutter_test/flutter_test.dart';
import 'package:wherelog/features/places/domain/entities/visit_record.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/services/place_milestones.dart';
import 'package:wherelog/features/places/domain/services/place_stats.dart';
import 'package:wherelog/features/places/domain/value_objects/continent.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';

import '../../../../helpers/places_fixtures.dart';
import '../../../../helpers/places_maps.dart';

Milestone _of(List<Milestone> milestones, MilestoneGoal goal) =>
    milestones.firstWhere((milestone) => milestone.goal == goal);

List<VisitRecord> _records(Iterable<PlaceRef> places, VisitLevel level) => [
  for (final (index, place) in places.indexed)
    recordOf(place, level, n: index + 1),
];

void main() {
  test(
    'every counted country has a continent, and every state its counties',
    () {
      expect(Continent.ofCountry.keys.toSet(), PlaceStats.countryCodes);
      expect(Continent.ofCountry.values.toSet(), Continent.values.toSet());
      final counties = bundledMap(MapView.usCounties).shapes;
      expect(
        PlaceMilestones.countiesPerState.values.fold(0, (a, b) => a + b),
        counties.length,
      );
    },
  );

  test('an empty log earns nothing, and every milestone is shown', () {
    final milestones = PlaceMilestones.of(PlaceLog.empty);
    expect(milestones.map((m) => m.goal), PlaceMilestones.goals);
    expect(milestones.where((m) => m.earned), isEmpty);
    expect(milestones.map((m) => m.progress).toSet(), {0.0});
  });

  test('counts countries and the continents they are on', () {
    final codes = ['FR', 'DE', 'IT', 'ES', 'PT', 'JP', 'KE', 'BR', 'AU', 'CA'];
    final milestones = PlaceMilestones.of(
      PlaceLog.of(
        _records(
          codes.map((code) => PlaceRef.country(countryOf(code))),
          VisitLevel.visited,
        ),
      ),
    );
    expect(_of(milestones, const MilestoneGoal.countries(10)).earned, isTrue);
    expect(_of(milestones, const MilestoneGoal.countries(25)).have, 10);
    expect(_of(milestones, const MilestoneGoal.countries(25)).progress, 0.4);
    expect(_of(milestones, const MilestoneGoal.continents(3)).earned, isTrue);
    expect(_of(milestones, const MilestoneGoal.continents(6)).have, 6);
  });

  test('levels that do not count, and territories, earn nothing', () {
    final milestones = PlaceMilestones.of(
      PlaceLog.of([
        recordOf(france, VisitLevel.airportOnly),
        recordOf(PlaceRef.country(countryOf('GL')), VisitLevel.lived, n: 2),
        recordOf(PlaceRef.usState(stateOf('11')), VisitLevel.lived, n: 3),
      ]),
    );
    // DC rolls up to the US, which counts as a country.
    expect(_of(milestones, const MilestoneGoal.countries(10)).have, 1);
    expect(_of(milestones, const MilestoneGoal.usStates(10)).have, 0);
  });

  test('counts state groups and counties', () {
    final milestones = PlaceMilestones.of(
      PlaceLog.of(
        _records(
          [
            '06',
            '41',
            '53',
            '17',
          ].map((fips) => PlaceRef.usState(stateOf(fips))),
          VisitLevel.lived,
        ),
      ),
    );
    expect(
      _of(
        milestones,
        const MilestoneGoal.stateGroup(StateGroup.westCoast),
      ).earned,
      isTrue,
    );
    expect(
      _of(
        milestones,
        const MilestoneGoal.stateGroup(StateGroup.greatLakes),
      ).have,
      1,
    );
    expect(_of(milestones, const MilestoneGoal.usStates(10)).have, 4);
  });

  test('every county of a state, measured by the closest state', () {
    // Delaware has 3 counties; Cook County is one of Illinois's 102.
    final milestones = PlaceMilestones.of(
      PlaceLog.of(
        _records(
          [
            '10001',
            '10003',
            '10005',
            '17031',
          ].map((fips) => PlaceRef.usCounty(countyOf(fips))),
          VisitLevel.visited,
        ),
      ),
    );
    final every = _of(milestones, const MilestoneGoal.everyCountyOfAState());
    expect(every.earned, isTrue);
    expect((every.have, every.need), (3, 3));
    expect(_of(milestones, const MilestoneGoal.usCounties(100)).have, 4);
  });

  test('the closest state wins while none is complete', () {
    final milestones = PlaceMilestones.of(
      PlaceLog.of(
        _records(
          ['10001', '17031'].map((fips) => PlaceRef.usCounty(countyOf(fips))),
          VisitLevel.visited,
        ),
      ),
    );
    final every = _of(milestones, const MilestoneGoal.everyCountyOfAState());
    expect((every.have, every.need), (1, 3));
  });
}
