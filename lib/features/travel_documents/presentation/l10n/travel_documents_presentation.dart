import 'package:intl/intl.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/failures/travel_documents_failure.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_period.dart';
import 'package:visa_world_map/l10n/l10n.dart';

/// How a length of time reads.
extension CalendarPeriodPresentation on CalendarPeriod {
  /// Such as "90 days".
  String label(AppLocalizations l10n) => switch (unit) {
    PeriodUnit.days => l10n.durationDays(count),
    PeriodUnit.weeks => l10n.durationWeeks(count),
    PeriodUnit.months => l10n.durationMonths(count),
    PeriodUnit.years => l10n.durationYears(count),
  };
}

/// How a day reads.
extension CalendarDatePresentation on CalendarDate {
  /// Such as "15 Mar 2027", in the order the language uses.
  String label(AppLocalizations l10n) =>
      DateFormat.yMMMd(l10n.localeName).format(local);
}

/// How the time until a day reads.
extension TimeLeftPresentation on TimeLeft {
  /// Until a document expires, short enough to stand next to the date: such
  /// as "4 yr 11 mo left".
  String left(AppLocalizations l10n) => match(
    days: l10n.daysLeft,
    months: l10n.monthsLeft,
    years: (years, months) => months == 0
        ? l10n.yearsLeft(years)
        : l10n.yearsMonthsLeft(years, months),
  );

  /// The same as [left] in full words, for screen readers.
  String leftInWords(AppLocalizations l10n) => match(
    days: l10n.daysLeft,
    months: l10n.monthsLeft,
    years: (years, months) => months == 0
        ? l10n.yearsLeft(years)
        : l10n.yearsMonthsLeftLabel(years, months),
  );

  /// Until something happens, such as "In 4 years and 11 months".
  String ahead(AppLocalizations l10n) => match(
    days: l10n.timelineIn,
    months: l10n.timelineInMonths,
    years: (years, months) => months == 0
        ? l10n.timelineInYears(years)
        : l10n.timelineInYearsMonths(years, months),
  );

  /// Since something happened, such as "4 years and 11 months ago".
  String ago(AppLocalizations l10n) => match(
    days: l10n.timelineAgo,
    months: l10n.timelineAgoMonths,
    years: (years, months) => months == 0
        ? l10n.timelineAgoYears(years)
        : l10n.timelineAgoYearsMonths(years, months),
  );
}

/// How a document looks and reads.
extension TravelDocumentPresentation on TravelDocument {
  /// What it is.
  String kind(AppLocalizations l10n) => switch (this) {
    Passport() => l10n.kindPassport,
    Visa() => l10n.kindVisa,
    TransitVisa() => l10n.kindTransitVisa,
    ResidencePermit() || PermanentResidence() => l10n.kindPermit,
  };

  /// What makes it different from others of its kind. `null` for a passport
  /// and a transit visa.
  String? detail(AppLocalizations l10n) => switch (this) {
    Passport() || TransitVisa() => null,
    Visa(:final entries) => entries.label(l10n),
    ResidencePermit() => l10n.permitTemporary,
    PermanentResidence() => l10n.permitPermanent,
  };

  /// What a card says below the country: the [detail], or for a transit visa
  /// its [kind], as its stamp looks much like that of a visa.
  String? cardDetail(AppLocalizations l10n) => switch (this) {
    TransitVisa() => kind(l10n),
    Passport() ||
    Visa() ||
    ResidencePermit() ||
    PermanentResidence() => detail(l10n),
  };

  /// Its name inside a sentence.
  String inSentence(AppLocalizations l10n, PlaceNames names) {
    final country = names.nameOf(issuer);
    return switch (this) {
      Passport() => l10n.documentPassport(country),
      Visa() => l10n.documentVisa(country),
      TransitVisa() => l10n.documentTransitVisa(country),
      ResidencePermit() || PermanentResidence() => l10n.documentPermit(country),
    };
  }
}

/// How the number of entries reads.
extension VisaEntriesPresentation on VisaEntries {
  /// Its name.
  String label(AppLocalizations l10n) => switch (this) {
    VisaEntries.single => l10n.entriesSingle,
    VisaEntries.multiple => l10n.entriesMultiple,
  };
}

/// What to tell the user when documents cannot be stored.
extension TravelDocumentsFailureMessage on TravelDocumentsFailure {
  /// A message.
  String message(AppLocalizations l10n) => switch (this) {
    TravelDocumentsStorageFailure() => l10n.documentsErrorStorage,
    TravelDocumentsCorruptedDataFailure() => l10n.documentsErrorCorrupted,
  };
}
