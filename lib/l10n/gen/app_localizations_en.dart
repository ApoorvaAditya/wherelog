// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Wherelog';

  @override
  String get loadingSemanticLabel => 'Loading';

  @override
  String get retryButtonLabel => 'Try again';

  @override
  String get doneButtonLabel => 'Done';

  @override
  String get notFoundTitle => 'Page not found';

  @override
  String get notFoundMessage => 'The page you\'re looking for doesn\'t exist.';

  @override
  String get goHomeButtonLabel => 'Go to home';

  @override
  String get startupErrorMessage =>
      'The app couldn\'t start. Please close it and try again.';

  @override
  String get errorScreenMessage =>
      'Something went wrong on this screen. Go back and try again.';

  @override
  String get networkErrorNoConnection =>
      'You\'re offline. Check your connection and try again.';

  @override
  String get networkErrorTimeout =>
      'The request took too long. Please try again.';

  @override
  String get networkErrorUnauthorized =>
      'Your session has expired. Please sign in again.';

  @override
  String get networkErrorForbidden => 'You don\'t have permission to do that.';

  @override
  String get networkErrorNotFound =>
      'We couldn\'t find what you were looking for.';

  @override
  String get networkErrorRequestRejected =>
      'The request couldn\'t be completed.';

  @override
  String get networkErrorServer =>
      'Something went wrong on our side. Please try again later.';

  @override
  String get networkErrorBadResponse =>
      'We received an unexpected response. Please try again.';

  @override
  String get networkErrorCancelled => 'The request was cancelled.';

  @override
  String get networkErrorBadCertificate =>
      'A secure connection couldn\'t be established.';

  @override
  String get networkErrorUnexpected =>
      'Something went wrong. Please try again.';

  @override
  String get languageName => 'English';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsOpenTooltip => 'Open settings';

  @override
  String get settingsThemeSection => 'Theme';

  @override
  String get settingsThemeSystem => 'System default';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String get settingsThemeDark => 'Dark';

  @override
  String get settingsLanguageSection => 'Language';

  @override
  String get settingsLanguageSystem => 'System default';

  @override
  String get settingsErrorStorage =>
      'Couldn\'t save your settings. Please try again.';

  @override
  String get settingsErrorCorruptedData =>
      'Your saved settings couldn\'t be read, so defaults are in use.';

  @override
  String get offlineDataSection => 'Offline data';

  @override
  String get offlineDataDescription =>
      'Saved copies let the app show your last data when you have no connection. Clearing them frees space; the next time you\'re offline, that data won\'t be available.';

  @override
  String get offlineDataClearButton => 'Clear offline data';

  @override
  String get offlineDataCleared => 'Offline data cleared.';

  @override
  String get offlineDataClearFailed =>
      'Couldn\'t clear all offline data. Please try again.';

  @override
  String get mapViewWorld => 'World';

  @override
  String get mapViewUsStates => 'US states';

  @override
  String get mapViewUsCounties => 'US counties';

  @override
  String get mapViewSemanticLabel => 'Map to show';

  @override
  String get visitLevelLived => 'Lived';

  @override
  String get visitLevelStayedOvernight => 'Stayed overnight';

  @override
  String get visitLevelVisited => 'Visited';

  @override
  String get visitLevelPassedThrough => 'Passed through';

  @override
  String get visitLevelAirportOnly => 'Airport only';

  @override
  String get visitLevelCounts => 'Counts as visited';

  @override
  String get visitLevelDoesNotCount => 'Kept, but doesn\'t count';

  @override
  String get placeNotMarked => 'Not marked';

  @override
  String placeLevelFromInside(String level) {
    return '$level, from places inside it';
  }

  @override
  String get placeSheetHeader => 'How well do you know it?';

  @override
  String get placeClearMark => 'Clear mark';

  @override
  String get placesShowList => 'Show list';

  @override
  String get placesShowMap => 'Show map';

  @override
  String get placesSearchLabel => 'Search places';

  @override
  String get placesNoMatches => 'No places match';

  @override
  String placesVisitedSummary(int count, int total) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$countString of $totalString visited';
  }

  @override
  String placesMapSemanticLabel(String map) {
    return 'Map of $map. To mark places with a screen reader, show the list.';
  }

  @override
  String get placesLoadError => 'Your places could not be loaded.';

  @override
  String get placesRetry => 'Try again';

  @override
  String get placesSaveError => 'That change could not be saved.';

  @override
  String get statsTitle => 'Stats';

  @override
  String get statsOpenTooltip => 'Open stats';

  @override
  String get placeKindCountries => 'Countries';

  @override
  String get placeKindUsStates => 'US states';

  @override
  String get placeKindUsCounties => 'US counties';

  @override
  String get placeKindRegions => 'Regions';

  @override
  String get placeKindCities => 'Cities';

  @override
  String statsOfTotal(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'of $totalString';
  }

  @override
  String get statsMarked => 'marked';

  @override
  String statsShare(double share) {
    final intl.NumberFormat shareNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String shareString = shareNumberFormat.format(share);

    return '$shareString';
  }

  @override
  String statsNotCounted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString more passed through or airport only',
      one: '1 more passed through or airport only',
    );
    return '$_temp0';
  }

  @override
  String statsRowSemanticLabel(String kind, int count, String total) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$kind: $countString visited $total';
  }

  @override
  String get statsFootnote =>
      'Counts lived, stayed overnight and visited. Territories such as Greenland, and Washington, DC, stay on the map but are not counted.';

  @override
  String statsCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString';
  }

  @override
  String mapViewRegionsOf(String country) {
    return 'Regions of $country';
  }

  @override
  String get mapViewBackToWorld => 'World';

  @override
  String get placeShowRegions => 'Show regions';

  @override
  String get mapViewCities => 'Cities';

  @override
  String placesCitiesVisitedSummary(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString cities visited',
      one: '1 city visited',
    );
    return '$_temp0';
  }

  @override
  String get milestonesTitle => 'Milestones';

  @override
  String get milestonesOpenTooltip => 'Open milestones';

  @override
  String milestonesEarnedCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString earned';
  }

  @override
  String milestonesNextUp(String milestone, int have, int need) {
    final intl.NumberFormat haveNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String haveString = haveNumberFormat.format(have);
    final intl.NumberFormat needNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String needString = needNumberFormat.format(need);

    return 'Next up: $milestone, $haveString of $needString';
  }

  @override
  String get milestonesAllEarned => 'Every milestone is earned.';

  @override
  String milestoneProgress(int have, int need) {
    final intl.NumberFormat haveNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String haveString = haveNumberFormat.format(have);
    final intl.NumberFormat needNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String needString = needNumberFormat.format(need);

    return '$haveString of $needString';
  }

  @override
  String get milestoneEarned => 'Earned';

  @override
  String milestoneSemanticLabel(String milestone, String status) {
    return '$milestone: $status';
  }

  @override
  String milestoneCountries(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString countries';
  }

  @override
  String milestoneContinents(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString continents';
  }

  @override
  String get milestoneEveryContinent => 'Every continent';

  @override
  String milestoneUsStates(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString states';
  }

  @override
  String get milestoneHalfTheStates => 'Half the states';

  @override
  String get milestoneAllStates => 'All 50 states';

  @override
  String get milestoneGreatLakes => 'Great Lakes states';

  @override
  String get milestoneWestCoast => 'West Coast';

  @override
  String get milestoneFourCorners => 'Four Corners';

  @override
  String milestoneUsCounties(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString counties';
  }

  @override
  String get milestoneEveryCountyOfAState => 'Every county in a state';

  @override
  String get printTitle => 'Share a print';

  @override
  String get printOpenTooltip => 'Share a print';

  @override
  String get printHeadline => 'Where I\'ve been';

  @override
  String get printShare => 'Share';

  @override
  String get printShareText => 'Where I\'ve been, marked in Wherelog';

  @override
  String get printShareError => 'Couldn\'t open the share sheet. Try again.';

  @override
  String printSemanticLabel(String map) {
    return 'Print of the $map map';
  }

  @override
  String get reviewOpenTooltip => 'Places from your location';

  @override
  String get reviewTitle => 'Places from your location';

  @override
  String get reviewSwitch => 'Find places as I travel';

  @override
  String get reviewSwitchHint =>
      'Checks roughly where you are after you move a few kilometers. Nothing is marked until you confirm it here.';

  @override
  String get reviewAccessWhileOpen =>
      'Places are found only while Wherelog is open. To find them in the background, allow location all the time in your phone\'s settings.';

  @override
  String get reviewAccessDenied =>
      'Location access is off. You can allow it in your phone\'s settings.';

  @override
  String get reviewAccessUnavailable =>
      'Location isn\'t available on this device right now.';

  @override
  String get reviewWaiting => 'To review';

  @override
  String get reviewNothing => 'Nothing to review.';

  @override
  String reviewSeenOn(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return 'Seen $dateString';
  }

  @override
  String reviewWhereSeen(String where, String seen) {
    return '$where · $seen';
  }

  @override
  String reviewDismiss(String place) {
    return 'Dismiss $place';
  }

  @override
  String reviewBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places to review',
      one: '1 place to review',
    );
    return '$_temp0';
  }

  @override
  String get reviewBannerAction => 'Review';

  @override
  String get reviewNoticeTitle => 'Wherelog is finding places';

  @override
  String get reviewNoticeText =>
      'Turn this off under Places from your location.';

  @override
  String get accountSection => 'Sync';

  @override
  String get accountOpen => 'Sync across devices';

  @override
  String get accountOpenHint =>
      'Sign in to keep your places on all your devices.';

  @override
  String get accountTitle => 'Sync';

  @override
  String get accountUnavailable =>
      'Sync isn\'t set up in this version of Wherelog, so your places stay on this device.';

  @override
  String get accountIntro =>
      'Sign in to keep your places on all your devices. Everything also works without an account.';

  @override
  String get accountEmail => 'Email';

  @override
  String get accountPassword => 'Password';

  @override
  String get accountPasswordHint => 'At least 8 characters';

  @override
  String get accountSignIn => 'Sign in';

  @override
  String get accountSignUp => 'Create account';

  @override
  String get accountForgot => 'Forgot password';

  @override
  String accountSignedInAs(String email) {
    return 'Signed in as $email';
  }

  @override
  String get accountSignedInNoEmail => 'Signed in';

  @override
  String get accountSyncing => 'Your places sync whenever they change.';

  @override
  String get accountSignOut => 'Sign out';

  @override
  String accountConfirmSent(String email) {
    return 'Check $email for a link to confirm your account, then sign in.';
  }

  @override
  String accountResetSent(String email) {
    return 'If $email has an account, a link to choose a new password is on its way.';
  }

  @override
  String get accountErrorCredentials =>
      'That email and password don\'t match an account.';

  @override
  String get accountErrorNotConfirmed =>
      'Confirm your email first, using the link we sent.';

  @override
  String get accountErrorTaken =>
      'That email already has an account. Try signing in.';

  @override
  String get accountErrorWeakPassword => 'Choose a longer password.';

  @override
  String get accountErrorRateLimited =>
      'Too many tries. Wait a minute, then try again.';

  @override
  String get accountErrorUnavailable =>
      'The sync server can\'t be reached right now. Try again later.';

  @override
  String get accountErrorFailed => 'That didn\'t work. Try again.';
}
