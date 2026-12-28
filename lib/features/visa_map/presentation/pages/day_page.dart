import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/changes_page.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/place_changes.dart';
import 'package:visa_world_map/l10n/l10n.dart';

/// What changes on one day, while the globe shows that day.
class DayPage extends StatelessWidget {
  /// Creates the page of [date].
  const new(this.date, {super.key});

  /// The day; `None` when the address makes no sense.
  final Option<CalendarDate> date;

  @override
  Widget build(BuildContext context) => BlocBuilder<VisaMapBloc, VisaMapState>(
    builder: (context, state) => switch (state) {
      VisaMapLoading() || VisaMapFailed() => const SizedBox.shrink(),
      VisaMapReady(:final view) => _content(context, view),
    },
  );

  Widget _content(BuildContext context, MapView view) {
    final l10n = context.l10n;
    final names = context.placeNames;
    final entry = date.flatMap(view.timeline.on);
    final isPast = entry.match(
      () => false,
      (entry) => entry.isPastOn(view.today),
    );
    // With one reason it is said at the top, with several next to each place.
    final hasOneReason = entry.match(
      () => false,
      (entry) => entry.reasons.length == 1,
    );
    return ChangesPage(
      title: date.match(() => l10n.tabTimeline, (date) => date.label(l10n)),
      lines: entry.match(
        () => [l10n.dayWithoutChanges],
        (entry) => [
          entry.distance(l10n, view.today),
          if (hasOneReason)
            for (final reason in entry.reasons)
              reason.label(l10n, names, isPast: isPast),
          ?entry.note(l10n, isPast: isPast),
        ],
      ),
      sections: entry.match(
        () => const [],
        (entry) => [
          for (final MapEntry(key: kind, value: changes)
              in entry.changesByKind.entries)
            PlaceChangesSection(
              title: kind.counted(l10n, changes.length, isPast: isPast),
              changes: changes,
              catalog: view.catalog,
              reasonOf: hasOneReason
                  ? null
                  : (change) => entry
                        .reasonFor(change)
                        .map(
                          (r) => r.labelForPlace(l10n, names, isPast: isPast),
                        ),
            ),
        ],
      ),
    );
  }
}
