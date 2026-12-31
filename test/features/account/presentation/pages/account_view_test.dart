import 'package:app_auth/app_auth.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wherelog/features/account/presentation/bloc/account_bloc.dart';
import 'package:wherelog/features/account/presentation/l10n/auth_failure_message.dart';
import 'package:wherelog/features/account/presentation/pages/account_view.dart';
import 'package:wherelog/l10n/l10n.dart';
import 'package:wherelog/theme/app_theme.dart';

import '../../../../helpers/pump_app.dart';
import '../bloc/account_bloc_test.dart';

class _MockAccountBloc extends MockBloc<AccountEvent, AccountState>
    implements AccountBloc;

/// Nobody signed in, nothing running.
const AccountState signedOutAccount = AccountState.signedOut(
  busy: false,
  failure: None(),
  notice: None(),
);

void main() {
  late _MockAccountBloc bloc;

  setUpAll(() => registerFallbackValue(const AccountEvent.started()));

  Future<void> pumpView(
    WidgetTester tester,
    AccountState state, {
    ThemeData? theme,
  }) async {
    bloc = _MockAccountBloc();
    whenListen(bloc, const Stream<AccountState>.empty(), initialState: state);
    await tester.pumpApp(
      BlocProvider<AccountBloc>.value(value: bloc, child: const AccountView()),
      theme: theme,
    );
  }

  Future<void> fillIn(
    WidgetTester tester,
    String email,
    String password,
  ) async {
    await tester.enterText(find.byType(TextField).first, email);
    await tester.enterText(find.byType(TextField).last, password);
    await tester.pump();
  }

  testWidgets('says when the build has no sync server', (tester) async {
    await pumpView(tester, const AccountState.unavailable());
    expect(find.textContaining("Sync isn't set up"), findsOneWidget);
  });

  testWidgets('signs in and up once the email and password are valid', (
    tester,
  ) async {
    await pumpView(tester, signedOutAccount);
    await tester.tap(find.text('Sign in'));
    verifyNever(() => bloc.add(any()));

    await fillIn(tester, 'apoorva@example.com', 'short');
    await tester.tap(find.text('Sign in'));
    verifyNever(() => bloc.add(any()));

    await fillIn(tester, ' apoorva@example.com ', 'correct horse');
    await tester.tap(find.text('Sign in'));
    await tester.tap(find.text('Create account'));
    await tester.tap(find.text('Forgot password'));
    verifyInOrder([
      () => bloc.add(
        AccountEvent.signInRequested(sampleEmail(), samplePassword()),
      ),
      () => bloc.add(
        AccountEvent.signUpRequested(sampleEmail(), samplePassword()),
      ),
      () => bloc.add(AccountEvent.resetRequested(sampleEmail())),
    ]);
  });

  testWidgets('waits while a request runs, then says how it went', (
    tester,
  ) async {
    await pumpView(
      tester,
      const AccountState.signedOut(busy: true, failure: None(), notice: None()),
    );
    await fillIn(tester, 'apoorva@example.com', 'correct horse');
    await tester.tap(find.text('Sign in'));
    await tester.tap(find.text('Forgot password'));
    verifyNever(() => bloc.add(any()));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await pumpView(
      tester,
      AccountState.signedOut(
        busy: false,
        failure: const Some(AuthFailure.emailAlreadyRegistered()),
        notice: Some(AccountNotice.resetSent(sampleEmail())),
      ),
    );
    expect(find.textContaining('already has an account'), findsOneWidget);
    expect(find.textContaining('If apoorva@example.com has'), findsOneWidget);

    await pumpView(
      tester,
      AccountState.signedOut(
        busy: false,
        failure: const None(),
        notice: Some(AccountNotice.confirmationSent(sampleEmail())),
      ),
    );
    expect(find.textContaining('Check apoorva@example.com'), findsOneWidget);
  });

  testWidgets('shows who is signed in, and signs out', (tester) async {
    await pumpView(
      tester,
      AccountState.signedIn(
        user: sampleUser(),
        busy: false,
        failure: const Some(AuthFailure.unavailable()),
      ),
    );
    expect(find.text('Signed in as apoorva@example.com'), findsOneWidget);
    expect(find.textContaining("can't be reached"), findsOneWidget);
    await tester.tap(find.text('Sign out'));
    verify(() => bloc.add(const AccountEvent.signOutRequested())).called(1);

    await pumpView(
      tester,
      AccountState.signedIn(
        user: sampleUser().copyWith(email: const None()),
        busy: true,
        failure: const None(),
      ),
    );
    expect(find.text('Signed in'), findsOneWidget);
    await tester.tap(find.text('Sign out'));
    verifyNever(() => bloc.add(any()));
  });

  test('every failure has words', () async {
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    final messages = {
      for (final failure in const [
        AuthFailure.invalidCredentials(),
        AuthFailure.emailNotConfirmed(),
        AuthFailure.emailAlreadyRegistered(),
        AuthFailure.weakPassword(),
        AuthFailure.rateLimited(),
        AuthFailure.unavailable(),
        AuthFailure.notSignedIn(),
        AuthFailure.cancelled(),
        AuthFailure.failed(),
      ])
        failure.message(l10n),
    };
    expect(messages, hasLength(7));
  });

  group('accessibility guidelines', () {
    for (final MapEntry(key: name, value: theme) in {
      'light': AppTheme.light(),
      'dark': AppTheme.dark(),
    }.entries) {
      testWidgets('$name meets guidelines', (tester) async {
        final semantics = tester.ensureSemantics();
        await pumpView(tester, signedOutAccount, theme: theme);
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        semantics.dispose();
      });
    }
  });
}
