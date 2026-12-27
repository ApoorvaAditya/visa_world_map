import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/application/load_visa_map.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/timeline_entry.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/failures/visa_map_failure.dart';
import 'package:visa_world_map/features/visa_map/domain/services/access_on.dart';
import 'package:visa_world_map/features/visa_map/domain/services/build_timeline.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';

part 'visa_map_bloc.freezed.dart';
part 'visa_map_event.dart';
part 'visa_map_state.dart';

/// Combines the rules, the user's documents and a day into the map.
@injectable
class VisaMapBloc extends Bloc<VisaMapEvent, VisaMapState> {
  /// Creates the bloc.
  new(this._loadVisaMap, this._clock) : super(const VisaMapState.loading()) {
    on<VisaMapEvent>(_onEvent, transformer: sequential());
  }

  final LoadVisaMap _loadVisaMap;
  final Clock _clock;

  Future<void> _onEvent(VisaMapEvent event, Emitter<VisaMapState> emit) async {
    final current = state;
    switch (event) {
      case VisaMapStarted():
        emit(VisaMapState.loading(documents: current.documents));
        final result = await _loadVisaMap(const NoParams());
        emit(
          result.match(
            (failure) =>
                VisaMapState.failed(failure, documents: current.documents),
            (data) => _ready(data, current.documents),
          ),
        );
      case VisaMapDocumentsChanged(:final documents):
        emit(switch (current) {
          VisaMapLoading() => current.copyWith(documents: documents),
          VisaMapFailed() => current.copyWith(documents: documents),
          VisaMapReady(:final data) => _ready(
            data,
            documents,
            preview: current.preview,
            filter: current.filter,
          ),
        });
      case VisaMapPreviewed(:final date):
        if (current is VisaMapReady) {
          final preview = date.filter((day) => day.isAfter(current.today));
          emit(
            current.copyWith(
              preview: preview,
              access: accessOn(
                preview.getOrElse(() => current.today),
                current.documents,
                current.catalog,
              ),
            ),
          );
        }
      case VisaMapFilterToggled(:final status):
        if (current is VisaMapReady) {
          emit(
            current.copyWith(
              filter: current.filter.contains(status)
                  ? current.filter.difference({status})
                  : {...current.filter, status},
            ),
          );
        }
      case VisaMapResumed():
        if (current is VisaMapReady &&
            current.today != CalendarDate.of(_clock.now())) {
          emit(
            _ready(
              current.data,
              current.documents,
              preview: current.preview,
              filter: current.filter,
            ),
          );
        }
    }
  }

  VisaMapReady _ready(
    VisaMapData data,
    List<TravelDocument> documents, {
    Option<CalendarDate> preview = const None(),
    Set<AccessStatus> filter = const {},
  }) {
    final today = CalendarDate.of(_clock.now());
    final later = preview.filter((day) => day.isAfter(today));
    return VisaMapReady(
      data: data,
      documents: documents,
      today: today,
      preview: later,
      access: accessOn(later.getOrElse(() => today), documents, data.catalog),
      timeline: buildTimeline(today, documents, data.catalog),
      filter: filter,
    );
  }
}
