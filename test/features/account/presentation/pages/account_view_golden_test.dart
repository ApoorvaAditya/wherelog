import 'package:alchemist/alchemist.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/features/account/presentation/bloc/account_bloc.dart';
import 'package:wherelog/features/account/presentation/pages/account_view.dart';
import 'package:wherelog/theme/app_theme.dart';

import '../../../../helpers/golden.dart';
import '../bloc/account_bloc_test.dart';
import 'account_view_test.dart' show signedOutAccount;

class _MockAccountBloc extends MockBloc<AccountEvent, AccountState>
    implements AccountBloc;

Widget _view(AccountState state, {ThemeData? theme}) {
  final bloc = _MockAccountBloc();
  whenListen(bloc, const Stream<AccountState>.empty(), initialState: state);
  return goldenScreen(
    BlocProvider<AccountBloc>.value(value: bloc, child: const AccountView()),
    theme: theme,
  );
}

Future<void> main() async {
  await goldenTest(
    'AccountView',
    fileName: 'account_view',
    builder: () => GoldenTestGroup(
      columns: 2,
      children: [
        GoldenTestScenario(name: 'signed out', child: _view(signedOutAccount)),
        GoldenTestScenario(
          name: 'signed in, dark',
          child: _view(
            AccountState.signedIn(
              user: sampleUser(),
              busy: false,
              failure: const None(),
            ),
            theme: AppTheme.dark(),
          ),
        ),
      ],
    ),
  );
}
