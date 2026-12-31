import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/travel_documents/application/delete_travel_document.dart';
import 'package:visa_world_map/features/travel_documents/application/get_travel_documents.dart';
import 'package:visa_world_map/features/travel_documents/application/save_travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/failures/travel_documents_failure.dart';
import 'package:visa_world_map/features/travel_documents/domain/repositories/i_demo_travel_documents_repository.dart';

part 'travel_documents_bloc.freezed.dart';
part 'travel_documents_event.dart';
part 'travel_documents_state.dart';

/// The user's travel documents, provided above the router because both the
/// map and the document form use them.
///
/// Once loaded it is always [TravelDocumentsReady]: a failure keeps the last
/// good documents and exposes the failure for the UI to report. Until then a
/// failure leaves it [TravelDocumentsUnavailable].
///
/// The demo mode (ADR 0030) is the repository's: the use cases work on its
/// documents too, and each state says which they are.
@injectable
class TravelDocumentsBloc
    extends Bloc<TravelDocumentsEvent, TravelDocumentsState> {
  /// Creates the bloc. Dispatch [TravelDocumentsEvent.started] to load.
  new(
    this._getTravelDocuments,
    this._saveTravelDocument,
    this._deleteTravelDocument,
    this._repository,
  ) : super(const TravelDocumentsState.initial()) {
    on<TravelDocumentsEvent>(_onEvent, transformer: sequential());
  }

  final GetTravelDocuments _getTravelDocuments;
  final SaveTravelDocument _saveTravelDocument;
  final DeleteTravelDocument _deleteTravelDocument;
  final IDemoTravelDocumentsRepository _repository;

  Future<void> _onEvent(
    TravelDocumentsEvent event,
    Emitter<TravelDocumentsState> emit,
  ) => switch (event) {
    TravelDocumentsStarted() => _load(emit),
    TravelDocumentsSaved(:final document) => _apply(
      _saveTravelDocument(document),
      emit,
    ),
    TravelDocumentsDeleted(:final id) => _apply(
      _deleteTravelDocument(id),
      emit,
    ),
    TravelDocumentsDemoStarted() => _startDemo(emit),
    TravelDocumentsDemoEnded() =>
      _repository.mode.isDemo ? _load(emit) : Future.value(),
    TravelDocumentsDemoCopied() => switch (_repository.mode) {
      DocumentsMode.demoCanCopy => _apply(_repository.copyStored(), emit),
      DocumentsMode.stored || DocumentsMode.demo => Future.value(),
    },
  };

  /// Loads the saved documents, ending a demo. What a demo showed is not kept
  /// when they cannot be read: those are not the user's documents.
  Future<void> _load(Emitter<TravelDocumentsState> emit) {
    final wasDemo = _repository.mode.isDemo;
    _repository.endDemo();
    return _apply(
      _getTravelDocuments(const NoParams()),
      emit,
      keepOnFailure: !wasDemo,
    );
  }

  Future<void> _startDemo(Emitter<TravelDocumentsState> emit) async {
    await _repository.startDemo();
    await _apply(_getTravelDocuments(const NoParams()), emit);
  }

  Future<void> _apply(
    Future<Either<TravelDocumentsFailure, List<TravelDocument>>> result,
    Emitter<TravelDocumentsState> emit, {
    bool keepOnFailure = true,
  }) async {
    final previous = state;
    final outcome = await result;
    final mode = _repository.mode;
    emit(
      outcome.match(
        (failure) => switch (previous) {
          TravelDocumentsReady(:final documents) when keepOnFailure =>
            TravelDocumentsState.ready(
              documents,
              failure: Some(failure),
              mode: mode,
            ),
          TravelDocumentsInitial() ||
          TravelDocumentsUnavailable() ||
          TravelDocumentsReady() => TravelDocumentsState.unavailable(failure),
        },
        (documents) => TravelDocumentsState.ready(documents.lock, mode: mode),
      ),
    );
  }
}
