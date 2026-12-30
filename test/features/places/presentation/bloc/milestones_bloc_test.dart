import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wherelog/features/places/application/get_place_log.dart';
import 'package:wherelog/features/places/application/get_place_milestones.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/services/place_milestones.dart';
import 'package:wherelog/features/places/presentation/bloc/milestones_bloc.dart';

class _MockGetPlaceLog extends Mock implements GetPlaceLog;

void main() {
  late _MockGetPlaceLog getPlaceLog;

  setUpAll(() => registerFallbackValue(const NoParams()));
  setUp(() => getPlaceLog = _MockGetPlaceLog());

  MilestonesBloc build() => MilestonesBloc(GetPlaceMilestones(getPlaceLog));

  blocTest<MilestonesBloc, MilestonesState>(
    'loads the milestones of the saved places',
    build: build,
    setUp: () =>
        when(() => getPlaceLog(any()))
            .thenAnswer((_) async => right(PlaceLog.empty)),
    act: (bloc) => bloc.add(const MilestonesEvent.requested()),
    expect: () => [
      const MilestonesState.loading(),
      MilestonesState.loaded(PlaceMilestones.of(PlaceLog.empty)),
    ],
  );

  blocTest<MilestonesBloc, MilestonesState>(
    'shows saved places that cannot be read',
    build: build,
    setUp: () =>
        when(() => getPlaceLog(any()))
            .thenAnswer((_) async => left(const VisitFailure.storage())),
    act: (bloc) => bloc.add(const MilestonesEvent.requested()),
    expect: () => [
      const MilestonesState.loading(),
      const MilestonesState.error(VisitFailure.storage()),
    ],
  );
}
