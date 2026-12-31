import 'package:app_auth/app_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wherelog/design_system/adaptive_buttons.dart';
import 'package:wherelog/features/account/presentation/bloc/account_bloc.dart';
import 'package:wherelog/features/account/presentation/l10n/auth_failure_message.dart';
import 'package:wherelog/l10n/l10n.dart';
import 'package:wherelog/theme/theme_context.dart';

/// Signing in to sync marks across devices, or who is signed in.
class AccountView extends StatelessWidget {
  /// Creates the view.
  const new({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.accountTitle)),
    body: SafeArea(
      child: BlocBuilder<AccountBloc, AccountState>(
        builder: (context, state) => ListView(
          padding: EdgeInsets.all(context.spacing.md),
          children: [
            switch (state) {
              AccountUnavailable() => Text(context.l10n.accountUnavailable),
              AccountSignedOut(:final busy, :final failure, :final notice) =>
                _SignInForm(busy: busy, failure: failure, notice: notice),
              AccountSignedIn(:final user, :final busy, :final failure) =>
                _SignedIn(user: user, busy: busy, failure: failure),
            },
          ],
        ),
      ),
    ),
  );
}

class _SignInForm extends HookWidget {
  const new({required this.busy, required this.failure, required this.notice});

  final bool busy;
  final Option<AuthFailure> failure;
  final Option<AccountNotice> notice;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    final emailText = useTextEditingController();
    final passwordText = useTextEditingController();
    final email = AuthEmail.create(useValueListenable(emailText).text);
    final password = AuthPassword.create(useValueListenable(passwordText).text);
    final bloc = context.read<AccountBloc>();
    VoidCallback? withCredentials(
      AccountEvent Function(AuthEmail, AuthPassword) event,
    ) => switch ((busy, email, password)) {
      (false, Right(value: final email), Right(value: final password)) =>
        () => bloc.add(event(email, password)),
      _ => null,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.accountIntro, style: context.textTheme.bodyLarge),
        SizedBox(height: spacing.md),
        TextField(
          controller: emailText,
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          autocorrect: false,
          decoration: InputDecoration(labelText: l10n.accountEmail),
        ),
        SizedBox(height: spacing.sm),
        TextField(
          controller: passwordText,
          obscureText: true,
          autofillHints: const [AutofillHints.password],
          decoration: InputDecoration(
            labelText: l10n.accountPassword,
            helperText: l10n.accountPasswordHint,
          ),
        ),
        SizedBox(height: spacing.md),
        Wrap(
          spacing: spacing.sm,
          runSpacing: spacing.sm,
          children: [
            AdaptiveButton(
              label: l10n.accountSignIn,
              onPressed: withCredentials(AccountEvent.signInRequested),
            ),
            AdaptiveButton(
              label: l10n.accountSignUp,
              emphasis: ButtonEmphasis.standard,
              onPressed: withCredentials(AccountEvent.signUpRequested),
            ),
            AdaptiveButton(
              label: l10n.accountForgot,
              emphasis: ButtonEmphasis.subtle,
              onPressed: busy
                  ? null
                  : email.match(
                      (_) => null,
                      (email) =>
                          () => bloc.add(AccountEvent.resetRequested(email)),
                    ),
            ),
          ],
        ),
        if (busy) ...[
          SizedBox(height: spacing.md),
          Center(
            child: CircularProgressIndicator.adaptive(
              semanticsLabel: l10n.loadingSemanticLabel,
            ),
          ),
        ],
        ..._said(context, failure, notice),
      ],
    );
  }
}

class _SignedIn extends StatelessWidget {
  const new({required this.user, required this.busy, required this.failure});

  final AuthUser user;
  final bool busy;
  final Option<AuthFailure> failure;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          user.email.match(
            () => l10n.accountSignedInNoEmail,
            (email) => l10n.accountSignedInAs(email.value),
          ),
          style: context.textTheme.titleMedium,
        ),
        SizedBox(height: context.spacing.sm),
        Text(l10n.accountSyncing, style: context.textTheme.bodyMedium),
        SizedBox(height: context.spacing.md),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: AdaptiveButton(
            label: l10n.accountSignOut,
            emphasis: ButtonEmphasis.standard,
            onPressed: busy
                ? null
                : () => context.read<AccountBloc>().add(
                    const AccountEvent.signOutRequested(),
                  ),
          ),
        ),
        ..._said(context, failure, const None()),
      ],
    );
  }
}

List<Widget> _said(
  BuildContext context,
  Option<AuthFailure> failure,
  Option<AccountNotice> notice,
) {
  final l10n = context.l10n;
  final words = [
    if (failure case Some(value: final failure))
      (failure.message(l10n), context.colorScheme.error),
    if (notice case Some(value: final notice))
      (
        switch (notice) {
          AccountConfirmationSent(:final email) => l10n.accountConfirmSent(
            email.value,
          ),
          AccountResetSent(:final email) => l10n.accountResetSent(email.value),
        },
        context.colorScheme.onSurface,
      ),
  ];
  return [
    for (final (text, color) in words) ...[
      SizedBox(height: context.spacing.md),
      Semantics(
        liveRegion: true,
        child: Text(
          text,
          style: context.textTheme.bodyMedium?.copyWith(color: color),
        ),
      ),
    ],
  ];
}
