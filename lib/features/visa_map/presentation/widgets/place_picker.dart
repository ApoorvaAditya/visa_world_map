import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/places/presentation/widgets/place_flag.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/place_search_field.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Lets the user pick a country that issues documents. `null` when they
/// close it without picking.
Future<PlaceCode?> pickIssuer(
  BuildContext context, {
  required VisaCatalog catalog,
  required bool forPassport,
}) => showModalBottomSheet<PlaceCode>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  showDragHandle: true,
  // Leaves some of the page visible, to tap on for closing.
  builder: (_) => FractionallySizedBox(
    heightFactor: 0.92,
    child: _PlacePicker(catalog: catalog, forPassport: forPassport),
  ),
);

class _PlacePicker extends HookWidget {
  const new({required this.catalog, required this.forPassport});

  final VisaCatalog catalog;
  final bool forPassport;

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
      [catalog, query.value, names, l10n],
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
                            forPassport &&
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
