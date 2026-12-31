part of 'travel_documents_bloc.dart';

/// Inputs to [TravelDocumentsBloc].
@freezed
sealed class TravelDocumentsEvent with _$TravelDocumentsEvent {
  /// Load the saved documents.
  const factory started() = TravelDocumentsStarted;

  /// Add [document], or replace the one with the same id.
  const factory saved(TravelDocument document) = TravelDocumentsSaved;

  /// Remove the document with [id].
  const factory deleted(UniqueId id) = TravelDocumentsDeleted;

  /// Start the demo, with no documents. The saved ones are not touched until
  /// it ends, and after that either.
  const factory demoStarted() = TravelDocumentsDemoStarted;

  /// Forget the demo and load the saved documents again.
  const factory demoEnded() = TravelDocumentsDemoEnded;

  /// Add the saved documents to the demo.
  const factory demoCopied() = TravelDocumentsDemoCopied;
}
