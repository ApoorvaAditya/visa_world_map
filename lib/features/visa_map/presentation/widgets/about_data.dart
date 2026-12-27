import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/grouped_list.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/open_link.dart';
import 'package:visa_world_map/l10n/l10n.dart';

/// Where the data comes from and what it is not good for.
class AboutData extends StatelessWidget {
  /// Creates the section.
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<VisaMapBloc, VisaMapState>(
      builder: (context, state) => GroupedSection(
        header: l10n.aboutSection,
        footer: l10n.aboutDisclaimer,
        children: [
          if (state case VisaMapReady(:final view))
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
          GroupedRow(
            title: Text(l10n.aboutMap),
            subtitle: Text(l10n.aboutMapSource),
          ),
        ],
      ),
    );
  }
}
