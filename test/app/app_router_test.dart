import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wherelog/app/app_router.dart';
import 'package:wherelog/app/not_found_page.dart';
import 'package:wherelog/di/injection.dart';
import 'package:wherelog/features/account/presentation/bloc/account_bloc.dart';
import 'package:wherelog/features/account/presentation/pages/account_view.dart';
import 'package:wherelog/features/offline_data/presentation/bloc/offline_data_bloc.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/presentation/bloc/detection_bloc.dart';
import 'package:wherelog/features/places/presentation/bloc/milestones_bloc.dart';
import 'package:wherelog/features/places/presentation/bloc/places_bloc.dart';
import 'package:wherelog/features/places/presentation/bloc/print_bloc.dart';
import 'package:wherelog/features/places/presentation/bloc/stats_bloc.dart';
import 'package:wherelog/features/places/presentation/bloc/sync_bloc.dart';
import 'package:wherelog/features/places/presentation/pages/milestones_view.dart';
import 'package:wherelog/features/places/presentation/pages/places_view.dart';
import 'package:wherelog/features/places/presentation/pages/print_view.dart';
import 'package:wherelog/features/places/presentation/pages/stats_view.dart';
import 'package:wherelog/features/places/presentation/routes/places_route.dart';
import 'package:wherelog/features/places/presentation/routes/stats_route.dart';
import 'package:wherelog/features/settings/domain/entities/app_settings.dart';
import 'package:wherelog/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:wherelog/features/settings/presentation/pages/settings_page.dart';
import 'package:wherelog/infrastructure/session/no_session_status.dart';
import 'package:wherelog/l10n/l10n.dart';
import 'package:wherelog/theme/app_theme.dart';

import '../helpers/detection.dart';

class _MockPlacesBloc extends MockBloc<PlacesEvent, PlacesState>
    implements PlacesBloc;

class _MockAccountBloc extends MockBloc<AccountEvent, AccountState>
    implements AccountBloc;

class _MockPrintBloc extends MockBloc<PrintEvent, PrintState>
    implements PrintBloc;

class _MockStatsBloc extends MockBloc<StatsEvent, StatsState>
    implements StatsBloc;

class _MockMilestonesBloc extends MockBloc<MilestonesEvent, MilestonesState>
    implements MilestonesBloc;

class _MockOfflineBloc extends MockBloc<OfflineDataEvent, OfflineDataState>
    implements OfflineDataBloc;

class _MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc;

void main() {
  late _MockSettingsBloc settingsBloc;

  setUp(() {
    settingsBloc = _MockSettingsBloc();
    when(() => settingsBloc.state)
        .thenReturn(const SettingsState.ready(AppSettings.defaults));
    getIt
      ..registerFactory<DetectionBloc>(detectionBlocIn)
      ..registerFactory<SyncBloc>(syncBlocIn)
      ..registerFactory<AccountBloc>(() {
        final account = _MockAccountBloc();
        when(() => account.state).thenReturn(const AccountState.unavailable());
        return account;
      })
      ..registerFactory<PlacesBloc>(() {
        final places = _MockPlacesBloc();
        when(() => places.state).thenReturn(const PlacesState.initial());
        return places;
      })
      ..registerFactory<StatsBloc>(() {
        final stats = _MockStatsBloc();
        when(() => stats.state).thenReturn(const StatsState.loading());
        return stats;
      })
      ..registerFactory<MilestonesBloc>(() {
        final milestones = _MockMilestonesBloc();
        when(() => milestones.state)
            .thenReturn(const MilestonesState.loading());
        return milestones;
      })
      ..registerFactory<PrintBloc>(() {
        final print = _MockPrintBloc();
        when(() => print.state)
            .thenReturn(const PrintState.loading(MapView.world));
        return print;
      })
      ..registerFactory<OfflineDataBloc>(() {
        final offline = _MockOfflineBloc();
        when(() => offline.state).thenReturn(const OfflineDataState.idle());
        return offline;
      });
  });

  tearDown(getIt.reset);

  Future<void> pumpRouter(WidgetTester tester, {String? initialLocation}) {
    final router = createAppRouter(
      session: const NoSessionStatus(),
      policy: AuthRoutePolicy.open,
      initialLocation: initialLocation,
    );
    addTearDown(router.dispose);
    return tester.pumpWidget(
      // The real app provides SettingsBloc above MaterialApp.
      BlocProvider<SettingsBloc>.value(
        value: settingsBloc,
        child: MaterialApp.router(
          theme: AppTheme.light(),
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      ),
    );
  }

  test('the places screen is at the root, stats below it', () {
    expect(const PlacesRoute().location, '/');
    expect(const StatsRoute().location, '/stats');
  });

  testWidgets("the stats screen's milestones button opens milestones", (
    tester,
  ) async {
    await pumpRouter(tester, initialLocation: '/stats');
    await tester.tap(find.byTooltip('Open milestones'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(MilestonesView), findsOneWidget);
  });

  testWidgets('the share button opens the print screen', (tester) async {
    await pumpRouter(tester);
    await tester.tap(find.byTooltip('Share a print'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(PrintView), findsOneWidget);
  });

  testWidgets('the stats button opens the stats screen', (tester) async {
    await pumpRouter(tester);
    await tester.tap(find.byTooltip('Open stats'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(StatsView), findsOneWidget);
  });

  testWidgets('starts on the places screen', (tester) async {
    await pumpRouter(tester);
    expect(find.byType(PlacesView), findsOneWidget);
  });

  testWidgets('unknown locations show NotFoundPage and can go home', (
    tester,
  ) async {
    await pumpRouter(tester, initialLocation: '/does-not-exist');
    expect(find.byType(NotFoundPage), findsOneWidget);

    await tester.tap(find.text('Go to home'));
    // Not pumpAndSettle: the loading spinner animates forever.
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(PlacesView), findsOneWidget);
  });

  testWidgets('the settings sync row opens the account screen', (tester) async {
    await pumpRouter(tester, initialLocation: '/settings');
    await tester.tap(find.text('Sync across devices'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(AccountView), findsOneWidget);
  });

  testWidgets('the settings button opens SettingsPage', (tester) async {
    await pumpRouter(tester);
    await tester.tap(find.byTooltip('Open settings'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(SettingsPage), findsOneWidget);
  });

  group('auth gate', () {
    final policy = AuthRoutePolicy.gated(
      signInLocation: '/settings',
      homeLocation: '/',
    ).getOrElse(() => fail('valid policy'));

    testWidgets('a signed-out user is sent to the sign-in location', (
      tester,
    ) async {
      when(() => settingsBloc.state)
          .thenReturn(const SettingsState.ready(AppSettings.defaults));
      final router = createAppRouter(
        session: const NoSessionStatus(),
        policy: policy,
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        BlocProvider<SettingsBloc>.value(
          value: settingsBloc,
          child: MaterialApp.router(
            theme: AppTheme.light(),
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            routerConfig: router,
          ),
        ),
      );
      await tester.pump();
      // The settings screen stands in for a sign-in screen here.
      expect(find.byType(PlacesView), findsNothing);
      expect(find.byType(SettingsPage), findsOneWidget);
    });
  });
}
