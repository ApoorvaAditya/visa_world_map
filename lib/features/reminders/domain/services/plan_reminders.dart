import 'package:visa_world_map/features/reminders/domain/entities/reminder.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/timeline_entry.dart';

/// What to remind the user of from [MapView.today] on, the earliest first.
///
/// A document is mentioned before its last day. Another day of the timeline is
/// when places get harder to enter without one ending: a visa has too little
/// time left for some of them, or countries change their rules.
List<Reminder> planReminders(MapView view) =>
    [
      for (final document in view.documents)
        if (document.expiry.toNullable() case final lastDay?)
          for (final lead in _leadsFor(document))
            Reminder.documentEnds(
              document: document,
              lastDay: lastDay,
              lead: lead,
            ),
      for (final entry in view.timeline.upcoming)
        if (entry case final AccessChanged change
            when !change.causes.items.any((cause) => cause is DocumentExpired))
          if (_harderIn(change) case final harder when harder > 0)
            Reminder.accessChanges(change: change, harder: harder),
    ].where((reminder) => !reminder.day.isBefore(view.today)).toList()..sort(
      (a, b) => a.day.compareTo(b.day),
    );

List<ReminderLead> _leadsFor(TravelDocument document) => switch (document) {
  Passport() => const [ReminderLead.sixMonths, ReminderLead.oneMonth],
  PermanentResidence() ||
  Visa() ||
  TransitVisa() ||
  ResidencePermit() => const [ReminderLead.oneMonth, ReminderLead.oneWeek],
};

int _harderIn(AccessChanged change) => change.changes.items
    .where((place) => place.kind == ChangeKind.harder)
    .length;
