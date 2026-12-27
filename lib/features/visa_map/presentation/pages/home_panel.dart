import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/countries_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/documents_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/timeline_tab.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

enum _Tab { countries, documents, timeline }

/// The panel over the map when no country is open.
class HomePanel extends HookWidget {
  /// Creates the panel.
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final tab = useState(_Tab.countries);
    final l10n = context.l10n;
    return BlocBuilder<VisaMapBloc, VisaMapState>(
      builder: (context, state) => switch (state) {
        VisaMapLoading() || VisaMapFailed() => const SizedBox.shrink(),
        // One scroll view for everything: the panel can be too low, and the
        // text too large, for a header that stays.
        final VisaMapReady ready => CustomScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          slivers: [
            SliverList.list(
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    context.spacing.lg,
                    context.spacing.lg + 4,
                    context.spacing.lg,
                    context.spacing.md,
                  ),
                  child: _Headline(ready),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
                  child: GlassTabs<_Tab>(
                    values: _Tab.values,
                    selected: tab.value,
                    labelOf: (value) => switch (value) {
                      _Tab.countries => l10n.tabCountries,
                      _Tab.documents => l10n.tabDocuments,
                      _Tab.timeline => l10n.tabTimeline,
                    },
                    onChanged: (value) => tab.value = value,
                  ),
                ),
                SizedBox(height: context.spacing.md),
              ],
            ),
            SliverSafeArea(
              top: false,
              sliver: switch (tab.value) {
                _Tab.countries => CountriesTab(state: ready),
                _Tab.documents => DocumentsTab(state: ready),
                _Tab.timeline => TimelineTab(state: ready),
              },
            ),
          ],
        ),
      },
    );
  }
}

class _Headline extends StatelessWidget {
  const new(this.state);

  final VisaMapReady state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final passports = state.documents.whereType<Passport>().where(
      (passport) => passport.isValidOn(state.date),
    );
    final hasRules = passports.any(
      (passport) => state.catalog.passports.containsKey(passport.issuer),
    );
    if (passports.isEmpty || !hasRules) {
      return Semantics(
        header: true,
        child: Text(
          passports.isEmpty ? l10n.headlineWelcome : l10n.headlineNoRules,
          style: context.textTheme.headlineMedium,
        ),
      );
    }
    return Semantics(
      header: true,
      label: l10n.headlineReachable(state.reachable),
      excludeSemantics: true,
      child: Flex(
        direction: context.hasLargeText ? Axis.vertical : Axis.horizontal,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: context.hasLargeText
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        spacing: context.hasLargeText ? 0 : context.spacing.md,
        children: [
          Text(
            l10n.number(state.reachable),
            style: context.textTheme.displaySmall,
            // Large as it is. More would push the tabs out of sight.
            textScaler: MediaQuery.textScalerOf(context)
                .clamp(maxScaleFactor: 1.3),
          ),
          Flexible(
            child: Text(
              l10n.headlineReachableCaption(state.reachable),
              style: context.textTheme.titleMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Opens the form for the first passport.
///
/// Not an `AdaptiveButton`: a native view cannot sit on the glass sheet
/// without a visible edge.
class AddPassportButton extends StatelessWidget {
  /// Creates the button.
  const new({super.key});

  @override
  Widget build(BuildContext context) => FilledButton(
    onPressed: () =>
        const NewDocumentRoute(kind: DocumentKind.passport).push<void>(context),
    child: Text(context.l10n.addPassportButton),
  );
}
