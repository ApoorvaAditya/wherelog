import 'package:alchemist/alchemist.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/features/places/presentation/bloc/milestones_bloc.dart';
import 'package:wherelog/features/places/presentation/pages/milestones_view.dart';
import 'package:wherelog/theme/app_theme.dart';

import '../../../../helpers/golden.dart';
import 'milestones_view_test.dart' show sampleMilestones;

class _MockMilestonesBloc extends MockBloc<MilestonesEvent, MilestonesState>
    implements MilestonesBloc;

Widget _view({ThemeData? theme}) {
  final bloc = _MockMilestonesBloc();
  whenListen(
    bloc,
    const Stream<MilestonesState>.empty(),
    initialState: sampleMilestones,
  );
  return goldenScreen(
    BlocProvider<MilestonesBloc>.value(
      value: bloc,
      child: const MilestonesView(),
    ),
    theme: theme,
  );
}

Future<void> main() async {
  await goldenTest(
    'MilestonesView',
    fileName: 'milestones_view',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        GoldenTestScenario(name: 'light', child: _view()),
        GoldenTestScenario(
          name: 'dark',
          child: _view(theme: AppTheme.dark()),
        ),
      ],
    ),
  );
}
