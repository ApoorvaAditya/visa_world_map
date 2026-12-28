import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/home_panel.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/access_bar.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/country_row.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/place_search_field.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Every country in one row each, with filters that are also the legend of
/// the map. A sliver.
class CountriesTab extends HookWidget {
  /// Creates the tab.
  const new({required this.view, super.key});

  /// What the map shows.
  final MapView view;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final names = context.placeNames;
    final sorted = useMemoized(
      () => view.catalog.search('', names: names, l10n: l10n),
      [view.catalog, names, l10n],
    );
    return SliverMainAxisGroup(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              context.spacing.lg,
              0,
              context.spacing.lg,
              context.spacing.sm,
            ),
            child: view.passports.isNotEmpty
                ? AccessBar(view: view)
                : const Center(child: AddPassportButton()),
          ),
        ),
        CountryRows(
          places: [
            for (final place in sorted)
              if (view.shows(place.code)) place,
          ],
          view: view,
        ),
      ],
    );
  }
}
