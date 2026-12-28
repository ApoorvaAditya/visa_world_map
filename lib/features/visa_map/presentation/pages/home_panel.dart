import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/countries_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/documents_notice.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/documents_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/plan_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/timeline_tab.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

enum _Tab { countries, documents, timeline, plan }

/// The panel over the map when no country is open.
class HomePanel extends HookWidget {
  /// Creates the panel.
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final tab = useState(_Tab.countries);
    final scroll = useScrollController();
    final l10n = context.l10n;
    return BlocBuilder<VisaMapBloc, VisaMapState>(
      builder: (context, state) => switch (state) {
        VisaMapLoading() || VisaMapFailed() => const SizedBox.shrink(),
        VisaMapReady(:final view) => Stack(
          children: [
            Positioned.fill(
              // The title scrolls too: the panel can be too low, and the text
              // too large, for one that stays.
              child: CustomScrollView(
                controller: scroll,
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        context.spacing.lg,
                        context.spacing.lg + 4,
                        context.spacing.lg,
                        context.spacing.md,
                      ),
                      child: switch (tab.value) {
                        _Tab.countries => _Headline(view),
                        _Tab.documents => _Title(
                          l10n.tabDocuments,
                          action: IconButton.filledTonal(
                            tooltip: l10n.addDocument,
                            icon: Icon(AppIcons.add.of(context)),
                            onPressed: () =>
                                const NewDocumentRoute().push<void>(context),
                          ),
                        ),
                        _Tab.timeline => _Title(l10n.tabTimeline),
                        _Tab.plan => _Title(l10n.planTitle),
                      },
                    ),
                  ),
                  const SliverToBoxAdapter(child: DocumentsNotice()),
                  switch (tab.value) {
                    _Tab.countries => CountriesTab(view: view),
                    _Tab.documents => DocumentsTab(view: view),
                    _Tab.timeline => TimelineTab(view: view),
                    _Tab.plan => PlanTab(view: view),
                  },
                  const SliverSafeArea(
                    top: false,
                    sliver: SliverToBoxAdapter(
                      child: SizedBox(height: GlassTabs.height),
                    ),
                  ),
                ],
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: GlassTabs<_Tab>(
                values: _Tab.values,
                selected: tab.value,
                labelOf: (value) => switch (value) {
                  _Tab.countries => l10n.tabCountries,
                  _Tab.documents => l10n.tabDocuments,
                  _Tab.timeline => l10n.tabTimeline,
                  _Tab.plan => l10n.tabPlan,
                },
                iconOf: (value) => switch (value) {
                  _Tab.countries => AppIcons.places,
                  _Tab.documents => AppIcons.documents,
                  _Tab.timeline => AppIcons.timeline,
                  _Tab.plan => AppIcons.plan,
                },
                onChanged: (value) {
                  tab.value = value;
                  if (scroll.hasClients) scroll.jumpTo(0);
                },
                action: AppIcons.search,
                actionLabel: l10n.searchPlaces,
                onAction: () => const SearchRoute().push<void>(context),
              ),
            ),
          ],
        ),
      },
    );
  }
}

class _Title extends StatelessWidget {
  const new(this.text, {this.action});

  final String text;
  final Widget? action;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: const BoxConstraints(minHeight: 48),
    child: Row(
      spacing: context.spacing.md,
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: Text(text, style: context.textTheme.headlineMedium),
          ),
        ),
        ?action,
      ],
    ),
  );
}

class _Headline extends StatelessWidget {
  const new(this.view);

  final MapView view;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final passports = view.passports;
    final hasRules = passports.any(
      (passport) => view.catalog.passports.containsKey(passport.issuer),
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
      label: l10n.headlineReachable(view.reachable, view.total),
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
            l10n.number(view.reachable),
            style: context.textTheme.displaySmall,
            // Large as it is. More would push the tabs out of sight.
            textScaler: MediaQuery.textScalerOf(context)
                .clamp(maxScaleFactor: 1.3),
          ),
          Flexible(
            // Each on a line of its own, so that neither ever breaks
            // elsewhere.
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.headlineTotal(view.total),
                  style: context.textTheme.titleMedium,
                ),
                Text(
                  l10n.headlineReachableCaption,
                  style: context.textTheme.titleMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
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
