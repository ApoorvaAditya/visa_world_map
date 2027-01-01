// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Visado';

  @override
  String get loadingSemanticLabel => 'Loading';

  @override
  String get retryButtonLabel => 'Try again';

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
  String get settingsColorsSection => 'Map colors';

  @override
  String get settingsColorsGreenToBlue => 'Green to blue';

  @override
  String get settingsColorsGreenToRed => 'Green to red';

  @override
  String get settingsColorsColorBlind => 'Color-blind friendly';

  @override
  String get settingsColorsHint =>
      'From a visa you hold to closed borders, as on the globe and in the lists.';

  @override
  String get settingsLanguageSection => 'Language';

  @override
  String get settingsLanguageSystem => 'System Default';

  @override
  String get settingsHapticsSection => 'Haptics';

  @override
  String get settingsHapticsOff => 'Off';

  @override
  String get settingsHapticsSystem => 'System Default';

  @override
  String get settingsErrorStorage =>
      'Couldn\'t save your settings. Please try again.';

  @override
  String get settingsErrorCorruptedData =>
      'Your saved settings couldn\'t be read, so defaults are in use.';

  @override
  String get placeAbkhazia => 'Abkhazia';

  @override
  String get placeAkrotiriDhekelia => 'Akrotiri and Dhekelia';

  @override
  String get placeNorthernCyprus => 'Northern Cyprus';

  @override
  String get placeSomaliland => 'Somaliland';

  @override
  String get placeSouthOssetia => 'South Ossetia';

  @override
  String get placeTransnistria => 'Transnistria';

  @override
  String get zoneSchengen => 'Schengen area';

  @override
  String get zoneEu => 'European Union';

  @override
  String get zoneGcc => 'Gulf states (GCC)';

  @override
  String get mapSemanticLabel =>
      'World map. The list of countries says the same in words.';

  @override
  String get mapZoomIn => 'Zoom in';

  @override
  String get mapZoomOut => 'Zoom out';

  @override
  String get mapLoadError =>
      'The visa rules couldn\'t be read. Try again, or reinstall the app if it keeps happening.';

  @override
  String get sheetHandleLabel => 'Size of the panel';

  @override
  String get sheetPeek => 'Small';

  @override
  String get sheetHalf => 'Half of the screen';

  @override
  String get sheetFull => 'Whole screen';

  @override
  String get tabCountries => 'Countries';

  @override
  String get tabDocuments => 'Documents';

  @override
  String get tabTimeline => 'Timeline';

  @override
  String get timelineSubtitle => 'What has changed, and what will';

  @override
  String get tabMore => 'More';

  @override
  String get backToMore => 'Back to More';

  @override
  String headlineReachable(int count, int total, double share) {
    final intl.NumberFormat shareNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String shareString = shareNumberFormat.format(share);

    return '$count of $total places, $shareString, are visa-free, on arrival or online';
  }

  @override
  String headlineFiltered(int count, int total, double share) {
    final intl.NumberFormat shareNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String shareString = shareNumberFormat.format(share);

    return '$count of $total places, $shareString, are in your filter';
  }

  @override
  String number(int value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String valueString = valueNumberFormat.format(value);

    return '$valueString';
  }

  @override
  String headlineTotal(int total, double share) {
    final intl.NumberFormat shareNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String shareString = shareNumberFormat.format(share);

    return 'of $total places ($shareString)';
  }

  @override
  String get headlineReachableCaption => 'visa-free, on arrival or online';

  @override
  String get headlineFilteredCaption => 'in your filter';

  @override
  String get headlineWelcome => 'See where your passport takes you';

  @override
  String get headlineNoRules => 'No visa rules for your passport yet';

  @override
  String get addPassportButton => 'Add your passport';

  @override
  String get statusHome => 'Your country';

  @override
  String get statusNoVisa => 'No visa';

  @override
  String get statusCovered => 'Covered';

  @override
  String get statusOnArrival => 'On arrival';

  @override
  String get statusOnline => 'Online';

  @override
  String get statusEmbassy => 'Embassy';

  @override
  String get statusRestricted => 'Restricted';

  @override
  String get statusNoData => 'No data';

  @override
  String get statusNotSet => 'Add a passport to see';

  @override
  String get typeVisaFree => 'No visa needed';

  @override
  String get typeFreeMovement => 'Free movement';

  @override
  String get typeVisaOnArrival => 'Visa on arrival';

  @override
  String get typePermitOnArrival => 'Permit on arrival';

  @override
  String get typeEVisa => 'eVisa';

  @override
  String get typeEta => 'Electronic travel authorization';

  @override
  String get typeEVisaOnArrival => 'eVisa on arrival';

  @override
  String get typeOnlineVisa => 'Visa with online application';

  @override
  String get typeElectronicBorderSystem => 'Online registration before travel';

  @override
  String get typeVisaRequired => 'Visa from an embassy';

  @override
  String get typeSpecialPermit => 'Special permit';

  @override
  String get typeAdmissionRestricted => 'Entry is refused in most cases';

  @override
  String get typeUndefined => 'No defined rules';

  @override
  String durationDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String durationWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weeks',
      one: '1 week',
    );
    return '$_temp0';
  }

  @override
  String durationMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months',
      one: '1 month',
    );
    return '$_temp0';
  }

  @override
  String durationYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count years',
      one: '1 year',
    );
    return '$_temp0';
  }

  @override
  String stayUpTo(String duration) {
    return 'Up to $duration';
  }

  @override
  String get stayUnlimited => 'No time limit';

  @override
  String get searchPlaces => 'Search countries';

  @override
  String get searchClear => 'Clear search';

  @override
  String get searchEmpty => 'No country matches. Try another name.';

  @override
  String filterWithCount(String status, int count) {
    return '$status, $count';
  }

  @override
  String headingWithCount(String title, int count) {
    return '$title ($count)';
  }

  @override
  String get filterLabel => 'Filter by how you get in';

  @override
  String get filterClear => 'Show all places';

  @override
  String get settingsErrorNoNotifications =>
      'Visado may not send notifications. Allow them in the settings of your device.';

  @override
  String get settingsErrorRemindersNotStopped =>
      'Reminders could not be turned off. Try again.';

  @override
  String get settingsReminders => 'Reminders';

  @override
  String get settingsRemindersHint =>
      'A notification before a document ends, and before countries get harder to enter.';

  @override
  String reminderEndsTitle(String document) {
    return 'Your $document ends soon';
  }

  @override
  String reminderEndsSixMonths(String date) {
    return 'It is valid until $date, in six months. Many countries want that much left when you arrive.';
  }

  @override
  String reminderEndsOneMonth(String date) {
    return 'It is valid until $date, in one month. Renew it before you travel.';
  }

  @override
  String reminderEndsOneWeek(String date) {
    return 'It is valid until $date, in one week.';
  }

  @override
  String reminderHarderTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places get harder to enter next week',
      one: '1 place gets harder to enter next week',
    );
    return '$_temp0';
  }

  @override
  String reminderHarderBody(String date, String reason) {
    return 'From $date: $reason';
  }

  @override
  String get scrubberLabel => 'Day on the map';

  @override
  String get scrubberPick => 'Choose a day';

  @override
  String get scrubberToday => 'Back to today';

  @override
  String get scrubberIsToday => 'Today';

  @override
  String scrubberPlaces(int count, int total) {
    return '$count of $total places';
  }

  @override
  String listOr(String first, String last) {
    return '$first or $last';
  }

  @override
  String withDocument(String document) {
    return 'With your $document';
  }

  @override
  String withTwoDocuments(String passport, String document) {
    return 'With your $passport and your $document';
  }

  @override
  String documentPassport(String country) {
    return '$country passport';
  }

  @override
  String documentVisa(String country) {
    return '$country visa';
  }

  @override
  String documentTransitVisa(String country) {
    return '$country transit visa';
  }

  @override
  String documentPermit(String country) {
    return '$country residence permit';
  }

  @override
  String get kindPassport => 'Passport';

  @override
  String get kindVisa => 'Visa';

  @override
  String get kindTransitVisa => 'Transit visa';

  @override
  String get kindPermit => 'Residence permit';

  @override
  String get kindPermitShort => 'Permit';

  @override
  String get entriesSingle => 'Single entry';

  @override
  String get entriesMultiple => 'Multiple entries';

  @override
  String get visaChoiceSingle => 'Single';

  @override
  String get visaChoiceMultiple => 'Multiple';

  @override
  String get visaChoiceTransit => 'Transit';

  @override
  String get transitVisaHint =>
      'For changing planes or passing through. It opens no country on the map.';

  @override
  String get permitTemporary => 'Temporary';

  @override
  String get permitPermanent => 'Permanent';

  @override
  String get acceptedVisa => 'a visa';

  @override
  String get acceptedSingleVisa => 'a single-entry visa';

  @override
  String get acceptedMultipleVisa => 'a multiple-entry visa';

  @override
  String get acceptedPermit => 'a residence permit';

  @override
  String get acceptedTemporaryPermit => 'a temporary residence permit';

  @override
  String get acceptedPermanentPermit => 'permanent residence';

  @override
  String get easierTitle => 'What would make it easier';

  @override
  String easierItem(String documents, String issuers) {
    return 'If you have $documents from: $issuers';
  }

  @override
  String minValidity(String duration) {
    return 'It must stay valid for $duration after you arrive.';
  }

  @override
  String get tripTitle => 'Check a trip';

  @override
  String get tripSubtitle => 'Whether your documents are enough';

  @override
  String get tripArrival => 'Arrive';

  @override
  String get tripDeparture => 'Leave';

  @override
  String get tripPickDate => 'Pick a day';

  @override
  String tripLength(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get tripEnough => 'Your documents are enough';

  @override
  String get tripEnoughOnArrival => 'You can go, with a visa on arrival';

  @override
  String get tripEnoughOnline => 'You can go, once you apply online';

  @override
  String get tripNotEnough => 'Your documents are not enough';

  @override
  String get tripNeedsVisa => 'You need a visa first';

  @override
  String get tripClosed => 'You cannot enter as a visitor';

  @override
  String tripNoPassport(String date) {
    return 'No passport of yours is valid on $date';
  }

  @override
  String get tripUnknown => 'There are no rules for your passport yet';

  @override
  String tripTooLong(String date) {
    return 'You may stay until $date, which is before you leave';
  }

  @override
  String tripDocumentEnds(String document, String date) {
    return 'Your $document ends on $date, before you leave';
  }

  @override
  String tripEndsSoon(String document, String date) {
    return 'Your $document ends on $date, less than six months after the trip. Many countries ask for six months, so check before you book.';
  }

  @override
  String get tripFootnote =>
      'Does not count days you have already spent there.';

  @override
  String get otherWaysTitle => 'Other ways in';

  @override
  String get notesTitle => 'Notes';

  @override
  String get notesTitleEnglish => 'Notes, in English';

  @override
  String get changesTitle => 'What will change';

  @override
  String get pastTitle => 'Past access';

  @override
  String pastPeriod(String from, String until) {
    return '$from to $until';
  }

  @override
  String get closeButtonLabel => 'Close';

  @override
  String changeNoPassport(String date) {
    return 'From $date you need a new passport';
  }

  @override
  String get unknownPlace => 'This country is not on the map.';

  @override
  String get documentsEmpty =>
      'Add your passports, visas and residence permits. They stay on this device.';

  @override
  String get documentsValid => 'Valid';

  @override
  String get documentsExpired => 'Expired';

  @override
  String get addDocument => 'Add document';

  @override
  String get editDocument => 'Edit document';

  @override
  String statusWithCondition(String status) {
    return '$status, conditions apply';
  }

  @override
  String documentValidUntil(String document, String date) {
    return 'Your $document is valid until $date.';
  }

  @override
  String documentExpiredOn(String document, String date) {
    return 'Your $document expired on $date, but still counts here.';
  }

  @override
  String maxExpired(String duration) {
    return 'It may have expired up to $duration ago.';
  }

  @override
  String easierTooShort(String document, String date) {
    return 'Your $document ends too soon, on $date.';
  }

  @override
  String causeTooOld(String document) {
    return 'Your $document expired too long ago to count anywhere';
  }

  @override
  String validUntil(String date) {
    return 'Valid until $date';
  }

  @override
  String get noExpiry => 'No expiry date';

  @override
  String get addExpiry => 'Add expiry date';

  @override
  String expiredOnCard(String date) {
    return 'Expired\n$date';
  }

  @override
  String expiredOn(String date) {
    return 'Expired on $date';
  }

  @override
  String daysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days left',
      one: '1 day left',
      zero: 'Last day',
    );
    return '$_temp0';
  }

  @override
  String monthsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months left',
      one: '1 month left',
    );
    return '$_temp0';
  }

  @override
  String yearsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count years left',
      one: '1 year left',
    );
    return '$_temp0';
  }

  @override
  String yearsMonthsLeft(int years, int months) {
    return '$years yr $months mo left';
  }

  @override
  String yearsMonthsLeftLabel(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years years',
      one: '1 year',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months months',
      one: '1 month',
    );
    return '$_temp0 and $_temp1 left';
  }

  @override
  String get passportNoData => 'No visa rules yet';

  @override
  String get fieldKind => 'Kind of document';

  @override
  String get fieldIssuer => 'Issued by';

  @override
  String get fieldIssuerHint => 'Choose a country';

  @override
  String get fieldExpiry => 'Expiry date';

  @override
  String get fieldEntries => 'Entries';

  @override
  String get fieldPermit => 'Residence';

  @override
  String get doneButton => 'Done';

  @override
  String get saveButton => 'Save';

  @override
  String get deleteButton => 'Delete';

  @override
  String get deleteTitle => 'Delete this document?';

  @override
  String get deleteMessage => 'The map will no longer count it.';

  @override
  String get cancelButton => 'Cancel';

  @override
  String get documentsErrorStorage =>
      'Your documents couldn\'t be saved. Please try again.';

  @override
  String get documentsErrorRead =>
      'Your saved documents couldn\'t be read. Please try again.';

  @override
  String get unknownDocument => 'This document isn\'t on this device.';

  @override
  String get documentsErrorCorrupted =>
      'Your saved documents couldn\'t be read. Please add them again.';

  @override
  String get timelineEmpty =>
      'Nothing changes from here. Add a valid passport to see what you will gain or lose, and when.';

  @override
  String timelineIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count days',
      one: 'Tomorrow',
    );
    return '$_temp0';
  }

  @override
  String timelineInMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count months',
      one: 'In 1 month',
    );
    return '$_temp0';
  }

  @override
  String timelineInYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count years',
      one: 'In 1 year',
    );
    return '$_temp0';
  }

  @override
  String timelineInYearsMonths(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years years',
      one: '1 year',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months months',
      one: '1 month',
    );
    return 'In $_temp0 and $_temp1';
  }

  @override
  String causeExpired(String document) {
    return 'Your $document is no longer valid';
  }

  @override
  String causeTooShortForPlace(String document) {
    return 'Your $document has too little time left';
  }

  @override
  String causeTooShort(String document) {
    return 'Your $document has too little time left for some countries';
  }

  @override
  String causeRules(String document) {
    return 'New rules for your $document';
  }

  @override
  String timelineHarder(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count countries get harder',
      one: '1 country gets harder',
    );
    return '$_temp0';
  }

  @override
  String timelineEasier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count countries get easier',
      one: '1 country gets easier',
    );
    return '$_temp0';
  }

  @override
  String timelineShorter(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count countries let you stay less long',
      one: '1 country lets you stay less long',
    );
    return '$_temp0';
  }

  @override
  String timelineSameStatus(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count countries allow a different stay',
      one: '1 country allows a different stay',
    );
    return '$_temp0';
  }

  @override
  String get timelineNoChangeTransit =>
      'Nothing changes: a transit visa opens no country.';

  @override
  String get timelineNoChange =>
      'Nothing changes: your other documents make up for it.';

  @override
  String get timelineNoPassport =>
      'You need a valid passport from this day. Renew it before you travel.';

  @override
  String timelineChange(String before, String after) {
    return '$before, then $after';
  }

  @override
  String get dayWithoutChanges => 'Nothing changes on this day.';

  @override
  String get visaWithoutChanges => 'This visa opens nothing new for you.';

  @override
  String get permitWithoutChanges =>
      'This residence permit opens nothing new for you.';

  @override
  String mapWithPermitCountry(String country) {
    return 'With $country permit';
  }

  @override
  String mapWithPermitZone(String zone) {
    return 'With $zone permit';
  }

  @override
  String mapWithVisaCountry(String country) {
    return 'With $country visa';
  }

  @override
  String mapWithVisaZone(String zone) {
    return 'With $zone visa';
  }

  @override
  String previewBanner(String date) {
    return 'Map as of $date';
  }

  @override
  String get aboutSection => 'About the Data';

  @override
  String get aboutDisclaimer =>
      'For information only. Rules change, so check with the embassy before you travel.';

  @override
  String get aboutRulesSection => 'Visa rules';

  @override
  String get aboutRulesLicense =>
      'Anyone may share and adapt the rules under the same license: creativecommons.org/licenses/by-sa/4.0';

  @override
  String aboutRules(String country) {
    return 'Passport from $country';
  }

  @override
  String aboutRulesSource(String date) {
    return 'Wikipedia, $date. License: CC BY-SA 4.0. Shortened and converted for this app.';
  }

  @override
  String get aboutMap => 'Map';

  @override
  String get aboutShapes => 'Shapes of countries';

  @override
  String get aboutShapesSource => 'Natural Earth, public domain.';

  @override
  String get aboutGlobe => 'Globe';

  @override
  String get aboutGlobeSource =>
      'Apple Maps on Apple devices, MapLibre with NASA\'s night pictures elsewhere.';

  @override
  String get aboutBorders =>
      'Borders are simplified and take no position on disputes.';

  @override
  String get aboutReadingSection => 'Further reading';

  @override
  String get aboutCitizenship => 'Multiple citizenship';

  @override
  String get aboutCitizenshipSource =>
      'Wikipedia: which countries let you hold more than one citizenship.';

  @override
  String get linkError => 'The link couldn\'t be opened.';

  @override
  String get globeUnavailable =>
      'The globe can\'t be shown on this device. The list says the same in words.';

  @override
  String get planTitle => 'Plan';

  @override
  String get planSubtitle => 'Your next passport, visa or permit';

  @override
  String get planNoPassport =>
      'Add your passport to see which visa or residence permit would open the most places.';

  @override
  String get planEmpty =>
      'No other visa or residence permit opens more than the country it is for.';

  @override
  String get planAssumption =>
      'This counts multiple-entry visas and temporary residence permits that are valid for long enough. It doesn\'t know what they cost, or whether you would get them.';

  @override
  String planPermitCountry(String country) {
    return '$country permit';
  }

  @override
  String planPermitZone(String zone) {
    return '$zone permit';
  }

  @override
  String planPermanent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new places with permanent residence',
      one: '1 new place with permanent residence',
    );
    return '$_temp0';
  }

  @override
  String planVisaCountry(String country) {
    return '$country visa';
  }

  @override
  String planVisaZone(String zone) {
    return '$zone visa';
  }

  @override
  String planNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new places',
      one: '1 new place',
    );
    return '$_temp0';
  }

  @override
  String planNewCaption(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'new',
      one: 'new',
    );
    return '$_temp0';
  }

  @override
  String planEasier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more places get easier',
      one: '1 more place gets easier',
    );
    return '$_temp0';
  }

  @override
  String planConditions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count of the new places have conditions',
      one: '1 of the new places has conditions',
    );
    return '$_temp0';
  }

  @override
  String planSingleEntry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Only $count new places with a single-entry visa',
      one: 'Only 1 new place with a single-entry visa',
      zero: 'Nothing new with a single-entry visa',
    );
    return '$_temp0';
  }

  @override
  String planLessFrom(String countries) {
    return 'Fewer if it comes from $countries';
  }

  @override
  String get applyOnline => 'You apply online';

  @override
  String get applyEmbassy => 'You apply at an embassy or consulate';

  @override
  String get compareTitle => 'Which visa to get';

  @override
  String compareOwnOnly(String country, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'The $country visa also opens $count other places',
      one: 'The $country visa also opens 1 other place',
    );
    return '$_temp0';
  }

  @override
  String get compareEasiest => 'Easiest';

  @override
  String get compareOpensMost => 'Opens the most';

  @override
  String compareEntry(String entry) {
    return 'With it: $entry';
  }

  @override
  String compareBesides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Also opens $count other places',
      one: 'Also opens 1 other place',
    );
    return '$_temp0';
  }

  @override
  String issuedOn(String date) {
    return 'Issued on $date';
  }

  @override
  String get fieldIssued => 'Issue date';

  @override
  String get addIssued => 'Add issue date';

  @override
  String get impactEverything =>
      'This is your only valid passport, so everything depends on it. No visa or permit counts without it.';

  @override
  String get impactNone =>
      'It makes no difference to where you can go right now.';

  @override
  String impactOpens(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Opens $count places',
      one: 'Opens 1 place',
    );
    return '$_temp0';
  }

  @override
  String impactEases(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Makes $count places easier',
      one: 'Makes 1 place easier',
    );
    return '$_temp0';
  }

  @override
  String impactStay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Changes how long you may stay in $count places',
      one: 'Changes how long you may stay in 1 place',
    );
    return '$_temp0';
  }

  @override
  String impactBanner(String document) {
    return 'Where your $document helps';
  }

  @override
  String impactPast(String date) {
    return 'On $date, its last day, this is what it did for you.';
  }

  @override
  String get impactPastNone =>
      'Even on its last day, it made no difference to where you could go.';

  @override
  String impactOpened(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Opened $count places',
      one: 'Opened 1 place',
    );
    return '$_temp0';
  }

  @override
  String impactEased(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Made $count places easier',
      one: 'Made 1 place easier',
    );
    return '$_temp0';
  }

  @override
  String impactStayed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Changed how long you could stay in $count places',
      one: 'Changed how long you could stay in 1 place',
    );
    return '$_temp0';
  }

  @override
  String impactBannerPast(String document) {
    return 'Where your $document helped';
  }

  @override
  String causeIssued(String document) {
    return 'Your $document was issued';
  }

  @override
  String causeExpiredPast(String document) {
    return 'Your $document was no longer valid';
  }

  @override
  String causeTooShortPast(String document) {
    return 'Your $document had too little time left for some countries';
  }

  @override
  String causeTooShortForPlacePast(String document) {
    return 'Your $document had too little time left';
  }

  @override
  String causeTooOldPast(String document) {
    return 'Your $document had expired too long ago to count anywhere';
  }

  @override
  String timelineHarderPast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count countries got harder',
      one: '1 country got harder',
    );
    return '$_temp0';
  }

  @override
  String timelineEasierPast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count countries got easier',
      one: '1 country got easier',
    );
    return '$_temp0';
  }

  @override
  String timelineShorterPast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count countries shortened your stay',
      one: '1 country shortened your stay',
    );
    return '$_temp0';
  }

  @override
  String timelineSameStatusPast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count countries changed how long you may stay',
      one: '1 country changed how long you may stay',
    );
    return '$_temp0';
  }

  @override
  String get timelineNoChangePast =>
      'It changed nothing about where you could go.';

  @override
  String get timelineNoPassportPast =>
      'From this day you had no valid passport.';

  @override
  String timelineAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: 'Yesterday',
      zero: 'Today',
    );
    return '$_temp0';
  }

  @override
  String timelineAgoMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months ago',
      one: '1 month ago',
    );
    return '$_temp0';
  }

  @override
  String timelineAgoYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count years ago',
      one: '1 year ago',
    );
    return '$_temp0';
  }

  @override
  String timelineAgoYearsMonths(int years, int months) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years years',
      one: '1 year',
    );
    String _temp1 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months months',
      one: '1 month',
    );
    return '$_temp0 and $_temp1 ago';
  }

  @override
  String timelineToday(String date) {
    return 'Today, $date';
  }

  @override
  String timelineEarlier(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count earlier events',
      one: '1 earlier event',
    );
    return '$_temp0';
  }

  @override
  String planAlsoOpens(String places) {
    return 'Also gets you into: $places';
  }

  @override
  String get wayHome => 'Passport holder';

  @override
  String timelineOpened(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You can go to $count places without an embassy visit',
      one: 'You can go to 1 place without an embassy visit',
    );
    return '$_temp0';
  }

  @override
  String timelineOpenedPast(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You could go to $count places without an embassy visit',
      one: 'You could go to 1 place without an embassy visit',
    );
    return '$_temp0';
  }

  @override
  String timelinePeak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Most access: $count places',
      one: 'Most access: 1 place',
    );
    return '$_temp0';
  }

  @override
  String causeExpires(String document) {
    return 'Your $document expires';
  }

  @override
  String changeEffect(String date, String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'home': 'you are a passport holder',
      'noVisa': 'you need no visa',
      'covered': 'your visa or permit gets you in',
      'onArrival': 'you get a visa on arrival',
      'online': 'you have to apply online',
      'embassy': 'you need a visa from an embassy',
      'restricted': 'entry is restricted',
      'other': 'nothing is known',
    });
    return 'From $date $_temp0';
  }

  @override
  String changeStay(String date, String stay) {
    return 'From $date: $stay';
  }

  @override
  String get stayUnknown => 'Length of stay not known';

  @override
  String get fieldRequired => 'This field is required';

  @override
  String get addFavorite => 'Add to favorites';

  @override
  String get removeFavorite => 'Remove from favorites';

  @override
  String get favoritesTitle => 'Favorites';

  @override
  String get allCountriesTitle => 'All countries';

  @override
  String get favoritesErrorStorage =>
      'Couldn\'t save your favorites. Please try again.';

  @override
  String get favoritesErrorCorruptedData =>
      'Your saved favorites couldn\'t be read.';

  @override
  String get demoMode => 'Demo mode';

  @override
  String get demoModeSubtitle => 'Try other documents. Yours stay as they are.';

  @override
  String get demoCopyDocuments => 'Copy my documents';

  @override
  String get demoLabel => 'Demo';

  @override
  String get demoEnd => 'End demo';

  @override
  String get friendsTitle => 'Compare with friends';

  @override
  String get friendsSubtitle => 'Where you can all go';

  @override
  String get friendsEmpty => 'No friends to compare with yet.';

  @override
  String get friendsAdd => 'Add a friend';

  @override
  String get friendsShare => 'Share my documents';

  @override
  String get friendsShareNote =>
      'The code holds countries, kinds and dates. No numbers and no name.';

  @override
  String get friendsShareMessage =>
      'Compare travel documents with me in Visado: copy this message and paste it under Compare with friends.';

  @override
  String get friendsName => 'Name';

  @override
  String friendsNameTooLong(int max) {
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Use at most $maxString characters.';
  }

  @override
  String get friendsCode => 'Their code';

  @override
  String get friendsPaste => 'Paste';

  @override
  String get friendsCodeMissing => 'There is no code in this text.';

  @override
  String get friendsCodeDamaged =>
      'The code is incomplete or damaged. Ask for it again.';

  @override
  String get friendsCodeNewer =>
      'This code is from a newer version. Update the app to read it.';

  @override
  String get friendsCodeEmpty => 'This code has no documents in it.';

  @override
  String get friendsClipboardEmpty => 'There is nothing to paste.';

  @override
  String get friendsErrorStorage =>
      'Your friends couldn\'t be read or saved. Please try again.';

  @override
  String get friendsErrorCorruptedData =>
      'Your saved friends couldn\'t be read. Adding one replaces them.';

  @override
  String get friendsErrorSharing => 'Your documents couldn\'t be shared.';

  @override
  String get friendsErrorClipboard => 'The clipboard couldn\'t be read.';

  @override
  String get friendsUnknown => 'This friend is no longer saved.';

  @override
  String get friendsDelete => 'Remove friend';

  @override
  String friendsDeleteTitle(String name) {
    return 'Remove $name?';
  }

  @override
  String get friendsDeleteMessage =>
      'Their documents are removed from this device.';

  @override
  String get friendsYouNoPassport => 'Add your passport to compare.';

  @override
  String get friendsYouPassportNotValid =>
      'You have no passport that is valid today.';

  @override
  String get friendsYouNoRules =>
      'The app has no rules for your passport yet, so it can\'t compare.';

  @override
  String friendsTheyNoPassport(String name) {
    return '$name shared no passport.';
  }

  @override
  String friendsTheyPassportNotValid(String name) {
    return '$name has no passport that is valid today.';
  }

  @override
  String friendsTheyNoRules(String name) {
    return 'The app has no rules for $name\'s passport yet, so it can\'t compare.';
  }

  @override
  String listAnd(String first, String last) {
    return '$first and $last';
  }

  @override
  String listAndMany(String first, String last) {
    return '$first, and $last';
  }

  @override
  String get friendsChoose =>
      'Tap a friend to leave them out or put them back.';

  @override
  String friendsAbout(String name) {
    return 'See $name alone';
  }

  @override
  String friendsCompare(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Compare with $countString friends',
      one: 'Compare with 1 friend',
      zero: 'Compare',
    );
    return '$_temp0';
  }

  @override
  String get friendsGroupTitle => 'Where we can all go';

  @override
  String get friendsYouName => 'You';

  @override
  String get friendsYouInList => 'you';

  @override
  String friendsOthers(String name, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$name and $countString others';
  }

  @override
  String friendsNamesAndOthers(String names, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$names, and $countString others';
  }

  @override
  String friendsSameForAll(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'all',
      two: 'both',
    );
    return '$_temp0';
  }

  @override
  String friendsHarderFor(String way, String who) {
    return '$way: $who';
  }

  @override
  String get friendsNoVisaForAnyone => 'Nobody needs to get a visa';

  @override
  String get friendsOnArrivalAtMost => 'A visa on arrival at most';

  @override
  String get friendsOnlineAtMost => 'An application online at most';

  @override
  String get friendsEmbassyForSomeone => 'Someone needs an embassy visit';

  @override
  String get friendsClosedForSomeone => 'Restricted for someone';

  @override
  String get friendsNoDataFor => 'No data';

  @override
  String friendsLeaveOut(String name) {
    return 'Compare without $name';
  }
}
