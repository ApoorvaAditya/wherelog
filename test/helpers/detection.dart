import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/features/places/presentation/bloc/detection_bloc.dart';
import 'package:wherelog/features/places/presentation/bloc/sync_bloc.dart';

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

/// A [SyncBloc] that only replays the states it is given.
class MockSyncBloc extends MockBloc<SyncEvent, SyncState> implements SyncBloc;

/// Nobody signed in, nothing synced.
const SyncState idleSync = SyncState(
  signedIn: false,
  failure: None(),
  log: None(),
);

/// A [MockSyncBloc] in [state], then in each of [changes].
MockSyncBloc syncBlocIn([
  SyncState state = idleSync,
  Stream<SyncState> changes = const Stream.empty(),
]) {
  final bloc = MockSyncBloc();
  whenListen(bloc, changes, initialState: state);
  return bloc;
}

/// [child] with the places screen's [DetectionBloc] and [SyncBloc] above
/// it, idle unless [bloc] or [sync] is given.
Widget withDetection(Widget child, {DetectionBloc? bloc, SyncBloc? sync}) =>
    MultiBlocProvider(
      providers: [
        BlocProvider<DetectionBloc>.value(value: bloc ?? detectionBlocIn()),
        BlocProvider<SyncBloc>.value(value: sync ?? syncBlocIn()),
      ],
      child: child,
    );
