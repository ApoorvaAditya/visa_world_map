import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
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

  /// To go there.
  destination,
}

/// Lets the user pick a country. `null` when they close it without picking.
Future<PlaceCode?> pickPlace(
  BuildContext context, {
  required VisaCatalog catalog,
  required PickerPurpose purpose,
}) => showModalBottomSheet<PlaceCode>(
  context: context,
  // Over the whole screen, also when asked from the drawer on the map.
  useRootNavigator: true,
  isScrollControlled: true,
  useSafeArea: true,
  showDragHandle: true,
  // Leaves some of the page visible, to tap on for closing.
  builder: (_) => FractionallySizedBox(
    heightFactor: 0.92,
    child: _PlacePicker(catalog: catalog, purpose: purpose),
  ),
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
          if (purpose == PickerPurpose.destination || place.issuesDocuments)
            place,
      ],
      [catalog, purpose, query.value, names, l10n],
    );
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
            child: PlaceSearchField(
              autofocus: true,
              onChanged: (text) => query.value = text,
            ),
          ),
          SizedBox(height: context.spacing.sm),
          Expanded(
            child: found.isEmpty
                ? Center(child: Text(l10n.searchEmpty))
                : ListView.builder(
                    itemCount: found.length,
                    itemBuilder: (context, index) {
                      final place = found[index];
                      return ListTile(
                        leading: PlaceFlag(place),
                        title: Text(names.nameOf(place.code)),
                        subtitle:
                            purpose == PickerPurpose.passport &&
                                !catalog.passports.containsKey(place.code)
                            ? Text(l10n.passportNoData)
                            : null,
                        onTap: () => Navigator.pop(context, place.code),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
