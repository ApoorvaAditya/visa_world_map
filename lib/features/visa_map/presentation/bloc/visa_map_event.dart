part of 'visa_map_bloc.dart';

/// What can happen to the map.
@freezed
sealed class VisaMapEvent with _$VisaMapEvent {
  /// Load the bundled data, or try again.
  const factory started() = VisaMapStarted;

  /// The user's documents are now [documents].
  const factory documentsChanged(List<TravelDocument> documents) =
      VisaMapDocumentsChanged;

  /// Show the map as of [date]; `None` goes back to today.
  const factory previewed(Option<CalendarDate> date) = VisaMapPreviewed;

  /// Add [status] to the filter, or take it out.
  const factory filterToggled(AccessStatus status) = VisaMapFilterToggled;

  /// The app came back to the front: it may be another day by now.
  const factory resumed() = VisaMapResumed;
}
