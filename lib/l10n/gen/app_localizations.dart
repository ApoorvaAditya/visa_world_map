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
  /// **'Visado'**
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

  /// Heading of the options for the colors on the map.
  ///
  /// In en, this message translates to:
  /// **'Map colors'**
  String get settingsColorsSection;

  /// Map color option: green, turquoise and blue, brighter is easier.
  ///
  /// In en, this message translates to:
  /// **'Green to blue'**
  String get settingsColorsGreenToBlue;

  /// Map color option, the default: green, yellow, orange and red, from easy to hard.
  ///
  /// In en, this message translates to:
  /// **'Green to red'**
  String get settingsColorsGreenToRed;

  /// Map color option that is easy to tell apart for color-blind people.
  ///
  /// In en, this message translates to:
  /// **'Color-blind friendly'**
  String get settingsColorsColorBlind;

  /// Explains the order of the color samples in settings.
  ///
  /// In en, this message translates to:
  /// **'From a visa you hold to closed borders, as on the globe and in the lists.'**
  String get settingsColorsHint;

  /// Heading of the language options.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguageSection;

  /// Language option that follows the OS.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get settingsLanguageSystem;

  /// Name of the setting for vibration when something is touched.
  ///
  /// In en, this message translates to:
  /// **'Haptics'**
  String get settingsHapticsSection;

  /// Vibration option, the default: the app never vibrates.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get settingsHapticsOff;

  /// Vibration option that follows the OS.
  ///
  /// In en, this message translates to:
  /// **'System Default'**
  String get settingsHapticsSystem;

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

  /// Name of a place without an ISO code.
  ///
  /// In en, this message translates to:
  /// **'Abkhazia'**
  String get placeAbkhazia;

  /// Name of a place without an ISO code.
  ///
  /// In en, this message translates to:
  /// **'Akrotiri and Dhekelia'**
  String get placeAkrotiriDhekelia;

  /// Name of a place without an ISO code.
  ///
  /// In en, this message translates to:
  /// **'Northern Cyprus'**
  String get placeNorthernCyprus;

  /// Name of a place without an ISO code.
  ///
  /// In en, this message translates to:
  /// **'Somaliland'**
  String get placeSomaliland;

  /// Name of a place without an ISO code.
  ///
  /// In en, this message translates to:
  /// **'South Ossetia'**
  String get placeSouthOssetia;

  /// Name of a place without an ISO code.
  ///
  /// In en, this message translates to:
  /// **'Transnistria'**
  String get placeTransnistria;

  /// A group of countries, used inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'Schengen area'**
  String get zoneSchengen;

  /// A group of countries, used inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'European Union'**
  String get zoneEu;

  /// A group of countries, used inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'Gulf states (GCC)'**
  String get zoneGcc;

  /// Screen reader label of the map.
  ///
  /// In en, this message translates to:
  /// **'World map. The list of countries says the same in words.'**
  String get mapSemanticLabel;

  /// Label of the button that enlarges the map.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get mapZoomIn;

  /// Label of the button that shrinks the map.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get mapZoomOut;

  /// Shown when the bundled data cannot be read.
  ///
  /// In en, this message translates to:
  /// **'The visa rules couldn\'t be read. Try again, or reinstall the app if it keeps happening.'**
  String get mapLoadError;

  /// Screen reader label of the handle that pulls the panel up and down.
  ///
  /// In en, this message translates to:
  /// **'Size of the panel'**
  String get sheetHandleLabel;

  /// Screen reader value of the panel's size: the smallest size.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get sheetPeek;

  /// Screen reader value of the panel's size: half the screen.
  ///
  /// In en, this message translates to:
  /// **'Half of the screen'**
  String get sheetHalf;

  /// Screen reader value of the panel's size: the whole screen.
  ///
  /// In en, this message translates to:
  /// **'Whole screen'**
  String get sheetFull;

  /// Section with the list of countries.
  ///
  /// In en, this message translates to:
  /// **'Countries'**
  String get tabCountries;

  /// Section with the passports, visas and permits of the user.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get tabDocuments;

  /// Section with future changes.
  ///
  /// In en, this message translates to:
  /// **'Timeline'**
  String get tabTimeline;

  /// Under the name of the timeline in the list of more sections: what it shows.
  ///
  /// In en, this message translates to:
  /// **'What has changed, and what will'**
  String get timelineSubtitle;

  /// Tab with a list of the sections that have no tab of their own: the timeline and the plan.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get tabMore;

  /// Button on the timeline and the plan that goes back to the list of the tab More.
  ///
  /// In en, this message translates to:
  /// **'Back to More'**
  String get backToMore;

  /// The most important number: places you can enter without going to an embassy first. For screen readers.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} places, {share}, are visa-free, on arrival or online'**
  String headlineReachable(int count, int total, double share);

  /// Like headlineReachable, while the filter is on: how many places it lets through. For screen readers.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} places, {share}, are in your filter'**
  String headlineFiltered(int count, int total, double share);

  /// A number on its own, such as how many places there are.
  ///
  /// In en, this message translates to:
  /// **'{value}'**
  String number(int value);

  /// Stands next to a large number, such as 154: how many places there are in all, and which share of them that number is. The next line is headlineReachableCaption.
  ///
  /// In en, this message translates to:
  /// **'of {total} places ({share})'**
  String headlineTotal(int total, double share);

  /// Below headlineTotal, next to the number of places you can enter in one of these ways.
  ///
  /// In en, this message translates to:
  /// **'visa-free, on arrival or online'**
  String get headlineReachableCaption;

  /// Below headlineTotal while the filter is on, next to the number of places it lets through.
  ///
  /// In en, this message translates to:
  /// **'in your filter'**
  String get headlineFilteredCaption;

  /// Headline before the user has added a passport.
  ///
  /// In en, this message translates to:
  /// **'See where your passport takes you'**
  String get headlineWelcome;

  /// Headline when no passport of the user has data.
  ///
  /// In en, this message translates to:
  /// **'No visa rules for your passport yet'**
  String get headlineNoRules;

  /// Button that opens the form for the first passport.
  ///
  /// In en, this message translates to:
  /// **'Add your passport'**
  String get addPassportButton;

  /// Status of the country of the passport.
  ///
  /// In en, this message translates to:
  /// **'Your country'**
  String get statusHome;

  /// Status and filter: no visa needed.
  ///
  /// In en, this message translates to:
  /// **'No visa'**
  String get statusNoVisa;

  /// Status: a visa or permit the user holds is for this country.
  ///
  /// In en, this message translates to:
  /// **'Covered'**
  String get statusCovered;

  /// Status and filter: visa issued at the border.
  ///
  /// In en, this message translates to:
  /// **'On arrival'**
  String get statusOnArrival;

  /// Status and filter: visa requested on the internet.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get statusOnline;

  /// Status and filter: visa from an embassy.
  ///
  /// In en, this message translates to:
  /// **'Embassy'**
  String get statusEmbassy;

  /// Status and filter: closed, or only with a special permit.
  ///
  /// In en, this message translates to:
  /// **'Restricted'**
  String get statusRestricted;

  /// Status: no rules are known.
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get statusNoData;

  /// Status before the user has added a passport.
  ///
  /// In en, this message translates to:
  /// **'Add a passport to see'**
  String get statusNotSet;

  /// Exact type of access.
  ///
  /// In en, this message translates to:
  /// **'No visa needed'**
  String get typeVisaFree;

  /// Exact type of access: living and working is allowed too.
  ///
  /// In en, this message translates to:
  /// **'Free movement'**
  String get typeFreeMovement;

  /// Exact type of access.
  ///
  /// In en, this message translates to:
  /// **'Visa on arrival'**
  String get typeVisaOnArrival;

  /// Exact type of access.
  ///
  /// In en, this message translates to:
  /// **'Permit on arrival'**
  String get typePermitOnArrival;

  /// Exact type of access.
  ///
  /// In en, this message translates to:
  /// **'eVisa'**
  String get typeEVisa;

  /// Exact type of access.
  ///
  /// In en, this message translates to:
  /// **'Electronic travel authorization'**
  String get typeEta;

  /// Exact type of access: requested online, collected at the border.
  ///
  /// In en, this message translates to:
  /// **'eVisa on arrival'**
  String get typeEVisaOnArrival;

  /// Exact type of access.
  ///
  /// In en, this message translates to:
  /// **'Visa with online application'**
  String get typeOnlineVisa;

  /// Exact type of access.
  ///
  /// In en, this message translates to:
  /// **'Online registration before travel'**
  String get typeElectronicBorderSystem;

  /// Exact type of access.
  ///
  /// In en, this message translates to:
  /// **'Visa from an embassy'**
  String get typeVisaRequired;

  /// Exact type of access.
  ///
  /// In en, this message translates to:
  /// **'Special permit'**
  String get typeSpecialPermit;

  /// Exact type of access.
  ///
  /// In en, this message translates to:
  /// **'Entry is refused in most cases'**
  String get typeAdmissionRestricted;

  /// Exact type of access.
  ///
  /// In en, this message translates to:
  /// **'No defined rules'**
  String get typeUndefined;

  /// A length of time.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String durationDays(int count);

  /// A length of time.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 week} other{{count} weeks}}'**
  String durationWeeks(int count);

  /// A length of time.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 month} other{{count} months}}'**
  String durationMonths(int count);

  /// A length of time.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 year} other{{count} years}}'**
  String durationYears(int count);

  /// Longest stay. The duration comes from the duration messages.
  ///
  /// In en, this message translates to:
  /// **'Up to {duration}'**
  String stayUpTo(String duration);

  /// The user may stay as long as they like.
  ///
  /// In en, this message translates to:
  /// **'No time limit'**
  String get stayUnlimited;

  /// Label of the search field.
  ///
  /// In en, this message translates to:
  /// **'Search countries'**
  String get searchPlaces;

  /// Label of the button that empties the search field.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get searchClear;

  /// Shown when search and filters leave nothing.
  ///
  /// In en, this message translates to:
  /// **'No country matches. Try another name.'**
  String get searchEmpty;

  /// A status and how many countries it has. Screen readers say it for a filter.
  ///
  /// In en, this message translates to:
  /// **'{status}, {count}'**
  String filterWithCount(String status, int count);

  /// Heading of a list of countries, and how many there are.
  ///
  /// In en, this message translates to:
  /// **'{title} ({count})'**
  String headingWithCount(String title, int count);

  /// Screen reader label of the row of filters that float above the drawer.
  ///
  /// In en, this message translates to:
  /// **'Filter by how you get in'**
  String get filterLabel;

  /// Button before the filters that turns them all off.
  ///
  /// In en, this message translates to:
  /// **'Show all places'**
  String get filterClear;

  /// Shown when the user turns reminders on but notifications are not allowed.
  ///
  /// In en, this message translates to:
  /// **'Visado may not send notifications. Allow them in the settings of your device.'**
  String get settingsErrorNoNotifications;

  /// Shown when turning reminders off failed.
  ///
  /// In en, this message translates to:
  /// **'Reminders could not be turned off. Try again.'**
  String get settingsErrorRemindersNotStopped;

  /// Name of the setting for reminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get settingsReminders;

  /// Explains the setting for reminders.
  ///
  /// In en, this message translates to:
  /// **'A notification before a document ends, and before countries get harder to enter.'**
  String get settingsRemindersHint;

  /// Title of a notification. The document is a phrase such as "India passport".
  ///
  /// In en, this message translates to:
  /// **'Your {document} ends soon'**
  String reminderEndsTitle(String document);

  /// Text of a notification about a passport.
  ///
  /// In en, this message translates to:
  /// **'It is valid until {date}, in six months. Many countries want that much left when you arrive.'**
  String reminderEndsSixMonths(String date);

  /// Text of a notification about a document.
  ///
  /// In en, this message translates to:
  /// **'It is valid until {date}, in one month. Renew it before you travel.'**
  String reminderEndsOneMonth(String date);

  /// Text of a notification about a document.
  ///
  /// In en, this message translates to:
  /// **'It is valid until {date}, in one week.'**
  String reminderEndsOneWeek(String date);

  /// Title of a notification.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 place gets harder to enter next week} other{{count} places get harder to enter next week}}'**
  String reminderHarderTitle(int count);

  /// Text of a notification. The reason is a whole sentence.
  ///
  /// In en, this message translates to:
  /// **'From {date}: {reason}'**
  String reminderHarderBody(String date, String reason);

  /// Screen reader label of the slider that picks the day the map shows.
  ///
  /// In en, this message translates to:
  /// **'Day on the map'**
  String get scrubberLabel;

  /// Accessibility label of the day over the timeline, which opens a date picker.
  ///
  /// In en, this message translates to:
  /// **'Choose a day'**
  String get scrubberPick;

  /// Icon button that moves the slider back to today.
  ///
  /// In en, this message translates to:
  /// **'Back to today'**
  String get scrubberToday;

  /// Below the date over the slider when it is today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get scrubberIsToday;

  /// How many places you can enter without an embassy visa on the day of the slider. Only a screen reader says it.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} places'**
  String scrubberPlaces(int count, int total);

  /// Joins the end of a list of alternatives. "first" may hold several, separated by commas.
  ///
  /// In en, this message translates to:
  /// **'{first} or {last}'**
  String listOr(String first, String last);

  /// Says which document gives access. The document comes from the document messages.
  ///
  /// In en, this message translates to:
  /// **'With your {document}'**
  String withDocument(String document);

  /// Says which two documents together give access.
  ///
  /// In en, this message translates to:
  /// **'With your {passport} and your {document}'**
  String withTwoDocuments(String passport, String document);

  /// Names a passport inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'{country} passport'**
  String documentPassport(String country);

  /// Names a visa inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'{country} visa'**
  String documentVisa(String country);

  /// A transit visa of a country, inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'{country} transit visa'**
  String documentTransitVisa(String country);

  /// Names a residence permit inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'{country} residence permit'**
  String documentPermit(String country);

  /// A kind of document.
  ///
  /// In en, this message translates to:
  /// **'Passport'**
  String get kindPassport;

  /// A kind of document.
  ///
  /// In en, this message translates to:
  /// **'Visa'**
  String get kindVisa;

  /// A kind of document: a visa that only lets you change planes or pass through.
  ///
  /// In en, this message translates to:
  /// **'Transit visa'**
  String get kindTransitVisa;

  /// A kind of document.
  ///
  /// In en, this message translates to:
  /// **'Residence permit'**
  String get kindPermit;

  /// A kind of document, where space is short.
  ///
  /// In en, this message translates to:
  /// **'Permit'**
  String get kindPermitShort;

  /// The visa is good for one entry.
  ///
  /// In en, this message translates to:
  /// **'Single entry'**
  String get entriesSingle;

  /// The visa is good for several entries.
  ///
  /// In en, this message translates to:
  /// **'Multiple entries'**
  String get entriesMultiple;

  /// Short choice in the visa form, under 'Entries': the visa lets you in once.
  ///
  /// In en, this message translates to:
  /// **'Single'**
  String get visaChoiceSingle;

  /// Short choice in the visa form, under 'Entries': the visa lets you in many times.
  ///
  /// In en, this message translates to:
  /// **'Multiple'**
  String get visaChoiceMultiple;

  /// Short choice in the visa form, under 'Entries': a transit visa.
  ///
  /// In en, this message translates to:
  /// **'Transit'**
  String get visaChoiceTransit;

  /// Explains a transit visa, in the form and on the page of one.
  ///
  /// In en, this message translates to:
  /// **'For changing planes or passing through. It opens no country on the map.'**
  String get transitVisaHint;

  /// The residence permit has to be renewed.
  ///
  /// In en, this message translates to:
  /// **'Temporary'**
  String get permitTemporary;

  /// Permanent residence.
  ///
  /// In en, this message translates to:
  /// **'Permanent'**
  String get permitPermanent;

  /// Document that a rule accepts, inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'a visa'**
  String get acceptedVisa;

  /// Document that a rule accepts, inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'a single-entry visa'**
  String get acceptedSingleVisa;

  /// Document that a rule accepts, inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'a multiple-entry visa'**
  String get acceptedMultipleVisa;

  /// Document that a rule accepts, inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'a residence permit'**
  String get acceptedPermit;

  /// Document that a rule accepts, inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'a temporary residence permit'**
  String get acceptedTemporaryPermit;

  /// Document that a rule accepts, inside a sentence.
  ///
  /// In en, this message translates to:
  /// **'permanent residence'**
  String get acceptedPermanentPermit;

  /// Above documents that would let you in more easily.
  ///
  /// In en, this message translates to:
  /// **'What would make it easier'**
  String get easierTitle;

  /// The documents are a phrase such as "a visa or a residence permit", the issuers a list of countries. What you get follows below.
  ///
  /// In en, this message translates to:
  /// **'If you have {documents} from: {issuers}'**
  String easierItem(String documents, String issuers);

  /// Condition on a visa or permit.
  ///
  /// In en, this message translates to:
  /// **'It must stay valid for {duration} after you arrive.'**
  String minValidity(String duration);

  /// Title of the page that checks documents for a trip, and of the rows on a country and in More that open it.
  ///
  /// In en, this message translates to:
  /// **'Check a trip'**
  String get tripTitle;

  /// Under the row that checks a trip, in the list of More.
  ///
  /// In en, this message translates to:
  /// **'Whether your documents are enough'**
  String get tripSubtitle;

  /// Name of the day you enter the country.
  ///
  /// In en, this message translates to:
  /// **'Arrive'**
  String get tripArrival;

  /// Name of the day you leave the country.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get tripDeparture;

  /// Stands where a day will be, while there is none.
  ///
  /// In en, this message translates to:
  /// **'Pick a day'**
  String get tripPickDate;

  /// How long a trip is, counting the first and the last day.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 day} other{{count} days}}'**
  String tripLength(int count);

  /// Answer for a trip: nothing else is needed.
  ///
  /// In en, this message translates to:
  /// **'Your documents are enough'**
  String get tripEnough;

  /// Answer for a trip.
  ///
  /// In en, this message translates to:
  /// **'You can go, with a visa on arrival'**
  String get tripEnoughOnArrival;

  /// Answer for a trip.
  ///
  /// In en, this message translates to:
  /// **'You can go, once you apply online'**
  String get tripEnoughOnline;

  /// Answer for a trip: they end or let you stay too short.
  ///
  /// In en, this message translates to:
  /// **'Your documents are not enough'**
  String get tripNotEnough;

  /// Answer for a trip: a visa from an embassy.
  ///
  /// In en, this message translates to:
  /// **'You need a visa first'**
  String get tripNeedsVisa;

  /// Answer for a trip: the place is closed.
  ///
  /// In en, this message translates to:
  /// **'You cannot enter as a visitor'**
  String get tripClosed;

  /// Answer for a trip.
  ///
  /// In en, this message translates to:
  /// **'No passport of yours is valid on {date}'**
  String tripNoPassport(String date);

  /// Answer for a trip: nothing is known.
  ///
  /// In en, this message translates to:
  /// **'There are no rules for your passport yet'**
  String get tripUnknown;

  /// What is wrong with a trip.
  ///
  /// In en, this message translates to:
  /// **'You may stay until {date}, which is before you leave'**
  String tripTooLong(String date);

  /// What is wrong with a trip.
  ///
  /// In en, this message translates to:
  /// **'Your {document} ends on {date}, before you leave'**
  String tripDocumentEnds(String document, String date);

  /// Warning about a trip.
  ///
  /// In en, this message translates to:
  /// **'Your {document} ends on {date}, less than six months after the trip. Many countries ask for six months, so check before you book.'**
  String tripEndsSoon(String document, String date);

  /// Below the answer for a trip.
  ///
  /// In en, this message translates to:
  /// **'Does not count days you have already spent there.'**
  String get tripFootnote;

  /// Heading above further options for a country.
  ///
  /// In en, this message translates to:
  /// **'Other ways in'**
  String get otherWaysTitle;

  /// Heading above remarks about a country.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notesTitle;

  /// Heading above remarks that are not translated, when the app is not in English.
  ///
  /// In en, this message translates to:
  /// **'Notes, in English'**
  String get notesTitleEnglish;

  /// Heading above future changes for one country.
  ///
  /// In en, this message translates to:
  /// **'What will change'**
  String get changesTitle;

  /// Heading above how you could enter one country before, with your documents of that time.
  ///
  /// In en, this message translates to:
  /// **'Past access'**
  String get pastTitle;

  /// The first and the last day of a time that is over.
  ///
  /// In en, this message translates to:
  /// **'{from} to {until}'**
  String pastPeriod(String from, String until);

  /// Tooltip and screen reader label of the cross that closes a page
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeButtonLabel;

  /// On the page about a country, below the reason: the last passport has expired.
  ///
  /// In en, this message translates to:
  /// **'From {date} you need a new passport'**
  String changeNoPassport(String date);

  /// Shown for a link to a country that does not exist.
  ///
  /// In en, this message translates to:
  /// **'This country is not on the map.'**
  String get unknownPlace;

  /// Shown when there are no documents.
  ///
  /// In en, this message translates to:
  /// **'Add your passports, visas and residence permits. They stay on this device.'**
  String get documentsEmpty;

  /// Above the stack of documents that count today or will count later.
  ///
  /// In en, this message translates to:
  /// **'Valid'**
  String get documentsValid;

  /// Above the stack of documents whose last day has passed.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get documentsExpired;

  /// Button and title of the form for a new document.
  ///
  /// In en, this message translates to:
  /// **'Add document'**
  String get addDocument;

  /// Title of the form for an existing document.
  ///
  /// In en, this message translates to:
  /// **'Edit document'**
  String get editDocument;

  /// How to enter a country, in a list, when it also asks for something the app cannot check, such as a hotel booking. Details are on the country's own page.
  ///
  /// In en, this message translates to:
  /// **'{status}, conditions apply'**
  String statusWithCondition(String status);

  /// Under a way into a country that depends on a visa or permit.
  ///
  /// In en, this message translates to:
  /// **'Your {document} is valid until {date}.'**
  String documentValidUntil(String document, String date);

  /// Under a way into a country that also accepts visas that have expired.
  ///
  /// In en, this message translates to:
  /// **'Your {document} expired on {date}, but still counts here.'**
  String documentExpiredOn(String document, String date);

  /// Under a way into a country: how long ago the visa may have expired.
  ///
  /// In en, this message translates to:
  /// **'It may have expired up to {duration} ago.'**
  String maxExpired(String duration);

  /// Under a suggestion for a visa that the user already has, but that is not valid for long enough.
  ///
  /// In en, this message translates to:
  /// **'Your {document} ends too soon, on {date}.'**
  String easierTooShort(String document, String date);

  /// Reason for a change on the timeline.
  ///
  /// In en, this message translates to:
  /// **'Your {document} expired too long ago to count anywhere'**
  String causeTooOld(String document);

  /// Expiry date of a document.
  ///
  /// In en, this message translates to:
  /// **'Valid until {date}'**
  String validUntil(String date);

  /// The document has no expiry date.
  ///
  /// In en, this message translates to:
  /// **'No expiry date'**
  String get noExpiry;

  /// On a document whose expiry date the user has not entered.
  ///
  /// In en, this message translates to:
  /// **'Add expiry date'**
  String get addExpiry;

  /// The same as expiredOn on a card in the stack, with the day on a line of its own.
  ///
  /// In en, this message translates to:
  /// **'Expired\n{date}'**
  String expiredOnCard(String date);

  /// The document no longer counts.
  ///
  /// In en, this message translates to:
  /// **'Expired on {date}'**
  String expiredOn(String date);

  /// Time left on a document.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Last day} =1{1 day left} other{{count} days left}}'**
  String daysLeft(int count);

  /// Time left on a document, when that is between 60 days and two years.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 month left} other{{count} months left}}'**
  String monthsLeft(int count);

  /// Time left on a document, when that is a whole number of years.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 year left} other{{count} years left}}'**
  String yearsLeft(int count);

  /// Time left on a document, when that is two years or more. Short: it stands on one line with the expiry date.
  ///
  /// In en, this message translates to:
  /// **'{years} yr {months} mo left'**
  String yearsMonthsLeft(int years, int months);

  /// What screen readers say for yearsMonthsLeft, in full words.
  ///
  /// In en, this message translates to:
  /// **'{years, plural, =1{1 year} other{{years} years}} and {months, plural, =1{1 month} other{{months} months}} left'**
  String yearsMonthsLeftLabel(int years, int months);

  /// Mark on a passport whose rules the app does not have.
  ///
  /// In en, this message translates to:
  /// **'No visa rules yet'**
  String get passportNoData;

  /// Label of a form field.
  ///
  /// In en, this message translates to:
  /// **'Kind of document'**
  String get fieldKind;

  /// Label of a form field.
  ///
  /// In en, this message translates to:
  /// **'Issued by'**
  String get fieldIssuer;

  /// Shown in the empty country field of a document or a trip.
  ///
  /// In en, this message translates to:
  /// **'Choose a country'**
  String get fieldIssuerHint;

  /// Heading of the date in the form for a document, and title of its calendar.
  ///
  /// In en, this message translates to:
  /// **'Expiry date'**
  String get fieldExpiry;

  /// Label of a form field.
  ///
  /// In en, this message translates to:
  /// **'Entries'**
  String get fieldEntries;

  /// Label of a form field.
  ///
  /// In en, this message translates to:
  /// **'Residence'**
  String get fieldPermit;

  /// Button that takes over the day chosen in a calendar.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get doneButton;

  /// Button that saves a form.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveButton;

  /// Button that deletes a document.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteButton;

  /// Title of the question before deleting.
  ///
  /// In en, this message translates to:
  /// **'Delete this document?'**
  String get deleteTitle;

  /// Explains what deleting does.
  ///
  /// In en, this message translates to:
  /// **'The map will no longer count it.'**
  String get deleteMessage;

  /// Button that closes a question without doing anything.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelButton;

  /// Shown when documents cannot be read or written.
  ///
  /// In en, this message translates to:
  /// **'Your documents couldn\'t be saved. Please try again.'**
  String get documentsErrorStorage;

  /// Shown above the lists when the device did not give access to the stored documents. A button to try again follows.
  ///
  /// In en, this message translates to:
  /// **'Your saved documents couldn\'t be read. Please try again.'**
  String get documentsErrorRead;

  /// Shown instead of the form when an address points to a document that does not exist, for example because it was deleted.
  ///
  /// In en, this message translates to:
  /// **'This document isn\'t on this device.'**
  String get unknownDocument;

  /// Shown when stored documents are invalid.
  ///
  /// In en, this message translates to:
  /// **'Your saved documents couldn\'t be read. Please add them again.'**
  String get documentsErrorCorrupted;

  /// Shown when there are no future changes, which means that there is no valid passport.
  ///
  /// In en, this message translates to:
  /// **'Nothing changes from here. Add a valid passport to see what you will gain or lose, and when.'**
  String get timelineEmpty;

  /// How far away a change is.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Tomorrow} other{In {count} days}}'**
  String timelineIn(int count);

  /// How far away a change is, when that is between 60 days and two years.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{In 1 month} other{In {count} months}}'**
  String timelineInMonths(int count);

  /// How far away a change is, when that is a whole number of years.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{In 1 year} other{In {count} years}}'**
  String timelineInYears(int count);

  /// How far away a change is, when that is two years or more.
  ///
  /// In en, this message translates to:
  /// **'In {years, plural, =1{1 year} other{{years} years}} and {months, plural, =1{1 month} other{{months} months}}'**
  String timelineInYearsMonths(int years, int months);

  /// Why access changes on a day. The document comes from the document messages.
  ///
  /// In en, this message translates to:
  /// **'Your {document} is no longer valid'**
  String causeExpired(String document);

  /// Why access to one country changes on a day. Shown below that country.
  ///
  /// In en, this message translates to:
  /// **'Your {document} has too little time left'**
  String causeTooShortForPlace(String document);

  /// Why access changes on a day.
  ///
  /// In en, this message translates to:
  /// **'Your {document} has too little time left for some countries'**
  String causeTooShort(String document);

  /// Why access changes on a day.
  ///
  /// In en, this message translates to:
  /// **'New rules for your {document}'**
  String causeRules(String document);

  /// How many countries become harder to enter.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 country gets harder} other{{count} countries get harder}}'**
  String timelineHarder(int count);

  /// How many countries become easier to enter.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 country gets easier} other{{count} countries get easier}}'**
  String timelineEasier(int count);

  /// Countries you can enter as before, but for a shorter time.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 country lets you stay less long} other{{count} countries let you stay less long}}'**
  String timelineShorter(int count);

  /// How many countries keep their status but change the length of stay.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 country allows a different stay} other{{count} countries allow a different stay}}'**
  String timelineSameStatus(int count);

  /// On a day that only a transit visa begins or ends on, so no place changes.
  ///
  /// In en, this message translates to:
  /// **'Nothing changes: a transit visa opens no country.'**
  String get timelineNoChangeTransit;

  /// Shown for an expiry that has no effect.
  ///
  /// In en, this message translates to:
  /// **'Nothing changes: your other documents make up for it.'**
  String get timelineNoChange;

  /// Shown for the day on which the last passport is no longer valid.
  ///
  /// In en, this message translates to:
  /// **'You need a valid passport from this day. Renew it before you travel.'**
  String get timelineNoPassport;

  /// What a country goes from and to. Both are statuses or lengths of stay.
  ///
  /// In en, this message translates to:
  /// **'{before}, then {after}'**
  String timelineChange(String before, String after);

  /// On the page of one day, when the user's documents do not change anything on it.
  ///
  /// In en, this message translates to:
  /// **'Nothing changes on this day.'**
  String get dayWithoutChanges;

  /// On the page of one visa, when it makes no place easier to enter.
  ///
  /// In en, this message translates to:
  /// **'This visa opens nothing new for you.'**
  String get visaWithoutChanges;

  /// On the page of a residence permit that would not change anything.
  ///
  /// In en, this message translates to:
  /// **'This residence permit opens nothing new for you.'**
  String get permitWithoutChanges;

  /// Over the globe, which shows how all countries would look with a residence permit the user does not have.
  ///
  /// In en, this message translates to:
  /// **'With {country} permit'**
  String mapWithPermitCountry(String country);

  /// Over the globe, which shows how all countries would look with a residence permit from a group of countries.
  ///
  /// In en, this message translates to:
  /// **'With {zone} permit'**
  String mapWithPermitZone(String zone);

  /// Over the globe, which shows how all countries would look with a visa the user does not have.
  ///
  /// In en, this message translates to:
  /// **'With {country} visa'**
  String mapWithVisaCountry(String country);

  /// Over the globe, which shows how all countries would look with the visa of a group of countries.
  ///
  /// In en, this message translates to:
  /// **'With {zone} visa'**
  String mapWithVisaZone(String zone);

  /// Banner while the map shows a future day.
  ///
  /// In en, this message translates to:
  /// **'Map as of {date}'**
  String previewBanner(String date);

  /// Title of the page that says where the data comes from, and of the row in settings that opens it.
  ///
  /// In en, this message translates to:
  /// **'About the Data'**
  String get aboutSection;

  /// Warning on the page about the data and under each country.
  ///
  /// In en, this message translates to:
  /// **'For information only. Rules change, so check with the embassy before you travel.'**
  String get aboutDisclaimer;

  /// Heading of the sources of the visa rules, one per passport.
  ///
  /// In en, this message translates to:
  /// **'Visa rules'**
  String get aboutRulesSection;

  /// Below the sources of the visa rules. Keep the address as it is.
  ///
  /// In en, this message translates to:
  /// **'Anyone may share and adapt the rules under the same license: creativecommons.org/licenses/by-sa/4.0'**
  String get aboutRulesLicense;

  /// Names the passport whose visa rules come from the source below it.
  ///
  /// In en, this message translates to:
  /// **'Passport from {country}'**
  String aboutRules(String country);

  /// Source and licence of the rules.
  ///
  /// In en, this message translates to:
  /// **'Wikipedia, {date}. License: CC BY-SA 4.0. Shortened and converted for this app.'**
  String aboutRulesSource(String date);

  /// Heading of the sources of the map.
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get aboutMap;

  /// Names a part of the map; its source is below.
  ///
  /// In en, this message translates to:
  /// **'Shapes of countries'**
  String get aboutShapes;

  /// Source and licence of the shapes of countries.
  ///
  /// In en, this message translates to:
  /// **'Natural Earth, public domain.'**
  String get aboutShapesSource;

  /// Names a part of the map; its source is below.
  ///
  /// In en, this message translates to:
  /// **'Globe'**
  String get aboutGlobe;

  /// Source of the globe.
  ///
  /// In en, this message translates to:
  /// **'Apple Maps on Apple devices, MapLibre with NASA\'s night pictures elsewhere.'**
  String get aboutGlobeSource;

  /// Below the sources of the map.
  ///
  /// In en, this message translates to:
  /// **'Borders are simplified and take no position on disputes.'**
  String get aboutBorders;

  /// Header above links that explain more about travel documents.
  ///
  /// In en, this message translates to:
  /// **'Further reading'**
  String get aboutReadingSection;

  /// A link to the Wikipedia article on holding more than one citizenship.
  ///
  /// In en, this message translates to:
  /// **'Multiple citizenship'**
  String get aboutCitizenship;

  /// Under the link to the article on multiple citizenship.
  ///
  /// In en, this message translates to:
  /// **'Wikipedia: which countries let you hold more than one citizenship.'**
  String get aboutCitizenshipSource;

  /// Shown when a web page cannot be opened.
  ///
  /// In en, this message translates to:
  /// **'The link couldn\'t be opened.'**
  String get linkError;

  /// Shown in place of the globe when the browser or device cannot draw it
  ///
  /// In en, this message translates to:
  /// **'The globe can\'t be shown on this device. The list says the same in words.'**
  String get globeUnavailable;

  /// Title of the section that recommends which visa or residence permit to get next, and later passports.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get planTitle;

  /// Under the plan in the list of More: what it suggests.
  ///
  /// In en, this message translates to:
  /// **'Your next passport, visa or permit'**
  String get planSubtitle;

  /// Stands in for recommendations before there is a passport.
  ///
  /// In en, this message translates to:
  /// **'Add your passport to see which visa or residence permit would open the most places.'**
  String get planNoPassport;

  /// Stands in for recommendations when there are none.
  ///
  /// In en, this message translates to:
  /// **'No other visa or residence permit opens more than the country it is for.'**
  String get planEmpty;

  /// Small print below the recommendations.
  ///
  /// In en, this message translates to:
  /// **'This counts multiple-entry visas and temporary residence permits that are valid for long enough. It doesn\'t know what they cost, or whether you would get them.'**
  String get planAssumption;

  /// A residence permit that you could get, as a title.
  ///
  /// In en, this message translates to:
  /// **'{country} permit'**
  String planPermitCountry(String country);

  /// A residence permit that you could get, as a title. The zone is a group of countries, such as the Schengen area.
  ///
  /// In en, this message translates to:
  /// **'{zone} permit'**
  String planPermitZone(String zone);

  /// On the page of a residence permit: how many places would be new if it were permanent, which is more than with one that has to be renewed.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 new place with permanent residence} other{{count} new places with permanent residence}}'**
  String planPermanent(int count);

  /// A visa that you could get, as a title.
  ///
  /// In en, this message translates to:
  /// **'{country} visa'**
  String planVisaCountry(String country);

  /// A visa that you could get, as a title. The zone is a group of countries with one visa, such as the Schengen area.
  ///
  /// In en, this message translates to:
  /// **'{zone} visa'**
  String planVisaZone(String zone);

  /// Screen reader text: how many places you could enter without an embassy visit thanks to a visa.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 new place} other{{count} new places}}'**
  String planNew(int count);

  /// Stands below the number of new places, which is shown large. Has to be short.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{new} other{new}}'**
  String planNewCaption(int count);

  /// Places you can already enter, but not as easily.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more place gets easier} other{{count} more places get easier}}'**
  String planEasier(int count);

  /// How many of the new places ask for something the app cannot check.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 of the new places has conditions} other{{count} of the new places have conditions}}'**
  String planConditions(int count);

  /// What is left of the number when the visa is for one entry.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing new with a single-entry visa} =1{Only 1 new place with a single-entry visa} other{Only {count} new places with a single-entry visa}}'**
  String planSingleEntry(int count);

  /// Members of a zone whose visas open fewer places. The countries are a list from another message.
  ///
  /// In en, this message translates to:
  /// **'Fewer if it comes from {countries}'**
  String planLessFrom(String countries);

  /// How to apply for a visa.
  ///
  /// In en, this message translates to:
  /// **'You apply online'**
  String get applyOnline;

  /// How to apply for a visa.
  ///
  /// In en, this message translates to:
  /// **'You apply at an embassy or consulate'**
  String get applyEmbassy;

  /// Heading above visas that would let you into a country.
  ///
  /// In en, this message translates to:
  /// **'Which visa to get'**
  String get compareTitle;

  /// The only visa that helps is the one of the country on the page.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{The {country} visa also opens 1 other place} other{The {country} visa also opens {count} other places}}'**
  String compareOwnOnly(String country, int count);

  /// Small mark next to the visa that is the least trouble to apply for, in a list of several.
  ///
  /// In en, this message translates to:
  /// **'Easiest'**
  String get compareEasiest;

  /// Small mark next to the visa that opens the most other places, in a list of several.
  ///
  /// In en, this message translates to:
  /// **'Opens the most'**
  String get compareOpensMost;

  /// How a visa that you could get lets you into the country on the page, such as "No visa needed, Up to 90 days".
  ///
  /// In en, this message translates to:
  /// **'With it: {entry}'**
  String compareEntry(String entry);

  /// What else a visa is good for, apart from the country on the page.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Also opens 1 other place} other{Also opens {count} other places}}'**
  String compareBesides(int count);

  /// The day a document was issued.
  ///
  /// In en, this message translates to:
  /// **'Issued on {date}'**
  String issuedOn(String date);

  /// Heading of the date in the form for a document, and title of its calendar.
  ///
  /// In en, this message translates to:
  /// **'Issue date'**
  String get fieldIssued;

  /// Button for the day a document was issued, while there is none.
  ///
  /// In en, this message translates to:
  /// **'Add issue date'**
  String get addIssued;

  /// On the page about a passport: what it does.
  ///
  /// In en, this message translates to:
  /// **'This is your only valid passport, so everything depends on it. No visa or permit counts without it.'**
  String get impactEverything;

  /// On the page about a document that opens nothing, because it has expired or because others do the same.
  ///
  /// In en, this message translates to:
  /// **'It makes no difference to where you can go right now.'**
  String get impactNone;

  /// Above the places you could not enter without an embassy visa if you did not have this document.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Opens 1 place} other{Opens {count} places}}'**
  String impactOpens(int count);

  /// Above the places that you could enter without this document too, but not as easily.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Makes 1 place easier} other{Makes {count} places easier}}'**
  String impactEases(int count);

  /// Above the places where this document only changes the length of the stay.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Changes how long you may stay in 1 place} other{Changes how long you may stay in {count} places}}'**
  String impactStay(int count);

  /// Over the globe, which shows only the places where one document makes a difference. The document is a phrase such as "United States visa".
  ///
  /// In en, this message translates to:
  /// **'Where your {document} helps'**
  String impactBanner(String document);

  /// On the page about a document that has expired: the places below are what it changed on its last day.
  ///
  /// In en, this message translates to:
  /// **'On {date}, its last day, this is what it did for you.'**
  String impactPast(String date);

  /// On the page about a document that has expired and never opened anything that your other documents did not.
  ///
  /// In en, this message translates to:
  /// **'Even on its last day, it made no difference to where you could go.'**
  String get impactPastNone;

  /// Above the places that an expired document let you enter without an embassy visa.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Opened 1 place} other{Opened {count} places}}'**
  String impactOpened(int count);

  /// Above the places that an expired document made easier to enter.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Made 1 place easier} other{Made {count} places easier}}'**
  String impactEased(int count);

  /// Above the places where an expired document only changed the length of the stay.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Changed how long you could stay in 1 place} other{Changed how long you could stay in {count} places}}'**
  String impactStayed(int count);

  /// Over the globe, which shows only the places where one expired document made a difference on its last day. The document is a phrase such as "United States visa".
  ///
  /// In en, this message translates to:
  /// **'Where your {document} helped'**
  String impactBannerPast(String document);

  /// Why access changed: the first day of a document.
  ///
  /// In en, this message translates to:
  /// **'Your {document} was issued'**
  String causeIssued(String document);

  /// causeExpired, about the past.
  ///
  /// In en, this message translates to:
  /// **'Your {document} was no longer valid'**
  String causeExpiredPast(String document);

  /// causeTooShort, about the past.
  ///
  /// In en, this message translates to:
  /// **'Your {document} had too little time left for some countries'**
  String causeTooShortPast(String document);

  /// causeTooShortForPlace, about the past.
  ///
  /// In en, this message translates to:
  /// **'Your {document} had too little time left'**
  String causeTooShortForPlacePast(String document);

  /// causeTooOld, about the past.
  ///
  /// In en, this message translates to:
  /// **'Your {document} had expired too long ago to count anywhere'**
  String causeTooOldPast(String document);

  /// timelineHarder, about the past.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 country got harder} other{{count} countries got harder}}'**
  String timelineHarderPast(int count);

  /// timelineEasier, about the past.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 country got easier} other{{count} countries got easier}}'**
  String timelineEasierPast(int count);

  /// timelineShorter, about the past.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 country shortened your stay} other{{count} countries shortened your stay}}'**
  String timelineShorterPast(int count);

  /// timelineSameStatus, about the past.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 country changed how long you may stay} other{{count} countries changed how long you may stay}}'**
  String timelineSameStatusPast(int count);

  /// A document began or ended in the past, and no country changed because of it.
  ///
  /// In en, this message translates to:
  /// **'It changed nothing about where you could go.'**
  String get timelineNoChangePast;

  /// timelineNoPassport, about the past.
  ///
  /// In en, this message translates to:
  /// **'From this day you had no valid passport.'**
  String get timelineNoPassportPast;

  /// How long ago something happened.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Today} =1{Yesterday} other{{count} days ago}}'**
  String timelineAgo(int count);

  /// How long ago something happened.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 month ago} other{{count} months ago}}'**
  String timelineAgoMonths(int count);

  /// How long ago something happened.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 year ago} other{{count} years ago}}'**
  String timelineAgoYears(int count);

  /// How long ago something happened.
  ///
  /// In en, this message translates to:
  /// **'{years, plural, =1{1 year} other{{years} years}} and {months, plural, =1{1 month} other{{months} months}} ago'**
  String timelineAgoYearsMonths(int years, int months);

  /// The line in the timeline between what has happened and what will.
  ///
  /// In en, this message translates to:
  /// **'Today, {date}'**
  String timelineToday(String date);

  /// Button at the line for today: scrolls up to what has happened before.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 earlier event} other{{count} earlier events}}'**
  String timelineEarlier(int count);

  /// On a visa the user does not have: other countries they could then enter. A list of names.
  ///
  /// In en, this message translates to:
  /// **'Also gets you into: {places}'**
  String planAlsoOpens(String places);

  /// On the page of the user's own country: how they get in.
  ///
  /// In en, this message translates to:
  /// **'Passport holder'**
  String get wayHome;

  /// What a first passport brings, on a day to come.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You can go to 1 place without an embassy visit} other{You can go to {count} places without an embassy visit}}'**
  String timelineOpened(int count);

  /// What a first passport brought, on a day in the past.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You could go to 1 place without an embassy visit} other{You could go to {count} places without an embassy visit}}'**
  String timelineOpenedPast(int count);

  /// Badge on the day of the timeline from which the user can go to more places than on any other day.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Most access: 1 place} other{Most access: {count} places}}'**
  String timelinePeak(int count);

  /// On the page about a country: why something will change. {document} is such as "Canada visa".
  ///
  /// In en, this message translates to:
  /// **'Your {document} expires'**
  String causeExpires(String document);

  /// On the page about a country, below the reason: how you get in from a day on. {status} is the name of an AccessStatus.
  ///
  /// In en, this message translates to:
  /// **'From {date} {status, select, home{you are a passport holder} noVisa{you need no visa} covered{your visa or permit gets you in} onArrival{you get a visa on arrival} online{you have to apply online} embassy{you need a visa from an embassy} restricted{entry is restricted} other{nothing is known}}'**
  String changeEffect(String date, String status);

  /// On the page about a country, below the reason: how long you may stay from a day on.
  ///
  /// In en, this message translates to:
  /// **'From {date}: {stay}'**
  String changeStay(String date, String stay);

  /// When the rules no longer say how long you may stay.
  ///
  /// In en, this message translates to:
  /// **'Length of stay not known'**
  String get stayUnknown;

  /// Below a field of a form that was left empty when saving.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get fieldRequired;

  /// Star button on the page of a country that is not a favorite.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get addFavorite;

  /// Star button on the page of a favorite country.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get removeFavorite;

  /// Above the favorite countries at the top of the list of countries.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favoritesTitle;

  /// Above the other countries, below the favorite ones.
  ///
  /// In en, this message translates to:
  /// **'All countries'**
  String get allCountriesTitle;

  /// Shown when favorites cannot be read or written.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save your favorites. Please try again.'**
  String get favoritesErrorStorage;

  /// Shown when stored favorites are invalid.
  ///
  /// In en, this message translates to:
  /// **'Your saved favorites couldn\'t be read.'**
  String get favoritesErrorCorruptedData;

  /// Row in More that switches the demo mode on and off.
  ///
  /// In en, this message translates to:
  /// **'Demo mode'**
  String get demoMode;

  /// Under the demo mode row: what the mode is for.
  ///
  /// In en, this message translates to:
  /// **'Try other documents. Yours stay as they are.'**
  String get demoModeSubtitle;

  /// Row in More, while the demo is on, that adds the user's own documents to it.
  ///
  /// In en, this message translates to:
  /// **'Copy my documents'**
  String get demoCopyDocuments;

  /// On the map while the demo mode is on.
  ///
  /// In en, this message translates to:
  /// **'Demo'**
  String get demoLabel;

  /// Tooltip and screen reader label of the pill on the map that ends the demo.
  ///
  /// In en, this message translates to:
  /// **'End demo'**
  String get demoEnd;

  /// Row in More and title of the page where you compare your documents with those of friends.
  ///
  /// In en, this message translates to:
  /// **'Compare with friends'**
  String get friendsTitle;

  /// Under the row that compares with friends, in the list of More.
  ///
  /// In en, this message translates to:
  /// **'Where you can all go'**
  String get friendsSubtitle;

  /// Shown while no friend has been added.
  ///
  /// In en, this message translates to:
  /// **'No friends to compare with yet.'**
  String get friendsEmpty;

  /// Row and title of the form that adds a friend from their code.
  ///
  /// In en, this message translates to:
  /// **'Add a friend'**
  String get friendsAdd;

  /// Row that shares a code of your documents.
  ///
  /// In en, this message translates to:
  /// **'Share my documents'**
  String get friendsShare;

  /// Under the sharing row: what a code says.
  ///
  /// In en, this message translates to:
  /// **'The code holds countries, kinds and dates. No numbers and no name.'**
  String get friendsShareNote;

  /// Sentence sent along with the code; the code is on the next line.
  ///
  /// In en, this message translates to:
  /// **'Compare travel documents with me in Visado: copy this message and paste it under Compare with friends.'**
  String get friendsShareMessage;

  /// Field for the name of a friend.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get friendsName;

  /// Under the name field when the name is too long.
  ///
  /// In en, this message translates to:
  /// **'Use at most {max} characters.'**
  String friendsNameTooLong(int max);

  /// Field for the code a friend sent.
  ///
  /// In en, this message translates to:
  /// **'Their code'**
  String get friendsCode;

  /// Button that puts the copied text into the code field.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get friendsPaste;

  /// Under the code field.
  ///
  /// In en, this message translates to:
  /// **'There is no code in this text.'**
  String get friendsCodeMissing;

  /// Under the code field.
  ///
  /// In en, this message translates to:
  /// **'The code is incomplete or damaged. Ask for it again.'**
  String get friendsCodeDamaged;

  /// Under the code field.
  ///
  /// In en, this message translates to:
  /// **'This code is from a newer version. Update the app to read it.'**
  String get friendsCodeNewer;

  /// Under the code field.
  ///
  /// In en, this message translates to:
  /// **'This code has no documents in it.'**
  String get friendsCodeEmpty;

  /// Under the code field after Paste with nothing copied.
  ///
  /// In en, this message translates to:
  /// **'There is nothing to paste.'**
  String get friendsClipboardEmpty;

  /// Error when friends cannot be read or written.
  ///
  /// In en, this message translates to:
  /// **'Your friends couldn\'t be read or saved. Please try again.'**
  String get friendsErrorStorage;

  /// Error when the stored friends are invalid.
  ///
  /// In en, this message translates to:
  /// **'Your saved friends couldn\'t be read. Adding one replaces them.'**
  String get friendsErrorCorruptedData;

  /// Message after the share sheet failed.
  ///
  /// In en, this message translates to:
  /// **'Your documents couldn\'t be shared.'**
  String get friendsErrorSharing;

  /// Under the code field after Paste failed.
  ///
  /// In en, this message translates to:
  /// **'The clipboard couldn\'t be read.'**
  String get friendsErrorClipboard;

  /// Shown when an address names a friend who is not there.
  ///
  /// In en, this message translates to:
  /// **'This friend is no longer saved.'**
  String get friendsUnknown;

  /// Button that removes a friend.
  ///
  /// In en, this message translates to:
  /// **'Remove friend'**
  String get friendsDelete;

  /// Question before removing a friend.
  ///
  /// In en, this message translates to:
  /// **'Remove {name}?'**
  String friendsDeleteTitle(String name);

  /// Below the question before removing a friend.
  ///
  /// In en, this message translates to:
  /// **'Their documents are removed from this device.'**
  String get friendsDeleteMessage;

  /// On the comparison while you have no passport.
  ///
  /// In en, this message translates to:
  /// **'Add your passport to compare.'**
  String get friendsYouNoPassport;

  /// On the comparison when none of your passports counts.
  ///
  /// In en, this message translates to:
  /// **'You have no passport that is valid today.'**
  String get friendsYouPassportNotValid;

  /// On the comparison when your passport has no rules.
  ///
  /// In en, this message translates to:
  /// **'The app has no rules for your passport yet, so it can\'t compare.'**
  String get friendsYouNoRules;

  /// On the comparison when the friend has no passport.
  ///
  /// In en, this message translates to:
  /// **'{name} shared no passport.'**
  String friendsTheyNoPassport(String name);

  /// On the comparison when none of the friend's passports counts.
  ///
  /// In en, this message translates to:
  /// **'{name} has no passport that is valid today.'**
  String friendsTheyPassportNotValid(String name);

  /// On the comparison when the friend's passport has no rules.
  ///
  /// In en, this message translates to:
  /// **'The app has no rules for {name}\'s passport yet, so it can\'t compare.'**
  String friendsTheyNoRules(String name);

  /// Joins the end of a list. "first" may hold several, separated by commas.
  ///
  /// In en, this message translates to:
  /// **'{first} and {last}'**
  String listAnd(String first, String last);

  /// Joins the end of a list of three or more. "first" holds all but the last, separated by commas.
  ///
  /// In en, this message translates to:
  /// **'{first}, and {last}'**
  String listAndMany(String first, String last);

  /// Under the list of friends, each with a tick.
  ///
  /// In en, this message translates to:
  /// **'Tap a friend to leave them out or put them back.'**
  String get friendsChoose;

  /// Button next to a friend that opens the comparison with just that one.
  ///
  /// In en, this message translates to:
  /// **'See {name} alone'**
  String friendsAbout(String name);

  /// Button that compares you with the ticked friends.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Compare} =1{Compare with 1 friend} other{Compare with {count} friends}}'**
  String friendsCompare(int count);

  /// Title of the comparison with several friends.
  ///
  /// In en, this message translates to:
  /// **'Where we can all go'**
  String get friendsGroupTitle;

  /// You, first in a list of names.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get friendsYouName;

  /// You, in the middle or at the start of who has it harder.
  ///
  /// In en, this message translates to:
  /// **'you'**
  String get friendsYouInList;

  /// Who has it harder, when more than two.
  ///
  /// In en, this message translates to:
  /// **'{name} and {count} others'**
  String friendsOthers(String name, int count);

  /// Who is compared, when there are many. "names" holds two or more, separated by commas.
  ///
  /// In en, this message translates to:
  /// **'{names}, and {count} others'**
  String friendsNamesAndOthers(String names, int count);

  /// In place of names in friendsHarderFor, when you and every friend need the same, such as a visa from an embassy.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =2{both} other{all}}'**
  String friendsSameForAll(int count);

  /// In a row of a country: how the group gets in, and who has it that hard.
  ///
  /// In en, this message translates to:
  /// **'{way}: {who}'**
  String friendsHarderFor(String way, String who);

  /// Heading of places everyone can enter without getting a visa.
  ///
  /// In en, this message translates to:
  /// **'Nobody needs to get a visa'**
  String get friendsNoVisaForAnyone;

  /// Heading of places where someone gets a visa on arrival.
  ///
  /// In en, this message translates to:
  /// **'A visa on arrival at most'**
  String get friendsOnArrivalAtMost;

  /// Heading of places where someone applies online.
  ///
  /// In en, this message translates to:
  /// **'An application online at most'**
  String get friendsOnlineAtMost;

  /// Heading of places where at least one needs a visa from an embassy.
  ///
  /// In en, this message translates to:
  /// **'Someone needs an embassy visit'**
  String get friendsEmbassyForSomeone;

  /// Heading of places that are closed or need a special permit for at least one.
  ///
  /// In en, this message translates to:
  /// **'Restricted for someone'**
  String get friendsClosedForSomeone;

  /// Heading of places the app knows nothing about for at least one.
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get friendsNoDataFor;

  /// Button that leaves a friend out, when their documents cannot be compared.
  ///
  /// In en, this message translates to:
  /// **'Compare without {name}'**
  String friendsLeaveOut(String name);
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
