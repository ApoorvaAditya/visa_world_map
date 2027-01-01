import 'package:app_core/app_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/travel_documents/presentation/l10n/travel_documents_presentation.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/timeline_entry.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/services/visa_advice.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/stay.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/visa_type.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/map_colors.dart';

// The documents' wording, which the map's screens show everywhere: re-exported
// so they keep reading it from here.
export 'package:visa_world_map/features/travel_documents/presentation/l10n/travel_documents_presentation.dart';

/// How a status looks and reads.
extension AccessStatusPresentation on AccessStatus {
  /// Short name.
  String label(AppLocalizations l10n) => switch (this) {
    AccessStatus.home => l10n.statusHome,
    AccessStatus.noVisa => l10n.statusNoVisa,
    AccessStatus.covered => l10n.statusCovered,
    AccessStatus.onArrival => l10n.statusOnArrival,
    AccessStatus.online => l10n.statusOnline,
    AccessStatus.embassy => l10n.statusEmbassy,
    AccessStatus.restricted => l10n.statusRestricted,
    AccessStatus.noData => l10n.statusNoData,
    AccessStatus.notSet => l10n.statusNotSet,
  };

  /// Its colour, or `null` for what stays dark on the globe.
  Color? colorIn(MapColors colors) => switch (this) {
    AccessStatus.home => MapColors.home,
    AccessStatus.noVisa => colors.noVisa,
    AccessStatus.covered => colors.covered,
    AccessStatus.onArrival => colors.onArrival,
    AccessStatus.online => colors.online,
    AccessStatus.restricted => colors.restricted,
    AccessStatus.embassy => colors.embassy,
    AccessStatus.noData || AccessStatus.notSet => null,
  };
}

/// How an exact type reads.
extension VisaTypePresentation on VisaType {
  /// Full name.
  String label(AppLocalizations l10n) => switch (this) {
    VisaType.visaFree => l10n.typeVisaFree,
    VisaType.freeMovement => l10n.typeFreeMovement,
    VisaType.visaOnArrival => l10n.typeVisaOnArrival,
    VisaType.permitOnArrival => l10n.typePermitOnArrival,
    VisaType.eVisa => l10n.typeEVisa,
    VisaType.eta => l10n.typeEta,
    VisaType.eVisaOnArrival => l10n.typeEVisaOnArrival,
    VisaType.onlineVisa => l10n.typeOnlineVisa,
    VisaType.electronicBorderSystem => l10n.typeElectronicBorderSystem,
    VisaType.visaRequired => l10n.typeVisaRequired,
    VisaType.specialPermit => l10n.typeSpecialPermit,
    VisaType.admissionRestricted => l10n.typeAdmissionRestricted,
    VisaType.undefined => l10n.typeUndefined,
  };
}

/// How a stay reads.
extension StayPresentation on Stay {
  /// A phrase such as "Up to 90 days".
  String label(AppLocalizations l10n) => switch (this) {
    StayUpTo(:final period) => l10n.stayUpTo(period.label(l10n)),
    StayUnlimited() => l10n.stayUnlimited,
  };
}

/// How the documents that a rule accepts read.
extension AcceptedDocumentsPresentation on NonEmptyList<AcceptedDocument> {
  /// A phrase such as "a visa or a residence permit".
  String label(AppLocalizations l10n) {
    final single = items.contains(AcceptedDocument.singleVisa);
    final multiple = items.contains(AcceptedDocument.multipleVisa);
    final temporary = items.contains(AcceptedDocument.temporaryPermit);
    final permanent = items.contains(AcceptedDocument.permanentPermit);
    return joinOr(l10n, [
      if (single && multiple)
        l10n.acceptedVisa
      else if (multiple)
        l10n.acceptedMultipleVisa
      else if (single)
        l10n.acceptedSingleVisa,
      if (temporary && permanent)
        l10n.acceptedPermit
      else if (permanent)
        l10n.acceptedPermanentPermit
      else if (temporary)
        l10n.acceptedTemporaryPermit,
    ]);
  }
}

/// How a zone reads.
extension ZonePresentation on Zone {
  /// Its name.
  String label(AppLocalizations l10n) => switch (this) {
    Zone.schengen => l10n.zoneSchengen,
    Zone.eu => l10n.zoneEu,
    Zone.gcc => l10n.zoneGcc,
  };
}

/// How an issuer reads.
extension IssuerPresentation on Issuer {
  /// Its name.
  String label(AppLocalizations l10n, PlaceNames names) => switch (this) {
    IssuerCountry(:final code) => names.nameOf(code),
    IssuerZone(:final zone) => zone.label(l10n),
  };
}

/// How a document that you could get reads.
extension IdeaKindPresentation on IdeaKind {
  /// Its name, as a title.
  String label(Issuer issuer, AppLocalizations l10n, PlaceNames names) {
    final name = issuer.label(l10n, names);
    return switch ((this, issuer)) {
      (IdeaKind.visa, IssuerCountry()) => l10n.planVisaCountry(name),
      (IdeaKind.visa, IssuerZone()) => l10n.planVisaZone(name),
      (IdeaKind.permit, IssuerCountry()) => l10n.planPermitCountry(name),
      (IdeaKind.permit, IssuerZone()) => l10n.planPermitZone(name),
    };
  }

  /// Says that the map is the one with it.
  String mapLabel(Issuer issuer, AppLocalizations l10n, PlaceNames names) {
    final name = issuer.label(l10n, names);
    return switch ((this, issuer)) {
      (IdeaKind.visa, IssuerCountry()) => l10n.mapWithVisaCountry(name),
      (IdeaKind.visa, IssuerZone()) => l10n.mapWithVisaZone(name),
      (IdeaKind.permit, IssuerCountry()) => l10n.mapWithPermitCountry(name),
      (IdeaKind.permit, IssuerZone()) => l10n.mapWithPermitZone(name),
    };
  }
}

/// How a kind of change reads.
extension ChangeKindPresentation on ChangeKind {
  /// [count] places change like this, or have.
  String counted(AppLocalizations l10n, int count, {required bool isPast}) =>
      switch (this) {
        ChangeKind.opened =>
          isPast ? l10n.timelineOpenedPast(count) : l10n.timelineOpened(count),
        ChangeKind.harder =>
          isPast ? l10n.timelineHarderPast(count) : l10n.timelineHarder(count),
        ChangeKind.shorter =>
          isPast
              ? l10n.timelineShorterPast(count)
              : l10n.timelineShorter(count),
        ChangeKind.easier =>
          isPast ? l10n.timelineEasierPast(count) : l10n.timelineEasier(count),
        ChangeKind.otherStay =>
          isPast
              ? l10n.timelineSameStatusPast(count)
              : l10n.timelineSameStatus(count),
      };
}

/// How applying for a visa reads.
extension VisaApplicationPresentation on VisaApplication {
  /// A sentence.
  String label(AppLocalizations l10n) => switch (this) {
    VisaApplication.online => l10n.applyOnline,
    VisaApplication.embassy => l10n.applyEmbassy,
  };
}

/// How the validity that a rule asks for reads.
extension RequiredValidityPresentation on RequiredValidity {
  /// A sentence, or `null` when the document only has to be valid.
  String? label(AppLocalizations l10n) => switch (this) {
    ValidOnTheDay() => null,
    ValidStillFor(:final period) => l10n.minValidity(period.label(l10n)),
    ExpiredWithin(:final period) => l10n.maxExpired(period.label(l10n)),
  };
}

/// How a way in reads.
extension AccessWayPresentation on AccessWay {
  /// What you need, exactly.
  String label(AppLocalizations l10n) => switch (this) {
    HomeWay() => l10n.wayHome,
    CoveredWay() => status.label(l10n),
    RuleWay(:final option) => option.type.label(l10n),
    PerkWay(:final perk) => perk.option.type.label(l10n),
  };

  /// How long the visa or permit must last for it, if the rules say so.
  String? requiredValidity(AppLocalizations l10n) => switch (this) {
    PerkWay(:final perk) => perk.validity.label(l10n),
    HomeWay() || CoveredWay() || RuleWay() => null,
  };

  /// How long the document that gives it to you lasts, seen from [date].
  /// `null` when it is not about one, or that one does not end.
  String? validity(AppLocalizations l10n, PlaceNames names, CalendarDate date) {
    final document = switch (this) {
      HomeWay() || RuleWay() => null,
      CoveredWay(:final document) || PerkWay(:final document) => document,
    };
    return document?.expiry
        .map(
          (day) =>
              (document.isValidOn(date)
              ? l10n.documentValidUntil
              : l10n.documentExpiredOn)(
                document.inSentence(l10n, names),
                day.label(l10n),
              ),
        )
        .toNullable();
  }

  /// Which of your documents give it to you.
  String source(AppLocalizations l10n, PlaceNames names) => switch (this) {
    HomeWay(:final passport) || RuleWay(:final passport) => l10n.withDocument(
      passport.inSentence(l10n, names),
    ),
    CoveredWay(:final document) => l10n.withDocument(
      document.inSentence(l10n, names),
    ),
    PerkWay(:final passport, :final document) => l10n.withTwoDocuments(
      passport.inSentence(l10n, names),
      document.inSentence(l10n, names),
    ),
  };
}

/// How an access reads in one line.
extension PlaceAccessPresentation on PlaceAccess {
  /// The longest stay, when known.
  String? stayLabel(AppLocalizations l10n) => stay.toNullable()?.label(l10n);
}

/// How the reason for a change reads.
extension TimelineCausePresentation on TimelineCause {
  /// A sentence.
  String label(
    AppLocalizations l10n,
    PlaceNames names, {
    required bool isPast,
  }) => switch (this) {
    DocumentIssued(:final document) => l10n.causeIssued(
      document.inSentence(l10n, names),
    ),
    DocumentExpired(:final document) =>
      (isPast ? l10n.causeExpiredPast : l10n.causeExpired)(
        document.inSentence(l10n, names),
      ),
    DocumentTooShort(:final document) =>
      (isPast ? l10n.causeTooShortPast : l10n.causeTooShort)(
        document.inSentence(l10n, names),
      ),
    DocumentTooOld(:final document) =>
      (isPast ? l10n.causeTooOldPast : l10n.causeTooOld)(
        document.inSentence(l10n, names),
      ),
    RulesChanged(:final passport) => l10n.causeRules(
      passport.inSentence(l10n, names),
    ),
  };

  /// A sentence for a single place, seen from a day before.
  String labelAhead(AppLocalizations l10n, PlaceNames names) => switch (this) {
    DocumentExpired(:final document) => l10n.causeExpires(
      document.inSentence(l10n, names),
    ),
    DocumentIssued() ||
    DocumentTooShort() ||
    DocumentTooOld() ||
    RulesChanged() => labelForPlace(l10n, names, isPast: false),
  };

  /// A sentence for a single place, shown with that place.
  String labelForPlace(
    AppLocalizations l10n,
    PlaceNames names, {
    required bool isPast,
  }) => switch (this) {
    DocumentTooShort(:final document) =>
      (isPast ? l10n.causeTooShortForPlacePast : l10n.causeTooShortForPlace)(
        document.inSentence(l10n, names),
      ),
    DocumentIssued() ||
    DocumentExpired() ||
    DocumentTooOld() ||
    RulesChanged() => label(l10n, names, isPast: isPast),
  };
}

/// How a day that matters reads.
extension TimelineEntryPresentation on TimelineEntry {
  /// How far it is from [today].
  String distance(AppLocalizations l10n, CalendarDate today) => isPastOn(today)
      ? date.timeUntil(today).ago(l10n)
      : today.timeUntil(date).ahead(l10n);

  /// Its reasons, each said once: two passports of one country read the same.
  List<String> reasonLabels(
    AppLocalizations l10n,
    PlaceNames names, {
    required bool isPast,
  }) =>
      {for (final reason in reasons) reason.label(l10n, names, isPast: isPast)}
          .toList();

  /// What to say instead of a list of places. `null` when there is a list, or
  /// when nothing is known.
  String? note(AppLocalizations l10n, {required bool isPast}) => switch (this) {
    AccessChanged() || AccessBegan() || NothingToCompare() => null,
    // No other document makes up for a transit visa: it opens nothing.
    NothingChanged(:final milestones) when !isPast =>
      milestones.items.every(_isOfTransitVisa)
          ? l10n.timelineNoChangeTransit
          : l10n.timelineNoChange,
    NothingChanged() => l10n.timelineNoChangePast,
    PassportsEnded() =>
      isPast ? l10n.timelineNoPassportPast : l10n.timelineNoPassport,
  };

  static bool _isOfTransitVisa(DocumentMilestone milestone) =>
      switch (milestone) {
        DocumentIssued(document: TransitVisa()) ||
        DocumentExpired(document: TransitVisa()) => true,
        _ => false,
      };

  /// What it means for [place], seen from a day before: why something
  /// changes, and what it is like from then on.
  List<({AccessStatus status, String reason, String effect})> linesFor(
    PlaceCode place,
    AppLocalizations l10n,
    PlaceNames names,
  ) {
    final from = date.label(l10n);
    return switch (this) {
      AccessChanged() || AccessBegan() => [
        for (final change in placeChanges)
          if (change.place == place)
            (
              status: change.after.status,
              reason: reasonFor(change).match(
                () => change.after.status.label(l10n),
                (cause) => cause.labelAhead(l10n, names),
              ),
              effect: change.effect(l10n, from),
            ),
      ],
      NothingChanged() || NothingToCompare() => const [],
      PassportsEnded(:final expired) => {
        for (final passport in expired.items)
          (
            status: AccessStatus.notSet,
            reason: l10n.causeExpires(passport.inSentence(l10n, names)),
            effect: l10n.changeNoPassport(from),
          ),
      }.toList(),
    };
  }
}

/// How a change for one place reads.
extension PlaceChangePresentation on PlaceChange {
  /// What it is like from the day [from]. Only the stay when you enter in the
  /// same way.
  String effect(AppLocalizations l10n, String from) {
    final stay = after.stayLabel(l10n);
    return before.status == after.status
        ? l10n.changeStay(from, stay ?? l10n.stayUnknown)
        : [l10n.changeEffect(from, after.status.name), ?stay].join('. ');
  }
}

/// [items] as "A, B or C".
String joinOr(AppLocalizations l10n, List<String> items) => switch (items) {
  [] => '',
  [final only] => only,
  [...final first, final last] => l10n.listOr(first.join(', '), last),
};

/// [items] as "A and B", or "A, B, and C".
String joinAnd(AppLocalizations l10n, List<String> items) => switch (items) {
  [] => '',
  [final only] => only,
  [final first, final last] => l10n.listAnd(first, last),
  [...final first, final last] => l10n.listAndMany(first.join(', '), last),
};
