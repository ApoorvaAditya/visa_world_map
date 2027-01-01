import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/favorites/domain/entities/favorites.dart';
import 'package:visa_world_map/features/favorites/presentation/bloc/favorites_bloc.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/access_bar.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/country_row.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/passport_button.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/place_search_field.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Every country in one row each, the favorite ones first, with filters that
/// are also the legend of the map. A sliver.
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
    final favorites = context.select<FavoritesBloc, Favorites>(
      (bloc) => bloc.state.inEffect,
    );
    final shown = [
      for (final place in sorted)
        if (view.shows(place.code)) place,
    ];
    final liked = [
      for (final place in shown)
        if (favorites.contains(place.code)) place,
    ];
    final others = [
      for (final place in shown)
        if (!favorites.contains(place.code)) place,
    ];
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
                ? AccessBar(countOf: view.countOf, filter: view.filter)
                : PassportButton(view: view),
          ),
        ),
        if (liked.isEmpty)
          CountryRows(places: shown, view: view)
        else ...[
          _Header(l10n.favoritesTitle),
          CountryRows(places: liked, view: view),
          // Without the others, no heading for them and no word that nothing
          // matches.
          if (others.isNotEmpty) ...[
            _Header(l10n.allCountriesTitle),
            CountryRows(places: others, view: view),
          ],
        ],
      ],
    );
  }
}

/// The name of a part of the list. A sliver.
class _Header extends StatelessWidget {
  const new(this.title);

  final String title;

  @override
  Widget build(BuildContext context) => SliverToBoxAdapter(
    child: Padding(
      padding: EdgeInsets.fromLTRB(
        context.spacing.lg,
        context.spacing.md,
        context.spacing.lg,
        context.spacing.xs,
      ),
      child: Semantics(
        header: true,
        child: Text(
          title,
          style: context.textTheme.titleMedium?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    ),
  );
}
