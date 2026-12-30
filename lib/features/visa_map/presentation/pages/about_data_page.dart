import 'package:app_core/app_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/grouped_list.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/open_link.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Wikipedia's article on holding more than one citizenship.
final Option<HttpUrl> multipleCitizenship = HttpUrl.create(
  'https://en.wikipedia.org/wiki/Multiple_citizenship',
).toOption();

/// Where the visa rules and the map come from, under which licence, and what
/// they are not good for.
class AboutDataPage extends StatelessWidget {
  /// Creates the page.
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return GroupedPage(
      title: l10n.aboutSection,
      children: [
        // In line with the title, and as far from the first card as cards are
        // from each other.
        Padding(
          padding: EdgeInsets.only(
            left: context.spacing.sm,
            right: context.spacing.sm,
            bottom: context.spacing.xl,
          ),
          child: Text(
            l10n.aboutDisclaimer,
            style: context.textTheme.bodyLarge?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        const _Rules(),
        GroupedSection(
          header: l10n.aboutMap,
          footer: l10n.aboutBorders,
          children: [
            GroupedRow(
              title: Text(l10n.aboutShapes),
              subtitle: Text(l10n.aboutShapesSource),
            ),
            GroupedRow(
              title: Text(l10n.aboutGlobe),
              subtitle: Text(l10n.aboutGlobeSource),
            ),
          ],
        ),
        if (multipleCitizenship case Some(value: final url))
          GroupedSection(
            header: l10n.aboutReadingSection,
            children: [
              GroupedRow(
                title: Text(l10n.aboutCitizenship),
                subtitle: Text(l10n.aboutCitizenshipSource),
                trailing: Icon(AppIcons.link.of(context)),
                onTap: () => openLink(context, url),
              ),
            ],
          ),
      ],
    );
  }
}

/// The source of the rules for each passport. Nothing until they are loaded.
class _Rules extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<VisaMapBloc, VisaMapState>(
      builder: (context, state) => switch (state) {
        VisaMapReady(:final view) => GroupedSection(
          header: l10n.aboutRulesSection,
          footer: l10n.aboutRulesLicense,
          children: [
            for (final MapEntry(key: passport, value: rules)
                in view.catalog.passports.entries)
              GroupedRow(
                title: Text(
                  l10n.aboutRules(context.placeNames.nameOf(passport)),
                ),
                subtitle: Text(
                  l10n.aboutRulesSource(rules.source.date.label(l10n)),
                ),
                trailing: Icon(AppIcons.link.of(context)),
                onTap: () => openLink(context, rules.source.url),
              ),
          ],
        ),
        VisaMapLoading() || VisaMapFailed() => const SizedBox.shrink(),
      },
    );
  }
}
