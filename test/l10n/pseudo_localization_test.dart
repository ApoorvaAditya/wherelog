import 'dart:io';

import 'package:app_auth/app_auth.dart';
import 'package:app_share/app_share.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/app/not_found_page.dart';
import 'package:wherelog/design_system/adaptive_buttons.dart';
import 'package:wherelog/features/account/presentation/bloc/account_bloc.dart';
import 'package:wherelog/features/account/presentation/pages/account_view.dart';
import 'package:wherelog/features/offline_data/presentation/bloc/offline_data_bloc.dart';
import 'package:wherelog/features/places/domain/entities/place_map.dart';
import 'package:wherelog/features/places/domain/failures/map_failure.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/services/place_milestones.dart';
import 'package:wherelog/features/places/domain/services/place_stats.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';
import 'package:wherelog/features/places/presentation/bloc/milestones_bloc.dart';
import 'package:wherelog/features/places/presentation/bloc/places_bloc.dart';
import 'package:wherelog/features/places/presentation/bloc/print_bloc.dart';
import 'package:wherelog/features/places/presentation/bloc/stats_bloc.dart';
import 'package:wherelog/features/places/presentation/pages/milestones_view.dart';
import 'package:wherelog/features/places/presentation/pages/places_view.dart';
import 'package:wherelog/features/places/presentation/pages/print_view.dart';
import 'package:wherelog/features/places/presentation/pages/stats_view.dart';
import 'package:wherelog/features/places/presentation/widgets/review_sheet.dart';
import 'package:wherelog/features/settings/domain/entities/app_settings.dart';
import 'package:wherelog/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:wherelog/features/settings/presentation/pages/settings_page.dart';
import 'package:wherelog/l10n/l10n.dart';
import 'package:wherelog/theme/app_theme.dart';

import '../../tool/pseudo_localizations.dart';
import '../features/places/presentation/widgets/review_sheet_test.dart'
    show sampleReview;
import '../helpers/detection.dart';
import '../helpers/places_fixtures.dart';
import '../helpers/places_maps.dart';
import '../helpers/pseudo.dart';

// The generator lives in tool/, outside this package's lib.

class _MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc;

class _MockPlacesBloc extends MockBloc<PlacesEvent, PlacesState>
    implements PlacesBloc;

class _MockStatsBloc extends MockBloc<StatsEvent, StatsState>
    implements StatsBloc;

class _MockAccountBloc extends MockBloc<AccountEvent, AccountState>
    implements AccountBloc;

class _MockPrintBloc extends MockBloc<PrintEvent, PrintState>
    implements PrintBloc;

class _MockMilestonesBloc extends MockBloc<MilestonesEvent, MilestonesState>
    implements MilestonesBloc;

class _MockOfflineBloc extends MockBloc<OfflineDataEvent, OfflineDataState>
    implements OfflineDataBloc;

String _squash(String source) => source.replaceAll(RegExp(r'\s+'), '');

/// Pumps [screen] at phone size, with pseudo-localized strings, [scale] times
/// the text size and the given [direction].
Future<void> _pump(
  WidgetTester tester,
  Widget screen, {
  double scale = 1,
  TextDirection direction = TextDirection.ltr,
}) async {
  tester.view
    ..devicePixelRatio = 3
    ..physicalSize = const Size(390 * 3, 720 * 3);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light(),
      locale: const Locale('en'),
      localizationsDelegates: pseudoLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(scale)),
        child: Directionality(textDirection: direction, child: child!),
      ),
      home: screen,
    ),
  );
  await tester.pump();
}

/// Every text on screen that is not pseudo-localized, except texts written in
/// their own language on purpose (language names carry a `locale`).
List<String> _unlocalized(WidgetTester tester) => [
  for (final text in tester.widgetList<Text>(find.byType(Text)))
    if (text.locale == null && !isPseudoLocalized(text.data ?? ''))
      text.data ?? '',
];

void main() {
  group('pseudoLocalize', () {
    test('accents, lengthens and brackets', () {
      expect(pseudoLocalize('Retry'), '[Ŕéţŕý ƒîļļ]');
      expect(pseudoLocalize('A b, 1!').startsWith('[À ƀ, 1!'), isTrue);
      expect(
        pseudoLocalize('Hello world').length,
        greaterThanOrEqualTo('Hello world'.length * 1.4),
      );
    });

    test('keeps the empty string empty, and knows what is localized', () {
      expect(pseudoLocalize(''), '');
      expect(isPseudoLocalized(pseudoLocalize('Hi')), isTrue);
      expect(isPseudoLocalized('42'), isTrue);
      expect(isPseudoLocalized('Hi'), isFalse);
    });
  });

  test('the committed pseudo localizations are up to date', () {
    final source = File('lib/l10n/gen/app_localizations.dart')
        .readAsStringSync();
    final committed = File('test/helpers/pseudo_localizations.dart')
        .readAsStringSync();
    expect(
      _squash(committed),
      _squash(generatePseudoLocalizations(source)),
      reason: 'Run: fvm dart run tool/pseudo_localizations.dart',
    );
  });

  group('screens at twice the text size, with longer strings', () {
    for (final direction in TextDirection.values) {
      group(direction.name, () {
        testWidgets('NotFoundPage', (tester) async {
          await _pump(
            tester,
            const NotFoundPage(),
            scale: 2,
            direction: direction,
          );
          expect(tester.takeException(), isNull, reason: 'no overflow');
          expect(_unlocalized(tester), isEmpty);
        });

        final states = PlaceMap(
          view: MapView.usStates,
          shapes: [
            MapShape(
              place: illinois,
              name: const PlaceName(en: 'Illinois', es: 'Illinois'),
              polygons: const [
                [
                  [0, 0, 100, 0, 100, 100, 0, 100],
                ],
              ],
            ),
          ],
          backdrop: const [],
        );
        for (final (name, state, showList) in [
          (
            'map',
            PlacesState.loaded(
              view: MapView.usStates,
              map: states,
              log: PlaceLog.of([recordOf(illinois, VisitLevel.lived)]),
              regionCountries: const {},
              saveFailure: const None(),
            ),
            false,
          ),
          (
            'list',
            PlacesState.loaded(
              view: MapView.usStates,
              map: states,
              log: PlaceLog.of([recordOf(illinois, VisitLevel.lived)]),
              regionCountries: const {},
              saveFailure: const None(),
            ),
            true,
          ),
          (
            'error',
            const PlacesState.error(
              MapView.world,
              PlacesLoadFailure.map(MapFailure.unreadable()),
            ),
            false,
          ),
          (
            'regions',
            PlacesState.loaded(
              view: MapView.regions(
                countryOf('CA'),
                const PlaceName(en: 'Canada', es: 'Canadá'),
              ),
              map: states,
              log: PlaceLog.empty,
              regionCountries: const {},
              saveFailure: const None(),
            ),
            false,
          ),
        ]) {
          testWidgets('PlacesView ($name)', (tester) async {
            final bloc = _MockPlacesBloc();
            whenListen(
              bloc,
              const Stream<PlacesState>.empty(),
              initialState: state,
            );
            await _pump(
              tester,
              withDetection(
                BlocProvider<PlacesBloc>.value(
                  value: bloc,
                  child: const PlacesView(),
                ),
              ),
              scale: 2,
              direction: direction,
            );
            if (showList) {
              await tester.tap(find.byType(AdaptiveIconButton).first);
              await tester.pump();
            }
            expect(tester.takeException(), isNull, reason: 'no overflow');
            expect(_unlocalized(tester), isEmpty);
          });
        }

        for (final (name, state) in [
          (
            'loaded',
            StatsState.loaded(
              PlaceStats.of(
                PlaceLog.of([
                  recordOf(chicago, VisitLevel.lived),
                  recordOf(toronto, VisitLevel.visited, n: 2),
                  recordOf(
                    PlaceRef.country(countryOf('IS')),
                    VisitLevel.airportOnly,
                    n: 3,
                  ),
                ]),
              ),
            ),
          ),
          ('error', const StatsState.error(VisitFailure.storage())),
        ]) {
          testWidgets('StatsView ($name)', (tester) async {
            final bloc = _MockStatsBloc();
            whenListen(
              bloc,
              const Stream<StatsState>.empty(),
              initialState: state,
            );
            await _pump(
              tester,
              BlocProvider<StatsBloc>.value(
                value: bloc,
                child: const StatsView(),
              ),
              scale: 2,
              direction: direction,
            );
            expect(tester.takeException(), isNull, reason: 'no overflow');
            expect(_unlocalized(tester), isEmpty);
          });
        }

        testWidgets('MilestonesView', (tester) async {
          final bloc = _MockMilestonesBloc();
          whenListen(
            bloc,
            const Stream<MilestonesState>.empty(),
            initialState: MilestonesState.loaded(
              PlaceMilestones.of(
                PlaceLog.of([recordOf(chicago, VisitLevel.lived)]),
              ),
            ),
          );
          await _pump(
            tester,
            BlocProvider<MilestonesBloc>.value(
              value: bloc,
              child: const MilestonesView(),
            ),
            scale: 2,
            direction: direction,
          );
          expect(tester.takeException(), isNull, reason: 'no overflow');
          expect(_unlocalized(tester), isEmpty);
        });

        testWidgets('PrintView', (tester) async {
          final bloc = _MockPrintBloc();
          whenListen(
            bloc,
            const Stream<PrintState>.empty(),
            initialState: PrintState.loaded(
              view: MapView.usStates,
              map: bundledMap(MapView.usStates),
              log: PlaceLog.of([recordOf(chicago, VisitLevel.lived)]),
              shareFailure: const Some(ShareFailure.unavailable()),
            ),
          );
          await _pump(
            tester,
            BlocProvider<PrintBloc>.value(
              value: bloc,
              child: const PrintView(),
            ),
            scale: 2,
            direction: direction,
          );
          expect(tester.takeException(), isNull, reason: 'no overflow');
          expect(_unlocalized(tester), isEmpty);
        });

        testWidgets('AccountView', (tester) async {
          final bloc = _MockAccountBloc();
          whenListen(
            bloc,
            const Stream<AccountState>.empty(),
            initialState: AccountState.signedOut(
              busy: true,
              failure: const Some(AuthFailure.rateLimited()),
              notice: Some(
                AccountNotice.resetSent(
                  AuthEmail.create('a@example.com')
                      .getOrElse((f) => fail('$f')),
                ),
              ),
            ),
          );
          await _pump(
            tester,
            BlocProvider<AccountBloc>.value(
              value: bloc,
              child: const AccountView(),
            ),
            scale: 2,
            direction: direction,
          );
          expect(tester.takeException(), isNull, reason: 'no overflow');
          expect(_unlocalized(tester), isEmpty);
        });

        testWidgets('ReviewSheet', (tester) async {
          await _pump(
            tester,
            Scaffold(
              body: withDetection(
                const ReviewSheet(),
                bloc: detectionBlocIn(sampleReview),
              ),
            ),
            scale: 2,
            direction: direction,
          );
          expect(tester.takeException(), isNull, reason: 'no overflow');
          expect(_unlocalized(tester), isEmpty);
        });

        testWidgets('SettingsPage', (tester) async {
          final settings = _MockSettingsBloc();
          whenListen(
            settings,
            const Stream<SettingsState>.empty(),
            initialState: const SettingsState.ready(AppSettings.defaults),
          );
          final offline = _MockOfflineBloc();
          whenListen(
            offline,
            const Stream<OfflineDataState>.empty(),
            initialState: const OfflineDataState.idle(),
          );
          await _pump(
            tester,
            MultiBlocProvider(
              providers: [
                BlocProvider<SettingsBloc>.value(value: settings),
                BlocProvider<OfflineDataBloc>.value(value: offline),
              ],
              child: const SettingsPage(),
            ),
            scale: 2,
            direction: direction,
          );
          expect(tester.takeException(), isNull, reason: 'no overflow');
          expect(_unlocalized(tester), isEmpty);
        });
      });
    }
  });
}
