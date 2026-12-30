import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/places/domain/entities/place.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/places/presentation/widgets/place_flag.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/status_mark.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// [places] in one row each. A sliver.
class CountryRows extends StatelessWidget {
  /// Creates the rows.
  const new({required this.places, required this.view, super.key});

  /// Which places, in order.
  final List<Place> places;

  /// What the map shows.
  final MapView view;

  @override
  Widget build(BuildContext context) => places.isEmpty
      ? SliverPadding(
          padding: EdgeInsets.all(context.spacing.lg),
          sliver: SliverToBoxAdapter(
            child: Text(context.l10n.searchEmpty, textAlign: TextAlign.center),
          ),
        )
      : SliverList.separated(
          itemCount: places.length,
          separatorBuilder: (context, _) => Divider(
            height: context.strokes.divider,
            thickness: context.strokes.hairline,
            indent: context.spacing.lg + 52,
            endIndent: context.spacing.lg,
          ),
          itemBuilder: (context, index) => _CountryRow(
            place: places[index],
            access: view.access[places[index].code] ?? PlaceAccess.noData,
            showStatus: view.passports.isNotEmpty,
          ),
        );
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
    final name = Text(
      context.placeNames.nameOf(place.code),
      style: context.textTheme.titleMedium,
    );
    return MergeSemantics(
      // Read out as something to press, like the rows of Apple's lists.
      child: Semantics(
        button: true,
        child: InkWell(
          onTap: () => CountryRoute(code: place.code.value).push<void>(context),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: context.mapTokens.placeRow),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.spacing.lg,
                vertical: context.mapTokens.rowPadding,
              ),
              child: Row(
                children: [
                  PlaceFlag(place),
                  SizedBox(width: context.spacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: context.spacing.xxs,
                      children: [
                        // The stay shares a line with the name only, so the
                        // status has the whole width.
                        if (stay == null)
                          name
                        else
                          Flex(
                            direction: context.hasLargeText
                                ? Axis.vertical
                                : Axis.horizontal,
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: context.hasLargeText
                                ? CrossAxisAlignment.start
                                : CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            spacing: context.hasLargeText
                                ? 0
                                : context.spacing.md,
                            children: [
                              if (context.hasLargeText)
                                name
                              else
                                Expanded(child: name),
                              Text(
                                stay,
                                style: context.textTheme.bodyMedium?.copyWith(
                                  color: context.colorScheme.onSurfaceVariant,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                ),
                              ),
                            ],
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
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
