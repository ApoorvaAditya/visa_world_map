import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';

part 'timeline_entry.freezed.dart';

/// Why access changes on a day.
@freezed
sealed class TimelineCause with _$TimelineCause {
  const new _();

  /// It is the first day of [document].
  @Implements<DocumentMilestone>()
  const factory issued(TravelDocument document) = DocumentIssued;

  /// The day before was the last day of [document].
  @Implements<DocumentMilestone>()
  const factory expired(TravelDocument document) = DocumentExpired;

  /// [document] is still valid, but no longer for as long as some countries
  /// ask.
  const factory tooShort(EntryDocument document) = DocumentTooShort;

  /// [document] expired so long ago that it no longer counts anywhere.
  const factory tooOld(EntryDocument document) = DocumentTooOld;

  /// Countries change their rules for holders of [passport].
  const factory newRules(Passport passport) = RulesChanged;

  /// What it is about.
  TravelDocument get _document => switch (this) {
    DocumentIssued(:final document) => document,
    DocumentExpired(:final document) => document,
    DocumentTooShort(:final document) => document,
    DocumentTooOld(:final document) => document,
    RulesChanged(:final passport) => passport,
  };
}

/// The beginning or the end of a document. That is worth knowing about even
/// when it changes nothing.
sealed class DocumentMilestone implements TimelineCause;

/// What a change means to a traveller.
enum ChangeKind {
  /// You can go there with your first passport. Nothing was known before.
  opened,

  /// It takes more to get in.
  harder,

  /// It takes the same to get in, but you may not stay as long.
  shorter,

  /// It takes less to get in.
  easier,

  /// Only the time you may stay is another one.
  otherStay,
}

/// A place whose access changes.
///
/// `copyWith` is disabled: it would let callers make both sides the same.
@Freezed(copyWith: false)
abstract class PlaceChange with _$PlaceChange {
  const new _();

  const factory _internal(
    PlaceCode place,
    PlaceAccess before,
    PlaceAccess after,
  ) = _PlaceChange;

  /// `None` when you may enter [place] in the same way and stay as long.
  static Option<PlaceChange> between(
    PlaceCode place, {
    required PlaceAccess before,
    required PlaceAccess after,
  }) => before.status == after.status && before.stay == after.stay
      ? const None()
      : Some(PlaceChange._internal(place, before, after));

  /// Whether you need no visit to an embassy any more.
  bool get isOpening => !before.status.isReachable && after.status.isReachable;

  /// What it means.
  ChangeKind get kind {
    if (before.status == AccessStatus.notSet) return ChangeKind.opened;
    if (before.status.isEasierThan(after.status)) return ChangeKind.harder;
    if (after.status.isEasierThan(before.status)) return ChangeKind.easier;
    return switch ((before.stay, after.stay)) {
      (Some(value: final old), Some(value: final now))
          when old.isLongerThan(now) =>
        ChangeKind.shorter,
      _ => ChangeKind.otherStay,
    };
  }
}

/// A day that matters for your documents.
@freezed
sealed class TimelineEntry with _$TimelineEntry {
  const new _();

  /// What you can do changes.
  const factory changed({
    /// First day of the new situation.
    required CalendarDate date,
    required NonEmptyList<TimelineCause> causes,

    /// Places with a different answer.
    required NonEmptyList<PlaceChange> changes,
  }) = AccessChanged;

  /// Documents begin or end and every place stays as it is: others open the
  /// same ones, or the document opens none, such as a transit visa.
  const factory noEffect({
    /// First day of the new situation.
    required CalendarDate date,
    required NonEmptyList<DocumentMilestone> milestones,
  }) = NothingChanged;

  /// You get a passport that counts, after a time without one.
  const factory began({
    /// First day with the passport.
    required CalendarDate date,
    required NonEmptyList<DocumentMilestone> milestones,

    /// The places you can enter without an embassy visit from then on.
    required NonEmptyList<PlaceChange> opened,
  }) = AccessBegan;

  /// Documents begin or end while you have no valid passport. Nothing is known
  /// about any place then, so there is nothing to compare.
  const factory noComparison({
    /// First day of the new situation.
    required CalendarDate date,
    required NonEmptyList<DocumentMilestone> milestones,
  }) = NothingToCompare;

  /// Your last valid passport expires. No visa or permit counts without one,
  /// so nothing can be said about any place from then on.
  const factory noPassport({
    /// First day without a passport.
    required CalendarDate date,

    /// The passports whose last day was the day before.
    required NonEmptyList<Passport> expired,
  }) = PassportsEnded;

  /// Whether it has happened by [today].
  bool isPastOn(CalendarDate today) => !date.isAfter(today);

  /// Why the day is listed.
  Iterable<TimelineCause> get reasons => switch (this) {
    AccessChanged(:final causes) => causes.items,
    AccessBegan(:final milestones) ||
    NothingChanged(:final milestones) ||
    NothingToCompare(:final milestones) => milestones.items,
    PassportsEnded(:final expired) => [
      for (final passport in expired.items) TimelineCause.expired(passport),
    ],
  };

  /// Whether a passport begins or ends.
  bool get isAboutPassport => reasons.any(
    (reason) => reason is DocumentMilestone && reason._document is Passport,
  );

  /// Which of the [reasons] explains [change], when one of them does: the one
  /// about a document that the old way in needed, or a new one that the new way
  /// in needs.
  Option<TimelineCause> reasonFor(
    PlaceChange change,
  ) => // The visa or permit comes first: a perk also needs a passport, whose
      // rules may change for other places on the same day.
      [
        for (final document in _neededFor(change.before))
          ...reasons.where(
            (reason) =>
                reason is! DocumentIssued && reason._document == document,
          ),
        for (final document in _neededFor(change.after))
          ...reasons.where((reason) => reason == DocumentIssued(document)),
      ].firstOption;

  static List<TravelDocument> _neededFor(PlaceAccess access) =>
      switch (access.best) {
        Some(value: HomeWay(:final passport) || RuleWay(:final passport)) => [
          passport,
        ],
        Some(value: CoveredWay(:final document)) => [document],
        Some(value: PerkWay(:final passport, :final document)) => [
          document,
          passport,
        ],
        None() => const [],
      };

  /// The places with a different answer, by what it means for them. Nothing
  /// is empty.
  Map<ChangeKind, List<PlaceChange>> get changesByKind {
    final byKind = <ChangeKind, List<PlaceChange>>{};
    for (final kind in ChangeKind.values) {
      final changes = placeChanges.where((c) => c.kind == kind).toList();
      if (changes.isNotEmpty) byKind[kind] = changes;
    }
    return byKind;
  }

  /// Places with a different answer, if any.
  Iterable<PlaceChange> get placeChanges => switch (this) {
    AccessChanged(:final changes) => changes.items,
    AccessBegan(:final opened) => opened.items,
    NothingChanged() || NothingToCompare() || PassportsEnded() => const [],
  };
}

/// The day from which you can go to more places than ever before or after, and
/// how many those are.
typedef AccessPeak = ({CalendarDate date, int places});

/// The days that matter for your documents, seen from one of them. Both lists
/// are in the order of time.
@freezed
abstract class Timeline with _$Timeline {
  /// Creates a timeline.
  const factory({
    /// Until today.
    required IList<TimelineEntry> past,

    /// After today.
    required IList<TimelineEntry> upcoming,

    /// The best of these days. `None` when none of them brings more than you
    /// had before the first one.
    required Option<AccessPeak> peak,
  }) = _Timeline;

  const new _();

  /// What happens on [date], if anything.
  Option<TimelineEntry> on(CalendarDate date) =>
      [...past, ...upcoming].where((entry) => entry.date == date).firstOption;
}

/// Every place you can enter with [access] without an embassy visit, as a
/// change from not being set: what a first passport opens.
List<PlaceChange> placesOpenedBy(Map<PlaceCode, PlaceAccess> access) => [
  for (final MapEntry(key: place, value: after) in access.entries)
    if (after.status.isReachable)
      ?PlaceChange.between(
        place,
        before: PlaceAccess.notSet,
        after: after,
      ).toNullable(),
];
