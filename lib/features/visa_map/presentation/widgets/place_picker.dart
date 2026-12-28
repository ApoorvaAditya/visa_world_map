import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/drawer_scaffold.dart';
import 'package:visa_world_map/design_system/scroll_ink.dart';
import 'package:visa_world_map/design_system/show_drawer.dart';
import 'package:visa_world_map/features/places/domain/entities/place.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/places/presentation/widgets/place_flag.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/place_search_field.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// What a country is picked for.
enum PickerPurpose {
  /// To say who issued a passport.
  passport,

  /// To say who issued a visa or permit.
  entryDocument,
}

/// Lets the user pick a country. `null` when they close it without picking.
Future<PlaceCode?> pickPlace(
  BuildContext context, {
  required VisaCatalog catalog,
  required PickerPurpose purpose,
}) => showDrawer(
  context,
  child: _PlacePicker(catalog: catalog, purpose: purpose),
);

class _PlacePicker extends HookWidget {
  const new({required this.catalog, required this.purpose});

  final VisaCatalog catalog;
  final PickerPurpose purpose;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final names = context.placeNames;
    final query = useState('');
    final found = useMemoized(
      () => [
        for (final place in catalog.search(
          query.value,
          names: names,
          l10n: l10n,
        ))
          if (place.issuesDocuments) place,
      ],
      [catalog, purpose, query.value, names, l10n],
    );
    return Column(
      children: [
        DrawerBar(
          child: PlaceSearchField(
            autofocus: true,
            onChanged: (text) => query.value = text,
          ),
        ),
        Expanded(
          child: ScrollInk(
            child: CustomScrollView(
              // Another word is another list, from its start.
              key: ValueKey(query.value),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              slivers: [
                if (found.isEmpty)
                  SliverPadding(
                    padding: EdgeInsets.all(context.spacing.lg),
                    sliver: SliverToBoxAdapter(
                      child: Text(
                        l10n.searchEmpty,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                else
                  SliverList.separated(
                    itemCount: found.length,
                    separatorBuilder: (context, _) => Divider(
                      height: 1,
                      thickness: 0.5,
                      indent: context.spacing.lg + 52,
                      endIndent: context.spacing.lg,
                    ),
                    itemBuilder: (context, index) {
                      final place = found[index];
                      return _PlaceRow(
                        place: place,
                        hasNoRules:
                            purpose == PickerPurpose.passport &&
                            !catalog.passports.containsKey(place.code),
                      );
                    },
                  ),
                SliverSafeArea(
                  top: false,
                  sliver: SliverToBoxAdapter(
                    child: SizedBox(
                      height: MediaQuery.viewInsetsOf(context).bottom,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _PlaceRow extends StatelessWidget {
  const new({required this.place, required this.hasNoRules});

  final Place place;

  /// Whether a passport of the place would leave the map empty.
  final bool hasNoRules;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: InkWell(
      onTap: () => Navigator.pop(context, place.code),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 52),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.spacing.lg,
            vertical: 10,
          ),
          child: Row(
            children: [
              PlaceFlag(place),
              SizedBox(width: context.spacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 2,
                  children: [
                    Text(
                      context.placeNames.nameOf(place.code),
                      style: context.textTheme.bodyLarge,
                    ),
                    if (hasNoRules)
                      Text(
                        context.l10n.passportNoData,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
