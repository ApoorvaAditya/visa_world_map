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
  const factory tooShort(TravelDocument document) = DocumentTooShort;

  /// Countries change their rules for holders of [passport].
  const factory newRules(TravelDocument passport) = RulesChanged;
}

/// A place whose access changes.
@freezed
abstract class PlaceChange with _$PlaceChange {
  /// Creates a change.
  const factory({
    required PlaceCode place,
    required PlaceAccess before,
    required PlaceAccess after,
  }) = _PlaceChange;

  const new _();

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

/// A day on which what you can do changes.
@freezed
abstract class TimelineEntry with _$TimelineEntry {
  /// Creates an entry.
  const factory({
    /// First day of the new situation.
    required CalendarDate date,
    required List<TimelineCause> causes,

    /// Places with a different answer. Empty when other documents make up for
    /// it.
    required List<PlaceChange> changes,
  }) = _TimelineEntry;
}
