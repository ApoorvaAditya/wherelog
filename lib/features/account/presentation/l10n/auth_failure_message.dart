import 'package:app_auth/app_auth.dart';
import 'package:wherelog/l10n/l10n.dart';

/// The words for an [AuthFailure].
extension AuthFailureMessage on AuthFailure {
  /// What went wrong, in the app's language.
  String message(AppLocalizations l10n) => switch (this) {
    AuthInvalidCredentials() => l10n.accountErrorCredentials,
    AuthEmailNotConfirmed() => l10n.accountErrorNotConfirmed,
    AuthEmailAlreadyRegistered() => l10n.accountErrorTaken,
    AuthWeakPassword() => l10n.accountErrorWeakPassword,
    AuthRateLimited() => l10n.accountErrorRateLimited,
    AuthUnavailable() => l10n.accountErrorUnavailable,
    AuthNotSignedIn() ||
    AuthCancelled() ||
    AuthFailed() => l10n.accountErrorFailed,
  };
}
