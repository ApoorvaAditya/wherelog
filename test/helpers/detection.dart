import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/features/places/presentation/bloc/detection_bloc.dart';

/// A [DetectionBloc] that only replays the states it is given.
class MockDetectionBloc extends MockBloc<DetectionEvent, DetectionState>
    implements DetectionBloc;

/// Finding places off, nothing waiting.
const DetectionState idleDetection = DetectionState.ready(
  on: false,
  pending: [],
  access: None(),
  failure: None(),
  log: None(),
);

/// A [MockDetectionBloc] in [state].
MockDetectionBloc detectionBlocIn([DetectionState state = idleDetection]) {
  final bloc = MockDetectionBloc();
  whenListen(bloc, const Stream<DetectionState>.empty(), initialState: state);
  return bloc;
}

/// [child] with a [DetectionBloc] above it, idle unless [bloc] is given.
Widget withDetection(Widget child, {DetectionBloc? bloc}) =>
    BlocProvider<DetectionBloc>.value(
      value: bloc ?? detectionBlocIn(),
      child: child,
    );
