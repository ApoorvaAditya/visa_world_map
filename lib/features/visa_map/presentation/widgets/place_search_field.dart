import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/places/domain/entities/place.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Searches places by name. Pulls the sheet up while typing.
class PlaceSearchField extends HookWidget {
  /// Creates the field.
  const new({required this.onChanged, this.autofocus = false, super.key});

  /// Called with what is typed.
  final ValueChanged<String> onChanged;

  /// Whether to start with the keyboard open.
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final controller = useTextEditingController();
    final text = useValueListenable(controller).text;
    return TextField(
      controller: controller,
      autofocus: autofocus,
      autocorrect: false,
      textInputAction: TextInputAction.search,
      onTap: () => const SheetHeightRequest(SheetHeight.full).dispatch(context),
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: context.l10n.searchPlaces,
        floatingLabelBehavior: FloatingLabelBehavior.never,
        prefixIcon: Icon(AppIcons.search.material),
        filled: true,
        fillColor: context.colorScheme.onSurface.withValues(alpha: 0.1),
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(vertical: 13),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        suffixIcon: text.isEmpty
            ? null
            : IconButton(
                tooltip: context.l10n.searchClear,
                icon: Icon(AppIcons.close.material),
                onPressed: () {
                  controller.clear();
                  onChanged('');
                },
              ),
      ),
    );
  }
}

/// Finds places in a catalog by what the user types.
extension PlaceSearch on VisaCatalog {
  /// Places that [query] finds, in alphabetical order. The name of a zone,
  /// such as "Schengen", finds its members.
  List<Place> search(
    String query, {
    required PlaceNames names,
    required AppLocalizations l10n,
  }) {
    final wanted = foldForSearch(query);
    // Two letters could be the start of anything.
    final members = {
      if (wanted.length > 2)
        for (final MapEntry(key: zone, value: codes) in zones.entries)
          if (startsAWord(
            foldForSearch('${_shortName(zone)} ${zone.label(l10n)}'),
            wanted,
          ))
            ...codes,
    };
    return [
      for (final code in names.sorted(places.keys))
        if (places[code] case final Place place
            when wanted.isEmpty ||
                members.contains(code) ||
                names.matches(place, query))
          place,
    ];
  }

  static String _shortName(Zone zone) => switch (zone) {
    Zone.schengen => 'schengen',
    Zone.eu => 'eu ue',
    Zone.gcc => 'gcc ccg',
  };
}
