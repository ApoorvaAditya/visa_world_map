import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/reminders/application/schedule_reminders.dart';
import 'package:visa_world_map/features/reminders/domain/services/plan_reminders.dart';
import 'package:visa_world_map/features/reminders/presentation/l10n/reminders_presentation.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/reminders_preference.dart';
import 'package:visa_world_map/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/l10n/l10n.dart';

/// Keeps the reminders of the phone in step with the documents, the day and
/// the language, while the app is open and they are turned on.
///
/// The documents of a demo leave them as they are: those come and go, and the
/// user's own still end.
class RemindersSync extends HookWidget {
  /// Creates the widget around [child].
  const new({required this.child, super.key});

  /// The app.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final names = context.placeNames;
    final isOn = context.select<SettingsBloc, bool>(
      (bloc) => switch (bloc.state) {
        SettingsReady(:final settings) =>
          settings.reminders == RemindersPreference.on,
        SettingsInitial() => false,
      },
    );
    final stored = context.select<TravelDocumentsBloc, IList<TravelDocument>?>(
      (bloc) => switch (bloc.state) {
        TravelDocumentsReady(:final documents, :final mode) when !mode.isDemo =>
          documents,
        TravelDocumentsReady() ||
        TravelDocumentsInitial() ||
        TravelDocumentsUnavailable() => null,
      },
    );
    // Not the view itself, which is another one after every filter.
    final shown = context
        .select<
          VisaMapBloc,
          ({IList<TravelDocument> documents, CalendarDate today})?
        >(
          (bloc) => switch (bloc.state) {
            VisaMapReady(:final view) => (
              documents: view.documents,
              today: view.today,
            ),
            VisaMapLoading() || VisaMapFailed() => null,
          },
        );
    // The map follows the documents a moment later. Until then, and when a
    // demo has just begun or ended, it may show others.
    final isInStep = shown != null && shown.documents == stored;
    useEffect(() {
      if (!isOn || !isInStep) return null;
      if (context.read<VisaMapBloc>().state case VisaMapReady(:final view)) {
        context
            .read<ScheduleReminders>()([
              for (final reminder in planReminders(view))
                reminder.note(l10n, names),
            ])
            .ignore();
      }
      return null;
    }, [isOn, isInStep, shown, l10n, names]);
    return child;
  }
}
