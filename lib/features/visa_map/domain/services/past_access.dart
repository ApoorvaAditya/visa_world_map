import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/timeline_entry.dart';

/// A time that is over, and the easiest way in during it. Both days count.
typedef PastAccess = ({AccessWay way, CalendarDate from, CalendarDate until});

/// How you could enter [place] before what holds today, the latest first.
///
/// Times without a way in are left out: you had no passport, or its rules are
/// not known. Like the timeline, it goes by the rules known today.
List<PastAccess> pastAccess(MapView view, PlaceCode place) {
  final periods = <PastAccess>[];
  var since = (date: view.today, access: PlaceAccess.notSet);
  void close(({CalendarDate date, PlaceAccess access}) next) {
    if (PlaceChange.between(
      place,
      before: since.access,
      after: next.access,
    ).isNone()) {
      return;
    }
    if (since.access.best.toNullable() case final AccessWay way) {
      periods.add((way: way, from: since.date, until: next.date.addDays(-1)));
    }
    since = next;
  }

  for (final entry in view.timeline.past) {
    close((
      date: entry.date,
      access: view.accessLater(entry.date)[place] ?? PlaceAccess.noData,
    ));
  }
  return periods.reversed.toList();
}
