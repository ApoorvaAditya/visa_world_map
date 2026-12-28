import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/ui_style.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/world_outline.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/apple_globe.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/globe_aim.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/web_globe.dart';
import 'package:visa_world_map/l10n/l10n.dart';

/// The world as a globe, with a colour per place. Apple's own globe on iOS
/// and macOS, a similar one elsewhere.
class WorldMap extends HookWidget {
  /// Creates the globe.
  const new({
    required this.outline,
    required this.lit,
    required this.selected,
    required this.start,
    required this.turnTo,
    required this.covered,
    required this.onSelected,
    super.key,
  });

  /// The shapes.
  final WorldOutline outline;

  /// Colour per place. Places without one stay dark.
  final Map<PlaceCode, Color> lit;

  /// The place to outline and to turn to.
  final Option<PlaceCode> selected;

  /// What to show first.
  final Option<PlaceCode> start;

  /// Places to turn to without coming closer. A new set is a new wish; an
  /// empty one leaves the globe where it is.
  final Set<PlaceCode> turnTo;

  /// Edges that something else covers.
  final EdgeInsets covered;

  /// Called with the place under a tap, or with `None` for the sea.
  final ValueChanged<Option<PlaceCode>> onSelected;

  @override
  Widget build(BuildContext context) {
    final whole = useMemoized(
      () => GlobeAim.whole(outline, {?start.toNullable()}),
      [outline, start],
    );
    final aim = useRef(whole);
    useValueChanged<GlobeAim, void>(whole, (_, _) => aim.value = whole);
    useMemoized(() {
      if (turnTo.isNotEmpty) aim.value = GlobeAim.whole(outline, turnTo);
    }, [outline, turnTo]);
    // Closing a place leaves the globe where it is.
    useMemoized(
      () => selected
          .flatMap((code) => Option.fromNullable(outline.positions[code]))
          .map((position) => aim.value = GlobeAim.place(position)),
      [outline, selected],
    );
    return Semantics(
      // The list of countries says all of it in words.
      label: context.l10n.mapSemanticLabel,
      container: true,
      child: switch (UiStyle.of(context)) {
        UiStyle.apple => AppleGlobe(
          outline: outline,
          lit: lit,
          selected: selected,
          aim: aim.value,
          covered: covered,
          onSelected: onSelected,
        ),
        UiStyle.appleDrawn || UiStyle.material => WebGlobe(
          outline: outline,
          lit: lit,
          selected: selected,
          aim: aim.value,
          covered: covered,
          onSelected: onSelected,
        ),
      },
    );
  }
}
