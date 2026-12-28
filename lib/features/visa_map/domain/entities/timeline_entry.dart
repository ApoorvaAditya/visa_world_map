import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';

part 'timeline_entry.freezed.dart';

/// Why access changes on a day.
@freezed
sealed class TimelineCause with _$TimelineCause {
  /// The day before was the last day of [document].
  const factory expired(TravelDocument document) = DocumentExpired;

  /// [document] is still valid, but no longer for as long as some countries
  /// ask.
  const factory tooShort(EntryDocument document) = DocumentTooShort;

  /// [document] expired so long ago that it no longer counts anywhere.
  const factory tooOld(EntryDocument document) = DocumentTooOld;

  /// Countries change their rules for holders of [passport].
  const factory newRules(Passport passport) = RulesChanged;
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

  /// Whether you may enter in the same way, but not stay as long.
  bool get hasShorterStay =>
      before.status == after.status &&
      switch ((before.stay, after.stay)) {
        (Some(value: final old), Some(value: final now)) => old.isLongerThan(
          now,
        ),
        _ => false,
      };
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

  /// Documents expire, but others make up for all of them.
  const factory noEffect({
    /// First day without them.
    required CalendarDate date,
    required NonEmptyList<DocumentExpired> expired,
  }) = NothingChanged;

  /// Your last valid passport expires. No visa or permit counts without one,
  /// so nothing can be said about any place from then on.
  const factory noPassport({
    /// First day without a passport.
    required CalendarDate date,

    /// The passports whose last day was the day before.
    required NonEmptyList<Passport> expired,
  }) = PassportsEnded;

  /// Why the day is listed.
  List<TimelineCause> get reasons => switch (this) {
    AccessChanged(:final causes) => causes.items,
    NothingChanged(:final expired) => expired.items,
    PassportsEnded(:final expired) => [
      for (final passport in expired.items) TimelineCause.expired(passport),
    ],
  };

  /// Which of the [reasons] explains [change], when one of them does: the one
  /// about a document that the old way in needed.
  Option<TimelineCause> reasonFor(PlaceChange change) {
    final needed = switch (change.before.best) {
      Some(value: HomeWay(:final passport) || RuleWay(:final passport)) => [
        passport,
      ],
      Some(value: CoveredWay(:final document)) => [document],
      Some(value: PerkWay(:final passport, :final document)) => [
        document,
        passport,
      ],
      None() => const <TravelDocument>[],
    };
    return reasons
        .where(
          (reason) => needed.contains(switch (reason) {
            DocumentExpired(:final document) => document,
            DocumentTooShort(:final document) => document,
            DocumentTooOld(:final document) => document,
            RulesChanged(:final passport) => passport,
          }),
        )
        .firstOption;
  }

  /// Places with a different answer, if any.
  List<PlaceChange> get placeChanges => switch (this) {
    AccessChanged(:final changes) => changes.items,
    NothingChanged() || PassportsEnded() => const [],
  };
}
