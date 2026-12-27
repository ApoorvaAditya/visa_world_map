import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/places/domain/entities/place.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/places/presentation/widgets/place_flag.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/home_panel.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/access_bar.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/place_search_field.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/status_mark.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Every country in one line each, with filters that are also the legend of
/// the map. While searching, a field takes their place. A sliver.
class CountriesTab extends HookWidget {
  /// Creates the tab.
  const new({
    required this.view,
    required this.query,
    required this.onQueryChanged,
    super.key,
  });

  /// What the map shows.
  final MapView view;

  /// The name the user looks for, while they do.
  final Option<String> query;

  /// Called when they type, and with `None` when they are done searching.
  final ValueChanged<Option<String>> onQueryChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final names = context.placeNames;
    final found = useMemoized(
      () => view.catalog.search(
        query.getOrElse(() => ''),
        names: names,
        l10n: l10n,
      ),
      [view.catalog, query, names, l10n],
    );
    // A name finds a country whatever the filters say.
    final isSearching = query.isSome();
    final shown = isSearching
        ? found
        : found.where((place) => view.shows(place.code)).toList();
    final hasPassport = view.passports.isNotEmpty;
    final side = EdgeInsets.symmetric(horizontal: context.spacing.lg - 4);
    return SliverMainAxisGroup(
      slivers: [
        SliverList.list(
          children: [
            if (isSearching)
              Padding(
                padding: EdgeInsets.fromLTRB(
                  context.spacing.lg,
                  context.spacing.lg,
                  context.spacing.sm,
                  context.spacing.sm,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: PlaceSearchField(
                        autofocus: true,
                        onChanged: (text) => onQueryChanged(Some(text)),
                      ),
                    ),
                    TextButton(
                      onPressed: () => onQueryChanged(const None()),
                      child: Text(l10n.cancelButton),
                    ),
                  ],
                ),
              )
            else if (hasPassport)
              Padding(
                padding: side,
                child: AccessBar(view: view),
              )
            else
              Padding(
                padding: EdgeInsets.symmetric(vertical: context.spacing.sm),
                child: const Center(child: AddPassportButton()),
              ),
            SizedBox(height: context.spacing.sm),
            if (shown.isEmpty)
              Padding(
                padding: EdgeInsets.all(context.spacing.lg),
                child: Text(l10n.searchEmpty, textAlign: TextAlign.center),
              ),
          ],
        ),
        SliverList.separated(
          itemCount: shown.length,
          separatorBuilder: (context, _) => Divider(
            height: 1,
            thickness: 0.5,
            indent: context.spacing.lg + 52,
            endIndent: context.spacing.lg,
          ),
          itemBuilder: (context, index) => _CountryRow(
            place: shown[index],
            access: view.access[shown[index].code] ?? PlaceAccess.noData,
            showStatus: hasPassport,
          ),
        ),
      ],
    );
  }
}

class _CountryRow extends StatelessWidget {
  const new({
    required this.place,
    required this.access,
    required this.showStatus,
  });

  final Place place;
  final PlaceAccess access;
  final bool showStatus;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final stay = switch (access.status) {
      AccessStatus.home => null,
      AccessStatus.noVisa ||
      AccessStatus.covered ||
      AccessStatus.onArrival ||
      AccessStatus.online ||
      AccessStatus.embassy ||
      AccessStatus.restricted ||
      AccessStatus.noData ||
      AccessStatus.notSet => access.stayLabel(l10n),
    };
    return MergeSemantics(
      child: InkWell(
        onTap: () => CountryRoute(code: place.code.value).go(context),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 60),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: context.spacing.lg,
              vertical: context.spacing.sm,
            ),
            child: Row(
              children: [
                PlaceFlag(place),
                SizedBox(width: context.spacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.placeNames.nameOf(place.code),
                        style: context.textTheme.titleMedium,
                      ),
                      if (showStatus)
                        StatusLabel(
                          access.status,
                          text: access.hasCondition
                              ? l10n.statusWithCondition(
                                  access.status.label(l10n),
                                )
                              : null,
                        ),
                    ],
                  ),
                ),
                if (stay != null)
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.sizeOf(context).width * 0.34,
                    ),
                    child: Text(
                      stay,
                      textAlign: TextAlign.end,
                      style: context.textTheme.bodyMedium?.copyWith(
                        color: context.colorScheme.onSurfaceVariant,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
