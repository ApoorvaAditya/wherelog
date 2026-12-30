import 'package:alchemist/alchemist.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/features/places/domain/value_objects/map_view.dart';
import 'package:wherelog/features/places/presentation/bloc/print_bloc.dart';
import 'package:wherelog/features/places/presentation/pages/print_view.dart';
import 'package:wherelog/theme/app_theme.dart';

import '../../../../helpers/golden.dart';
import 'print_view_test.dart' show samplePrint;

class _MockPrintBloc extends MockBloc<PrintEvent, PrintState>
    implements PrintBloc;

Widget _view(MapView view, {ThemeData? theme}) {
  final bloc = _MockPrintBloc();
  whenListen(
    bloc,
    const Stream<PrintState>.empty(),
    initialState: samplePrint(view),
  );
  return goldenScreen(
    BlocProvider<PrintBloc>.value(value: bloc, child: const PrintView()),
    theme: theme,
  );
}

Future<void> main() async {
  await goldenTest(
    'PrintView',
    fileName: 'print_view',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        GoldenTestScenario(name: 'world', child: _view(MapView.world)),
        GoldenTestScenario(
          name: 'US states, dark',
          child: _view(MapView.usStates, theme: AppTheme.dark()),
        ),
      ],
    ),
  );
}
