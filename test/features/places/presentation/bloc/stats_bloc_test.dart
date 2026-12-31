import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wherelog/features/places/application/get_place_log.dart';
import 'package:wherelog/features/places/application/get_place_stats.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/services/place_stats.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';
import 'package:wherelog/features/places/presentation/bloc/stats_bloc.dart';

import '../../../../helpers/places_fixtures.dart';

class _MockGetPlaceLog extends Mock implements GetPlaceLog;

void main() {
  late _MockGetPlaceLog getPlaceLog;
  final log = PlaceLog.of([recordOf(france, VisitLevel.lived)]);

  setUpAll(() => registerFallbackValue(const NoParams()));
  setUp(() => getPlaceLog = _MockGetPlaceLog());

  StatsBloc build() => StatsBloc(GetPlaceStats(getPlaceLog));

  blocTest<StatsBloc, StatsState>(
    'loads the tallies of the saved places',
    build: build,
    setUp: () =>
        when(() => getPlaceLog(any())).thenAnswer((_) async => right(log)),
    act: (bloc) => bloc.add(const StatsEvent.requested()),
    expect: () => [
      const StatsState.loading(),
      StatsState.loaded(PlaceStats.of(log)),
    ],
  );

  blocTest<StatsBloc, StatsState>(
    'shows saved places that cannot be read, and tries again',
    build: build,
    setUp: () =>
        when(() => getPlaceLog(any()))
            .thenAnswer((_) async => left(const VisitFailure.storage())),
    seed: () => StatsState.loaded(PlaceStats.of(log)),
    act: (bloc) => bloc.add(const StatsEvent.requested()),
    expect: () => [
      const StatsState.loading(),
      const StatsState.error(VisitFailure.storage()),
    ],
  );
}
