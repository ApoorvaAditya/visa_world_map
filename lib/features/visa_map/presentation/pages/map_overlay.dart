import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter/widgets.dart';
import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';

/// What the home drawer asks of the map behind it while it shows.
class MapOverlay extends InheritedWidget {
  /// Shares the notifiers.
  const new({
    required this.preview,
    required this.counted,
    required this.wantsFilter,
    required super.child,
    super.key,
  });

  /// The day the map shows in place of today, while the timeline picks one.
  final ValueNotifier<Option<CalendarDate>> preview;

  /// What the filter counts in place of today: the day under the finger while
  /// the timeline picks one. Ahead of [preview], for which the globe has to be
  /// painted again.
  final ValueNotifier<Option<IMap<PlaceCode, PlaceAccess>>> counted;

  /// Whether the tab that shows can use the filter over the globe.
  final ValueNotifier<bool> wantsFilter;

  /// The notifiers, without listening to them. `null` outside a map.
  static MapOverlay? maybeOf(BuildContext context) =>
      context.getInheritedWidgetOfExactType<MapOverlay>();

  @override
  bool updateShouldNotify(MapOverlay oldWidget) =>
      preview != oldWidget.preview ||
      counted != oldWidget.counted ||
      wantsFilter != oldWidget.wantsFilter;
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
