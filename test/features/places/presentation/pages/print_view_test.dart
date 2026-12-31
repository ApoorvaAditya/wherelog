import 'package:app_share/app_share.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wherelog/features/places/domain/failures/visit_failure.dart';
import 'package:wherelog/features/places/domain/services/place_log.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/domain/value_objects/place_ref.dart';
import 'package:wherelog/features/places/domain/value_objects/visit_level.dart';
import 'package:wherelog/features/places/presentation/bloc/places_bloc.dart';
import 'package:wherelog/features/places/presentation/bloc/print_bloc.dart';
import 'package:wherelog/features/places/presentation/pages/print_view.dart';
import 'package:wherelog/features/places/presentation/widgets/map_print.dart';
import 'package:wherelog/theme/app_theme.dart';

import '../../../../helpers/places_fixtures.dart';
import '../../../../helpers/places_maps.dart';
import '../../../../helpers/pump_app.dart';

class _MockPrintBloc extends MockBloc<PrintEvent, PrintState>
    implements PrintBloc;

/// France, Japan, Illinois and Cook County marked.
final PlaceLog sampleLog = PlaceLog.of([
  recordOf(france, VisitLevel.lived),
  recordOf(PlaceRef.country(countryOf('JP')), VisitLevel.visited, n: 3),
  recordOf(cookCounty, VisitLevel.stayedOvernight, n: 2),
]);

/// The print of [view] with [sampleLog].
PrintState samplePrint(MapView view) => PrintState.loaded(
  view: view,
  map: bundledMap(view),
  log: sampleLog,
  shareFailure: const None(),
);

void main() {
  late _MockPrintBloc bloc;

  setUpAll(() => registerFallbackValue(const PrintEvent.shown(MapView.world)));
  setUp(() => bloc = _MockPrintBloc());

  Future<void> pumpView(
    WidgetTester tester,
    PrintState state, {
    ThemeData? theme,
  }) async {
    whenListen(bloc, const Stream<PrintState>.empty(), initialState: state);
    await tester.pumpApp(
      BlocProvider<PrintBloc>.value(value: bloc, child: const PrintView()),
      theme: theme,
    );
  }

  testWidgets('shows a spinner while loading', (tester) async {
    await pumpView(tester, const PrintState.loading(MapView.usStates));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('offers to try again when loading failed', (tester) async {
    await pumpView(
      tester,
      const PrintState.error(
        MapView.usCounties,
        PlacesLoadFailure.visits(VisitFailure.storage()),
      ),
    );
    await tester.tap(find.text('Try again'));
    verify(() => bloc.add(const PrintEvent.shown(MapView.usCounties)))
        .called(1);
  });

  testWidgets('shows the print with the counts, and switches maps', (
    tester,
  ) async {
    await pumpView(tester, samplePrint(MapView.world));
    expect(find.byType(MapPrint), findsOneWidget);
    expect(find.text("Where I've been"), findsOneWidget);
    // France, Japan and the US; Illinois and Cook County.
    await tester.drag(find.byType(ListView), const Offset(0, -2000));
    await tester.pump();
    expect(find.text('3'), findsOneWidget);
    expect(find.text('1'), findsNWidgets(2));
    await tester.drag(find.byType(ListView), const Offset(0, 2000));
    await tester.pump();
    await tester.tap(find.text('US states').first);
    verify(() => bloc.add(const PrintEvent.shown(MapView.usStates))).called(1);
  });

  testWidgets('shares the print as a PNG', (tester) async {
    await pumpView(tester, samplePrint(MapView.usStates));
    await tester.scrollUntilVisible(find.text('Share'), 200);
    await tester.tap(find.text('Share'));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(seconds: 1)),
    );
    await tester.pump();
    final events = verify(() => bloc.add(captureAny())).captured;
    expect(
      events.single,
      isA<PrintShared>().having(
        (event) => event.image.map((image) => image.fileName),
        'file name',
        const Some(printFileName),
      ),
    );
  });

  testWidgets('says so when the share sheet failed', (tester) async {
    await pumpView(
      tester,
      PrintState.loaded(
        view: MapView.world,
        map: bundledMap(MapView.world),
        log: sampleLog,
        shareFailure: const Some(ShareFailure.unavailable()),
      ),
    );
    final error = find.text("Couldn't open the share sheet. Try again.");
    await tester.scrollUntilVisible(error, 200);
    expect(error, findsOneWidget);
  });

  test('a print that is not on screen is not captured', () async {
    expect(await capturePng(GlobalKey()), const None());
  });

  group('accessibility guidelines', () {
    for (final MapEntry(key: name, value: theme) in {
      'light': AppTheme.light(),
      'dark': AppTheme.dark(),
    }.entries) {
      testWidgets('$name meets guidelines', (tester) async {
        final semantics = tester.ensureSemantics();
        await pumpView(tester, samplePrint(MapView.world), theme: theme);
        expect(find.bySemanticsLabel('Print of the World map'), findsOneWidget);
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        semantics.dispose();
      });
    }
  });
}
