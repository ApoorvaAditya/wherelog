import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wherelog/app/app.dart';
import 'package:wherelog/di/injection.dart';
import 'package:wherelog/features/places/presentation/bloc/detection_bloc.dart';
import 'package:wherelog/features/places/presentation/bloc/places_bloc.dart';
import 'package:wherelog/features/places/presentation/bloc/sync_bloc.dart';
import 'package:wherelog/features/settings/domain/entities/app_settings.dart';
import 'package:wherelog/features/settings/domain/value_objects/theme_preference.dart';
import 'package:wherelog/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:wherelog/infrastructure/session/no_session_status.dart';

import '../features/settings/helpers.dart';
import '../helpers/detection.dart';

class _MockPlacesBloc extends MockBloc<PlacesEvent, PlacesState>
    implements PlacesBloc;

class _MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc;

final class _Session implements SessionStatus {
  final controller = StreamController<SessionState>.broadcast();

  @override
  SessionState state = SessionState.signedIn(
    SessionUserId.create('a').getOrElse((f) => fail('$f')),
  );

  @override
  Stream<SessionState> get changes => controller.stream;

  void emit(SessionState next) {
    state = next;
    controller.add(next);
  }
}

void main() {
  late _MockSettingsBloc settingsBloc;
  late _Session session;

  setUp(() {
    session = _Session();
    addTearDown(session.controller.close);
    final placesBloc = _MockPlacesBloc();
    when(() => placesBloc.state).thenReturn(const PlacesState.initial());
    settingsBloc = _MockSettingsBloc();
    getIt
      ..registerFactory<DetectionBloc>(detectionBlocIn)
      ..registerFactory<SyncBloc>(syncBlocIn)
      ..registerFactory<PlacesBloc>(() => placesBloc)
      ..registerFactory<SettingsBloc>(() => settingsBloc)
      ..registerSingleton<SessionStatus>(const NoSessionStatus())
      ..registerSingleton<AuthRoutePolicy>(AuthRoutePolicy.open);
  });

  tearDown(getIt.reset);

  testWidgets('renders nothing until settings are loaded', (tester) async {
    when(() => settingsBloc.state).thenReturn(const SettingsState.initial());
    await tester.pumpWidget(const App());
    expect(find.byType(MaterialApp), findsNothing);
    verify(() => settingsBloc.add(const SettingsEvent.started())).called(1);
  });

  testWidgets('screens and blocs start fresh when the signed-in user changes', (
    tester,
  ) async {
    var created = 0;
    await getIt.unregister<PlacesBloc>();
    await getIt.unregister<DetectionBloc>();
    await getIt.unregister<SyncBloc>();
    await getIt.unregister<SessionStatus>();
    getIt
      ..registerFactory<DetectionBloc>(detectionBlocIn)
      ..registerFactory<SyncBloc>(syncBlocIn)
      ..registerFactory<PlacesBloc>(() {
        created++;
        final bloc = _MockPlacesBloc();
        when(() => bloc.state).thenReturn(const PlacesState.initial());
        return bloc;
      })
      ..registerSingleton<SessionStatus>(session);
    when(() => settingsBloc.state)
        .thenReturn(const SettingsState.ready(AppSettings.defaults));
    await tester.pumpWidget(const App());
    await tester.pump();
    final before = created;

    session.emit(const SessionState.signedOut());
    await tester.pump();
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();

    expect(created, greaterThan(before));
  });

  testWidgets('applies the saved theme and language', (tester) async {
    when(() => settingsBloc.state).thenReturn(
      SettingsState.ready(
        AppSettings(theme: ThemePreference.dark, locale: languageOf('es')),
      ),
    );
    await tester.pumpWidget(const App());
    await tester.pump();

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
    expect(app.locale, const Locale('es'));
    expect(find.byTooltip('Ver lista'), findsOneWidget);
  });
}
