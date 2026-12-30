import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/services/place_stats.dart';
import 'package:wherelog/features/places/domain/value_objects/continent.dart';
import 'package:wherelog/features/places/domain/value_objects/place_kind.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';

part 'place_milestones.freezed.dart';

/// A group of US states that makes a milestone.
enum StateGroup {
  /// The 8 states on the Great Lakes.
  greatLakes({'17', '18', '26', '27', '36', '39', '42', '55'}),

  /// California, Oregon and Washington.
  westCoast({'06', '41', '53'}),

  /// Arizona, Colorado, New Mexico and Utah.
  fourCorners({'04', '08', '35', '49'});

  new(this.fips);

  /// The FIPS codes of its states.
  final Set<String> fips;
}

/// What a milestone asks for.
@Freezed(copyWith: false)
sealed class MilestoneGoal with _$MilestoneGoal {
  /// [count] of the 195 countries.
  const factory countries(int count) = CountriesGoal;

  /// Countries on [count] of the six continents.
  const factory continents(int count) = ContinentsGoal;

  /// [count] of the 50 US states.
  const factory usStates(int count) = UsStatesGoal;

  /// Every state of [group].
  const factory stateGroup(StateGroup group) = StateGroupGoal;

  /// [count] US counties.
  const factory usCounties(int count) = UsCountiesGoal;

  /// Every county of one state, any state.
  const factory everyCountyOfAState() = EveryCountyOfAStateGoal;
}

/// One milestone and how far along it is: [have] of the [need] places it
/// asks for count as visited.
///
/// `copyWith` is disabled: milestones come from [PlaceMilestones.of].
@Freezed(copyWith: false)
abstract class Milestone with _$Milestone {
  const new _();

  const factory _internal({
    required MilestoneGoal goal,
    required int have,
    required int need,
  }) = _Milestone;

  /// Whether it is earned.
  bool get earned => have >= need;

  /// How far along it is, from 0 to 1.
  double get progress => have >= need ? 1 : have / need;
}

/// The milestones, worked out from a [PlaceLog]. Only levels that count as
/// visited count, and only the places that [PlaceStats] counts.
abstract final class PlaceMilestones {
  /// Every milestone the app has, in the order the screen shows them.
  static const List<MilestoneGoal> goals = [
    MilestoneGoal.countries(10),
    MilestoneGoal.countries(25),
    MilestoneGoal.countries(50),
    MilestoneGoal.countries(100),
    MilestoneGoal.continents(3),
    MilestoneGoal.continents(6),
    MilestoneGoal.usStates(10),
    MilestoneGoal.usStates(25),
    MilestoneGoal.usStates(50),
    MilestoneGoal.stateGroup(StateGroup.greatLakes),
    MilestoneGoal.stateGroup(StateGroup.westCoast),
    MilestoneGoal.stateGroup(StateGroup.fourCorners),
    MilestoneGoal.usCounties(100),
    MilestoneGoal.usCounties(500),
    MilestoneGoal.usCounties(1000),
    MilestoneGoal.everyCountyOfAState(),
  ];

  /// How many counties each state has, by FIPS code, as bundled.
  static const Map<String, int> countiesPerState = {
    '01': 67,
    '02': 30,
    '04': 15,
    '05': 75,
    '06': 58,
    '08': 64,
    '09': 8,
    '10': 3,
    '11': 1,
    '12': 67,
    '13': 159,
    '15': 5,
    '16': 44,
    '17': 102,
    '18': 92,
    '19': 99,
    '20': 105,
    '21': 120,
    '22': 64,
    '23': 16,
    '24': 24,
    '25': 14,
    '26': 83,
    '27': 87,
    '28': 82,
    '29': 115,
    '30': 56,
    '31': 93,
    '32': 17,
    '33': 10,
    '34': 21,
    '35': 33,
    '36': 62,
    '37': 100,
    '38': 53,
    '39': 88,
    '40': 77,
    '41': 36,
    '42': 67,
    '44': 5,
    '45': 46,
    '46': 66,
    '47': 95,
    '48': 254,
    '49': 29,
    '50': 14,
    '51': 133,
    '53': 39,
    '54': 55,
    '55': 72,
    '56': 23,
  };

  /// Every milestone of [log], in the order of [goals].
  static List<Milestone> of(PlaceLog log) {
    final countries = {
      for (final place in _visited(log, PlaceKind.country))
        if (place case CountryPlace(:final code)
            when PlaceStats.countryCodes.contains(code.value))
          code.value,
    };
    final states = {
      for (final place in _visited(log, PlaceKind.usState))
        if (place case UsStatePlace(:final fips)
            when countiesPerState.containsKey(fips.value) && fips.value != '11')
          fips.value,
    };
    final countiesByState = <String, int>{};
    for (final place in _visited(log, PlaceKind.usCounty)) {
      if (place case UsCountyPlace(:final fips)) {
        countiesByState.update(
          fips.state.value,
          (count) => count + 1,
          ifAbsent: () => 1,
        );
      }
    }
    final counties = countiesByState.values.fold(0, (a, b) => a + b);
    final continents = {
      for (final code in countries)
        if (Continent.ofCountry[code] case final Continent continent) continent,
    };
    // The state closest to having every county visited.
    final bestStateShare = countiesByState.entries
        .map((entry) => (entry.value, countiesPerState[entry.key] ?? 0))
        .fold((
          0,
          1,
        ), (best, next) => next.$1 * best.$2 > best.$1 * next.$2 ? next : best);

    Milestone milestone(MilestoneGoal goal, int have, int need) =>
        Milestone._internal(goal: goal, have: have, need: need);

    return [
      for (final goal in goals)
        switch (goal) {
          CountriesGoal(:final count) => milestone(
            goal,
            countries.length,
            count,
          ),
          ContinentsGoal(:final count) => milestone(
            goal,
            continents.length,
            count,
          ),
          UsStatesGoal(:final count) => milestone(goal, states.length, count),
          StateGroupGoal(:final group) => milestone(
            goal,
            group.fips.where(states.contains).length,
            group.fips.length,
          ),
          UsCountiesGoal(:final count) => milestone(goal, counties, count),
          EveryCountyOfAStateGoal() => milestone(
            goal,
            bestStateShare.$1,
            bestStateShare.$2,
          ),
        },
    ];
  }

  static Iterable<PlaceRef> _visited(PlaceLog log, PlaceKind kind) => log
      .placesOf(kind)
      .entries
      .where((entry) => entry.value.countsAsVisited)
      .map((entry) => entry.key);
}
