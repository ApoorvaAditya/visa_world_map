import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoSearchTextField;
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/ui_style.dart';
import 'package:visa_world_map/features/places/domain/entities/place.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Searches places by name.
class PlaceSearchField extends HookWidget {
  /// Creates the field.
  const new({required this.onChanged, this.focusNode, super.key});

  /// Called with what is typed.
  final ValueChanged<String> onChanged;

  /// Lets others open the keyboard again. It starts open.
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    final controller = useTextEditingController();
    final text = useValueListenable(controller).text;
    final scheme = context.colorScheme;
    final tokens = context.mapTokens;
    final radius = tokens.compactControl / 2;
    return switch (UiStyle.of(context)) {
      UiStyle.apple || UiStyle.appleDrawn => CupertinoSearchTextField(
        controller: controller,
        focusNode: focusNode,
        autofocus: true,
        autocorrect: false,
        onChanged: onChanged,
        placeholder: context.l10n.searchPlaces,
        // As high as the cross next to it, and round like Apple's fields of
        // glass.
        decoration: BoxDecoration(
          color: scheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(radius),
          // The thin bright edge of glass.
          border: Border.all(
            color: scheme.onSurface.withValues(alpha: tokens.glassEdgeOpacity),
            width: context.strokes.hairline,
          ),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: context.spacing.sm,
          vertical: tokens.searchPadding,
        ),
        prefixInsets: EdgeInsetsDirectional.only(start: tokens.searchIconInset),
        suffixInsets: EdgeInsetsDirectional.only(end: context.spacing.smPlus),
        itemColor: scheme.onSurfaceVariant,
        style: context.textTheme.bodyLarge,
        placeholderStyle: context.textTheme.bodyLarge?.copyWith(
          color: scheme.onSurfaceVariant,
        ),
      ),
      UiStyle.material => TextField(
        controller: controller,
        focusNode: focusNode,
        autofocus: true,
        autocorrect: false,
        textInputAction: TextInputAction.search,
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: context.l10n.searchPlaces,
          prefixIcon: Icon(AppIcons.search.of(context)),
          filled: true,
          fillColor: scheme.surfaceContainerHigh,
          isDense: true,
          contentPadding: EdgeInsets.symmetric(
            vertical: tokens.searchPaddingMaterial,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(radius)),
            borderSide: BorderSide.none,
          ),
          suffixIcon: text.isEmpty
              ? null
              : IconButton(
                  tooltip: context.l10n.searchClear,
                  icon: Icon(AppIcons.close.of(context)),
                  onPressed: () {
                    controller.clear();
                    onChanged('');
                  },
                ),
        ),
      ),
    };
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
                names.matchesFolded(place, wanted))
          place,
    ];
  }

  static String _shortName(Zone zone) => switch (zone) {
    Zone.schengen => 'schengen',
    Zone.eu => 'eu ue',
    Zone.gcc => 'gcc ccg',
  };
}
