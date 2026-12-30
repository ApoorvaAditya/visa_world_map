part of 'visa_map_bloc.dart';

/// What can happen to the map.
@freezed
sealed class VisaMapEvent with _$VisaMapEvent {
  /// Load the bundled data, or try again.
  const factory started() = VisaMapStarted;

  /// The user's documents are now [documents].
  const factory documentsChanged(IList<TravelDocument> documents) =
      VisaMapDocumentsChanged;

  /// Add [status] to the filter, or take it out.
  const factory filterToggled(AccessStatus status) = VisaMapFilterToggled;

  /// Show every place again.
  const factory filterCleared() = VisaMapFilterCleared;

  /// The app came back to the front: it may be another day by now.
  const factory resumed() = VisaMapResumed;
}
