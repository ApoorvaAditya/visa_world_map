import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/places/domain/entities/place.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/places/presentation/widgets/place_flag.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/home_panel.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/place_search_field.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/status_mark.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Every country in one line each, with search and filters. The filters are
/// also the legend of the map. A sliver.
class CountriesTab extends HookWidget {
  /// Creates the tab.
  const new({required this.state, super.key});

  /// What the map shows.
  final VisaMapReady state;

  @override
  Widget build(BuildContext context) {
    final query = useState('');
    final l10n = context.l10n;
    final names = context.placeNames;
    final found = useMemoized(
      () => state.catalog.search(query.value, names: names, l10n: l10n),
      [state.catalog, query.value, names, l10n],
    );
    final shown = found.where((place) => state.shows(place.code)).toList();
    final hasPassport = state.documents.any(
      (document) => document is Passport && document.isValidOn(state.date),
    );
    final side = EdgeInsets.symmetric(horizontal: context.spacing.md);
    return SliverMainAxisGroup(
      slivers: [
        SliverList.list(
          children: [
            if (hasPassport)
              // One line, so the list below keeps most of the sheet.
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: side,
                child: _Filters(state),
              )
            else
              Padding(
                padding: EdgeInsets.symmetric(vertical: context.spacing.sm),
                child: const Center(child: AddPassportButton()),
              ),
            SizedBox(height: context.spacing.sm),
            Padding(
              padding: side,
              child: PlaceSearchField(onChanged: (text) => query.value = text),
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
            indent: context.spacing.md + 52,
            endIndent: context.spacing.md,
          ),
          itemBuilder: (context, index) => _CountryRow(
            place: shown[index],
            access:
                state.access[shown[index].code] ??
                const PlaceAccess(status: AccessStatus.noData, ways: []),
            showStatus: hasPassport,
          ),
        ),
      ],
    );
  }
}

class _Filters extends StatelessWidget {
  const new(this.state);

  final VisaMapReady state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Row(
      spacing: context.spacing.sm,
      children: [
        for (final status in [AccessStatus.covered, ...AccessStatus.groups])
          if (state.countOf(status) case final count
              when count > 0 || state.filter.contains(status))
            Semantics(
              label: l10n.filterWithCount(status.label(l10n), count),
              button: true,
              selected: state.filter.contains(status),
              onTap: () => _toggle(context, status),
              excludeSemantics: true,
              child: FilterChip(
                avatar: Center(child: StatusDot(status)),
                showCheckmark: false,
                shape: const StadiumBorder(),
                padding: EdgeInsets.zero,
                labelPadding: const EdgeInsetsDirectional.only(
                  start: 2,
                  end: 10,
                ),
                selected: state.filter.contains(status),
                label: Text.rich(
                  TextSpan(
                    text: status.label(l10n),
                    children: [
                      const TextSpan(text: ' '),
                      TextSpan(
                        text: '$count',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontFeatures: [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ),
                ),
                onSelected: (_) => _toggle(context, status),
              ),
            ),
      ],
    );
  }

  void _toggle(BuildContext context, AccessStatus status) =>
      context.read<VisaMapBloc>().add(VisaMapEvent.filterToggled(status));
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
              horizontal: context.spacing.md,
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
                      if (showStatus) StatusLabel(access.status),
                    ],
                  ),
                ),
                if (stay != null)
                  Flexible(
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
