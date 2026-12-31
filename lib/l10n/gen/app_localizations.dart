import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  /// Application name shown in the OS task switcher and browser tab.
  ///
  /// In en, this message translates to:
  /// **'Wherelog'**
  String get appTitle;

  /// Screen reader label for loading indicators.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loadingSemanticLabel;

  /// Button that retries a failed action.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retryButtonLabel;

  /// Button that takes over what was picked and closes the sheet, e.g. of a date.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get doneButtonLabel;

  /// Title shown for an unknown route or deep link.
  ///
  /// In en, this message translates to:
  /// **'Page not found'**
  String get notFoundTitle;

  /// Body text shown for an unknown route or deep link.
  ///
  /// In en, this message translates to:
  /// **'The page you\'re looking for doesn\'t exist.'**
  String get notFoundMessage;

  /// Button that navigates back to the home screen.
  ///
  /// In en, this message translates to:
  /// **'Go to home'**
  String get goHomeButtonLabel;

  /// Shown when app initialisation fails before the main UI can load.
  ///
  /// In en, this message translates to:
  /// **'The app couldn\'t start. Please close it and try again.'**
  String get startupErrorMessage;

  /// Shown in place of a part of the UI that failed to build (release builds replace the red error screen with it).
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on this screen. Go back and try again.'**
  String get errorScreenMessage;

  /// Shown when the device has no network connection.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. Check your connection and try again.'**
  String get networkErrorNoConnection;

  /// Shown when a network request times out.
  ///
  /// In en, this message translates to:
  /// **'The request took too long. Please try again.'**
  String get networkErrorTimeout;

  /// Shown on HTTP 401.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please sign in again.'**
  String get networkErrorUnauthorized;

  /// Shown on HTTP 403.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to do that.'**
  String get networkErrorForbidden;

  /// Shown on HTTP 404.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find what you were looking for.'**
  String get networkErrorNotFound;

  /// Shown on other HTTP 4xx responses.
  ///
  /// In en, this message translates to:
  /// **'The request couldn\'t be completed.'**
  String get networkErrorRequestRejected;

  /// Shown on HTTP 5xx responses.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on our side. Please try again later.'**
  String get networkErrorServer;

  /// Shown when a response cannot be parsed.
  ///
  /// In en, this message translates to:
  /// **'We received an unexpected response. Please try again.'**
  String get networkErrorBadResponse;

  /// Shown when the app cancels a request.
  ///
  /// In en, this message translates to:
  /// **'The request was cancelled.'**
  String get networkErrorCancelled;

  /// Shown when TLS certificate validation fails.
  ///
  /// In en, this message translates to:
  /// **'A secure connection couldn\'t be established.'**
  String get networkErrorBadCertificate;

  /// Shown for any other network error.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get networkErrorUnexpected;

  /// This language's name written in itself (shown in the language picker).
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageName;

  /// Title of the settings screen.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Tooltip and screen reader label for the settings button.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get settingsOpenTooltip;

  /// Heading of the theme options.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsThemeSection;

  /// Theme option that follows the OS.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get settingsThemeSystem;

  /// Light theme option.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// Dark theme option.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// Heading of the language options.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguageSection;

  /// Language option that follows the OS.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get settingsLanguageSystem;

  /// Shown when settings cannot be read or written.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save your settings. Please try again.'**
  String get settingsErrorStorage;

  /// Shown when stored settings are invalid.
  ///
  /// In en, this message translates to:
  /// **'Your saved settings couldn\'t be read, so defaults are in use.'**
  String get settingsErrorCorruptedData;

  /// Section title on the settings screen for saved copies of data.
  ///
  /// In en, this message translates to:
  /// **'Offline data'**
  String get offlineDataSection;

  /// Explains what offline data is and what clearing it does.
  ///
  /// In en, this message translates to:
  /// **'Saved copies let the app show your last data when you have no connection. Clearing them frees space; the next time you\'re offline, that data won\'t be available.'**
  String get offlineDataDescription;

  /// Button that deletes every saved copy of fetched data.
  ///
  /// In en, this message translates to:
  /// **'Clear offline data'**
  String get offlineDataClearButton;

  /// Shown after the saved copies were deleted.
  ///
  /// In en, this message translates to:
  /// **'Offline data cleared.'**
  String get offlineDataCleared;

  /// Shown when some saved copies could not be deleted.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t clear all offline data. Please try again.'**
  String get offlineDataClearFailed;

  /// Map choice: every country, on a globe.
  ///
  /// In en, this message translates to:
  /// **'World'**
  String get mapViewWorld;

  /// Map choice: the US states.
  ///
  /// In en, this message translates to:
  /// **'US states'**
  String get mapViewUsStates;

  /// Map choice: the US counties.
  ///
  /// In en, this message translates to:
  /// **'US counties'**
  String get mapViewUsCounties;

  /// Screen reader label of the control that picks the map.
  ///
  /// In en, this message translates to:
  /// **'Map to show'**
  String get mapViewSemanticLabel;

  /// Visit level: lived in the place.
  ///
  /// In en, this message translates to:
  /// **'Lived'**
  String get visitLevelLived;

  /// Visit level: spent at least one night.
  ///
  /// In en, this message translates to:
  /// **'Stayed overnight'**
  String get visitLevelStayedOvernight;

  /// Visit level: spent time there.
  ///
  /// In en, this message translates to:
  /// **'Visited'**
  String get visitLevelVisited;

  /// Visit level: drove or rode through. Kept, does not count.
  ///
  /// In en, this message translates to:
  /// **'Passed through'**
  String get visitLevelPassedThrough;

  /// Visit level: only changed planes there. Kept, does not count.
  ///
  /// In en, this message translates to:
  /// **'Airport only'**
  String get visitLevelAirportOnly;

  /// Under a visit level that counts toward the totals.
  ///
  /// In en, this message translates to:
  /// **'Counts as visited'**
  String get visitLevelCounts;

  /// Under a visit level that is saved but not counted.
  ///
  /// In en, this message translates to:
  /// **'Kept, but doesn\'t count'**
  String get visitLevelDoesNotCount;

  /// A place that has no visit level.
  ///
  /// In en, this message translates to:
  /// **'Not marked'**
  String get placeNotMarked;

  /// A place's level that rolls up from places inside it, not marked by hand.
  ///
  /// In en, this message translates to:
  /// **'{level}, from places inside it'**
  String placeLevelFromInside(String level);

  /// Header above the visit levels in the sheet of one place.
  ///
  /// In en, this message translates to:
  /// **'How well do you know it?'**
  String get placeSheetHeader;

  /// Button that removes the mark of a place.
  ///
  /// In en, this message translates to:
  /// **'Clear mark'**
  String get placeClearMark;

  /// Button that shows the places as a list.
  ///
  /// In en, this message translates to:
  /// **'Show list'**
  String get placesShowList;

  /// Button that shows the places on a map.
  ///
  /// In en, this message translates to:
  /// **'Show map'**
  String get placesShowMap;

  /// Label of the search field above the list of places.
  ///
  /// In en, this message translates to:
  /// **'Search places'**
  String get placesSearchLabel;

  /// Shown when the search finds no place.
  ///
  /// In en, this message translates to:
  /// **'No places match'**
  String get placesNoMatches;

  /// How many places of the map count as visited.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} visited'**
  String placesVisitedSummary(int count, int total);

  /// Screen reader label of the map drawing.
  ///
  /// In en, this message translates to:
  /// **'Map of {map}. To mark places with a screen reader, show the list.'**
  String placesMapSemanticLabel(String map);

  /// Shown when the map or the saved places cannot be read.
  ///
  /// In en, this message translates to:
  /// **'Your places could not be loaded.'**
  String get placesLoadError;

  /// Button that loads the places again.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get placesRetry;

  /// Shown when marking or clearing a place failed.
  ///
  /// In en, this message translates to:
  /// **'That change could not be saved.'**
  String get placesSaveError;

  /// Title of the stats screen.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get statsTitle;

  /// Button on the places screen that opens the stats screen.
  ///
  /// In en, this message translates to:
  /// **'Open stats'**
  String get statsOpenTooltip;

  /// Stats row for countries.
  ///
  /// In en, this message translates to:
  /// **'Countries'**
  String get placeKindCountries;

  /// Stats row for the 50 US states.
  ///
  /// In en, this message translates to:
  /// **'US states'**
  String get placeKindUsStates;

  /// Stats row for US counties.
  ///
  /// In en, this message translates to:
  /// **'US counties'**
  String get placeKindUsCounties;

  /// Stats row for first-level regions of countries other than the US, such as Ontario.
  ///
  /// In en, this message translates to:
  /// **'Regions'**
  String get placeKindRegions;

  /// Stats row for cities and towns.
  ///
  /// In en, this message translates to:
  /// **'Cities'**
  String get placeKindCities;

  /// Next to a count of visited places: how many there are in all.
  ///
  /// In en, this message translates to:
  /// **'of {total}'**
  String statsOfTotal(int total);

  /// Next to a count of visited places when there is no total, such as cities.
  ///
  /// In en, this message translates to:
  /// **'marked'**
  String get statsMarked;

  /// The share of places visited, as a percentage.
  ///
  /// In en, this message translates to:
  /// **'{share}'**
  String statsShare(double share);

  /// Under a stats row: places saved at levels that do not count as visited.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more passed through or airport only} other{{count} more passed through or airport only}}'**
  String statsNotCounted(int count);

  /// Screen reader text for one stats row, such as 'Countries: 12 visited of 195'.
  ///
  /// In en, this message translates to:
  /// **'{kind}: {count} visited {total}'**
  String statsRowSemanticLabel(String kind, int count, String total);

  /// Note at the bottom of the stats screen saying which levels and places count.
  ///
  /// In en, this message translates to:
  /// **'Counts lived, stayed overnight and visited. Territories such as Greenland, and Washington, DC, stay on the map but are not counted.'**
  String get statsFootnote;

  /// How many places of a kind count as visited, set large.
  ///
  /// In en, this message translates to:
  /// **'{count}'**
  String statsCount(int count);

  /// Title of the map of one country's first-level regions, such as 'Regions of Canada'.
  ///
  /// In en, this message translates to:
  /// **'Regions of {country}'**
  String mapViewRegionsOf(String country);

  /// Button on a country's regions map that goes back to the world map.
  ///
  /// In en, this message translates to:
  /// **'World'**
  String get mapViewBackToWorld;

  /// Button on a country's sheet that opens the map of its regions, such as Canada's provinces.
  ///
  /// In en, this message translates to:
  /// **'Show regions'**
  String get placeShowRegions;

  /// Segment of the places screen that lists cities.
  ///
  /// In en, this message translates to:
  /// **'Cities'**
  String get mapViewCities;

  /// How many cities count as visited, above the city list.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 city visited} other{{count} cities visited}}'**
  String placesCitiesVisitedSummary(int count);

  /// Title of the milestones screen.
  ///
  /// In en, this message translates to:
  /// **'Milestones'**
  String get milestonesTitle;

  /// Button on the stats screen that opens the milestones screen.
  ///
  /// In en, this message translates to:
  /// **'Open milestones'**
  String get milestonesOpenTooltip;

  /// How many milestones are earned, under the title.
  ///
  /// In en, this message translates to:
  /// **'{count} earned'**
  String milestonesEarnedCount(int count);

  /// The milestone closest to being earned.
  ///
  /// In en, this message translates to:
  /// **'Next up: {milestone}, {have} of {need}'**
  String milestonesNextUp(String milestone, int have, int need);

  /// Shown when no milestone is left to earn.
  ///
  /// In en, this message translates to:
  /// **'Every milestone is earned.'**
  String get milestonesAllEarned;

  /// How far along a milestone is.
  ///
  /// In en, this message translates to:
  /// **'{have} of {need}'**
  String milestoneProgress(int have, int need);

  /// On a milestone that is earned.
  ///
  /// In en, this message translates to:
  /// **'Earned'**
  String get milestoneEarned;

  /// Screen reader text for one milestone, such as '10 countries: Earned'.
  ///
  /// In en, this message translates to:
  /// **'{milestone}: {status}'**
  String milestoneSemanticLabel(String milestone, String status);

  /// Milestone: this many countries visited.
  ///
  /// In en, this message translates to:
  /// **'{count} countries'**
  String milestoneCountries(int count);

  /// Milestone: countries visited on this many continents.
  ///
  /// In en, this message translates to:
  /// **'{count} continents'**
  String milestoneContinents(int count);

  /// Milestone: a country visited on each of the six inhabited continents.
  ///
  /// In en, this message translates to:
  /// **'Every continent'**
  String get milestoneEveryContinent;

  /// Milestone: this many US states visited.
  ///
  /// In en, this message translates to:
  /// **'{count} states'**
  String milestoneUsStates(int count);

  /// Milestone: 25 of the 50 US states visited.
  ///
  /// In en, this message translates to:
  /// **'Half the states'**
  String get milestoneHalfTheStates;

  /// Milestone: every US state visited.
  ///
  /// In en, this message translates to:
  /// **'All 50 states'**
  String get milestoneAllStates;

  /// Milestone: the 8 US states on the Great Lakes visited.
  ///
  /// In en, this message translates to:
  /// **'Great Lakes states'**
  String get milestoneGreatLakes;

  /// Milestone: California, Oregon and Washington visited.
  ///
  /// In en, this message translates to:
  /// **'West Coast'**
  String get milestoneWestCoast;

  /// Milestone: Arizona, Colorado, New Mexico and Utah visited.
  ///
  /// In en, this message translates to:
  /// **'Four Corners'**
  String get milestoneFourCorners;

  /// Milestone: this many US counties visited.
  ///
  /// In en, this message translates to:
  /// **'{count} counties'**
  String milestoneUsCounties(int count);

  /// Milestone: every county of one US state visited.
  ///
  /// In en, this message translates to:
  /// **'Every county in a state'**
  String get milestoneEveryCountyOfAState;

  /// Title of the screen that previews and shares a map image.
  ///
  /// In en, this message translates to:
  /// **'Share a print'**
  String get printTitle;

  /// Button on the places screen that opens the share print screen.
  ///
  /// In en, this message translates to:
  /// **'Share a print'**
  String get printOpenTooltip;

  /// Headline printed on the shared map image.
  ///
  /// In en, this message translates to:
  /// **'Where I\'ve been'**
  String get printHeadline;

  /// Button that opens the share sheet with the map image.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get printShare;

  /// Text shared along with the map image.
  ///
  /// In en, this message translates to:
  /// **'Where I\'ve been, marked in Wherelog'**
  String get printShareText;

  /// Shown when sharing the map image fails.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the share sheet. Try again.'**
  String get printShareError;

  /// Screen reader label for the print preview.
  ///
  /// In en, this message translates to:
  /// **'Print of the {map} map'**
  String printSemanticLabel(String map);

  /// App bar button that opens the places found from the phone's location.
  ///
  /// In en, this message translates to:
  /// **'Places from your location'**
  String get reviewOpenTooltip;

  /// Title of the sheet with places found from the phone's location.
  ///
  /// In en, this message translates to:
  /// **'Places from your location'**
  String get reviewTitle;

  /// Switch that turns finding places from the phone's location on or off.
  ///
  /// In en, this message translates to:
  /// **'Find places as I travel'**
  String get reviewSwitch;

  /// Explains the switch that finds places from the phone's location.
  ///
  /// In en, this message translates to:
  /// **'Checks roughly where you are after you move a few kilometers. Nothing is marked until you confirm it here.'**
  String get reviewSwitchHint;

  /// Shown when location is allowed only while the app is open.
  ///
  /// In en, this message translates to:
  /// **'Places are found only while Wherelog is open. To find them in the background, allow location all the time in your phone\'s settings.'**
  String get reviewAccessWhileOpen;

  /// Shown when location access was not allowed.
  ///
  /// In en, this message translates to:
  /// **'Location access is off. You can allow it in your phone\'s settings.'**
  String get reviewAccessDenied;

  /// Shown when the device has no location, or it is turned off.
  ///
  /// In en, this message translates to:
  /// **'Location isn\'t available on this device right now.'**
  String get reviewAccessUnavailable;

  /// Header of the list of places waiting to be confirmed.
  ///
  /// In en, this message translates to:
  /// **'To review'**
  String get reviewWaiting;

  /// Shown when no found places are waiting.
  ///
  /// In en, this message translates to:
  /// **'Nothing to review.'**
  String get reviewNothing;

  /// When a found place was first seen.
  ///
  /// In en, this message translates to:
  /// **'Seen {date}'**
  String reviewSeenOn(DateTime date);

  /// A found place's state or country, then when it was seen.
  ///
  /// In en, this message translates to:
  /// **'{where} · {seen}'**
  String reviewWhereSeen(String where, String seen);

  /// Button that removes a found place from the list without marking it.
  ///
  /// In en, this message translates to:
  /// **'Dismiss {place}'**
  String reviewDismiss(String place);

  /// Banner on the places screen when found places are waiting.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 place to review} other{{count} places to review}}'**
  String reviewBanner(int count);

  /// Button on the banner that opens the found places.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get reviewBannerAction;

  /// Title of the Android notification shown while places are found in the background.
  ///
  /// In en, this message translates to:
  /// **'Wherelog is finding places'**
  String get reviewNoticeTitle;

  /// Text of the Android notification shown while places are found in the background.
  ///
  /// In en, this message translates to:
  /// **'Turn this off under Places from your location.'**
  String get reviewNoticeText;

  /// Settings section about syncing marks across devices.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get accountSection;

  /// Settings row that opens the sign-in for sync.
  ///
  /// In en, this message translates to:
  /// **'Sync across devices'**
  String get accountOpen;

  /// Explains the sync settings row.
  ///
  /// In en, this message translates to:
  /// **'Sign in to keep your places on all your devices.'**
  String get accountOpenHint;

  /// Title of the sign-in for sync screen.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get accountTitle;

  /// Shown when the build has no sync server.
  ///
  /// In en, this message translates to:
  /// **'Sync isn\'t set up in this version of Wherelog, so your places stay on this device.'**
  String get accountUnavailable;

  /// Explains signing in, above the form.
  ///
  /// In en, this message translates to:
  /// **'Sign in to keep your places on all your devices. Everything also works without an account.'**
  String get accountIntro;

  /// Email field label.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get accountEmail;

  /// Password field label.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get accountPassword;

  /// Below the password field.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get accountPasswordHint;

  /// Button that signs in.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get accountSignIn;

  /// Button that makes an account.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get accountSignUp;

  /// Button that emails a link to choose a new password.
  ///
  /// In en, this message translates to:
  /// **'Forgot password'**
  String get accountForgot;

  /// Who is signed in.
  ///
  /// In en, this message translates to:
  /// **'Signed in as {email}'**
  String accountSignedInAs(String email);

  /// Shown when the signed-in account has no email.
  ///
  /// In en, this message translates to:
  /// **'Signed in'**
  String get accountSignedInNoEmail;

  /// Explains sync when signed in.
  ///
  /// In en, this message translates to:
  /// **'Your places sync whenever they change.'**
  String get accountSyncing;

  /// Button that signs out.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get accountSignOut;

  /// Shown after making an account that needs a confirmed email.
  ///
  /// In en, this message translates to:
  /// **'Check {email} for a link to confirm your account, then sign in.'**
  String accountConfirmSent(String email);

  /// Shown after asking for a password reset.
  ///
  /// In en, this message translates to:
  /// **'If {email} has an account, a link to choose a new password is on its way.'**
  String accountResetSent(String email);

  /// Sign-in failure.
  ///
  /// In en, this message translates to:
  /// **'That email and password don\'t match an account.'**
  String get accountErrorCredentials;

  /// Sign-in failure.
  ///
  /// In en, this message translates to:
  /// **'Confirm your email first, using the link we sent.'**
  String get accountErrorNotConfirmed;

  /// Sign-up failure.
  ///
  /// In en, this message translates to:
  /// **'That email already has an account. Try signing in.'**
  String get accountErrorTaken;

  /// Sign-up failure.
  ///
  /// In en, this message translates to:
  /// **'Choose a longer password.'**
  String get accountErrorWeakPassword;

  /// Sign-in failure.
  ///
  /// In en, this message translates to:
  /// **'Too many tries. Wait a minute, then try again.'**
  String get accountErrorRateLimited;

  /// Sign-in failure.
  ///
  /// In en, this message translates to:
  /// **'The sync server can\'t be reached right now. Try again later.'**
  String get accountErrorUnavailable;

  /// Any other sign-in failure.
  ///
  /// In en, this message translates to:
  /// **'That didn\'t work. Try again.'**
  String get accountErrorFailed;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
