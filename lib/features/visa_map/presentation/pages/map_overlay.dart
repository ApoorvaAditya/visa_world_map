import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter/widgets.dart';
import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';

/// What drawers share with the map behind them while they show.
class MapOverlay extends InheritedWidget {
  /// Shares the notifiers.
  const new({
    required this.preview,
    required this.counted,
    required this.wantsFilter,
    required this.groupFilter,
    required super.child,
    super.key,
  });

  /// The day the map shows in place of today, while the timeline picks one.
  final ValueNotifier<Option<CalendarDate>> preview;

  /// What the filter counts in place of today: the places on the day of
  /// [preview], while the timeline picks one.
  final ValueNotifier<Option<IMap<PlaceCode, PlaceAccess>>> counted;

  /// Whether the tab that shows can use the filter over the globe.
  final ValueNotifier<bool> wantsFilter;

  /// Which ways in a comparison with friends shows. Empty shows everything.
  /// Apart from the filter of your own map: a group has other ways in.
  final ValueNotifier<ISet<AccessStatus>> groupFilter;

  /// The notifiers, without listening to them. `null` outside a map.
  static MapOverlay? maybeOf(BuildContext context) =>
      context.getInheritedWidgetOfExactType<MapOverlay>();

  @override
  bool updateShouldNotify(MapOverlay oldWidget) =>
      preview != oldWidget.preview ||
      counted != oldWidget.counted ||
      wantsFilter != oldWidget.wantsFilter ||
      groupFilter != oldWidget.groupFilter;
}

/// Changes the [MapOverlay] after this frame: the map is built before the
/// drawers, and must not change while they are.
void changeMapOverlay(
  BuildContext context,
  void Function(MapOverlay overlay) change,
) {
  final overlay = MapOverlay.maybeOf(context);
  if (overlay == null) return;
  WidgetsBinding.instance.addPostFrameCallback((_) => change(overlay));
}
