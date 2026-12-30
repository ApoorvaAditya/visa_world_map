import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/drawer_scaffold.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/travel_documents/presentation/widgets/documents_notice.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/map_overlay.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/countries_tab.dart';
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
    useEffect(() {
      final now = tab.value;
      changeMapOverlay(context, (overlay) {
        overlay.wantsFilter.value =
            now == _Tab.countries || now == _Tab.timeline;
        // The day of the timeline goes with it.
        if (now != _Tab.timeline) overlay.preview.value = const None();
      });
      return null;
    }, [tab.value]);
    return BlocBuilder<VisaMapBloc, VisaMapState>(
      builder: (context, state) => switch (state) {
        VisaMapLoading() || VisaMapFailed() => const SizedBox.shrink(),
        VisaMapReady(:final view) => Stack(
          children: [
            Positioned.fill(
              child: switch (tab.value) {
                // It scrolls both ways from today, so its title stays.
                _Tab.timeline => Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: GlassSheet.handleHeight),
                    _Top(_Title(l10n.tabTimeline)),
                    Expanded(child: TimelineTab(view: view)),
                  ],
                ),
                _Tab.countries => _Page(
                  controller: scroll,
                  title: _Headline(view),
                  content: CountriesTab(view: view),
                ),
                _Tab.documents => _Page(
                  controller: scroll,
                  title: _Title(
                    l10n.tabDocuments,
                    action: DrawerIconButton(
                      icon: AppIcons.add,
                      label: l10n.addDocument,
                      onPressed: () =>
                          const NewDocumentRoute().push<void>(context),
                    ),
                  ),
                  content: DocumentsTab(view: view),
                ),
                _Tab.plan => _Page(
                  controller: scroll,
                  title: _Title(l10n.planTitle, subtitle: l10n.planSubtitle),
                  content: PlanTab(view: view),
                ),
              },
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

/// A tab that scrolls as a whole. Its title does too: the panel can be too low,
/// and the text too large, for one that stays.
class _Page extends StatelessWidget {
  const new({
    required this.controller,
    required this.title,
    required this.content,
  });

  final ScrollController controller;
  final Widget title;

  /// A sliver.
  final Widget content;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: GlassSheet.handleHeight),
    child: CustomScrollView(
      controller: controller,
      slivers: [
        SliverToBoxAdapter(child: _Top(title)),
        content,
        const SliverSafeArea(
          top: false,
          sliver: SliverToBoxAdapter(child: SizedBox(height: GlassTabs.height)),
        ),
      ],
    ),
  );
}

/// The title of a tab, and below it what is wrong with the documents.
class _Top extends StatelessWidget {
  const new(this.title);

  final Widget title;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    mainAxisSize: MainAxisSize.min,
    children: [
      Padding(
        padding: EdgeInsets.fromLTRB(
          context.spacing.lg,
          context.spacing.sm,
          context.spacing.lg,
          context.spacing.md,
        ),
        child: title,
      ),
      const DocumentsNotice(),
    ],
  );
}

class _Title extends StatelessWidget {
  const new(this.text, {this.action, this.subtitle});

  final String text;
  final Widget? action;

  /// A line under the title that says what the tab is for.
  final String? subtitle;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: const BoxConstraints(minHeight: 48),
    child: Row(
      spacing: context.spacing.md,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Semantics(
                header: true,
                child: Text(text, style: context.textTheme.headlineMedium),
              ),
              if (subtitle case final subtitle?)
                Text(
                  subtitle,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
            ],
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
          passports.isEmpty
              ? view.endedPassport.match(
                  () => l10n.headlineWelcome,
                  (ended) => l10n.causeExpired(
                    ended.passport.inSentence(l10n, context.placeNames),
                  ),
                )
              : l10n.headlineNoRules,
          style: context.textTheme.headlineMedium,
        ),
      );
    }
    return Semantics(
      header: true,
      label: l10n.headlineReachable(
        view.reachable,
        view.total,
        view.reachableShare,
      ),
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
                  l10n.headlineTotal(view.total, view.reachableShare),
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
