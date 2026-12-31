import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/drawer_scaffold.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/travel_documents/presentation/widgets/documents_notice.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/map_overlay.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/countries_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/documents_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/flap_number.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/map_ready_builder.dart';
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
    return MapReadyBuilder(
      builder: (context, view) => Stack(
        children: [
          Positioned.fill(
            child: switch (tab.value) {
              // It scrolls both ways from today, so its title stays.
              _Tab.timeline => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: context.sizes.sheetGrip),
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
    padding: EdgeInsets.only(top: context.sizes.sheetGrip),
    child: CustomScrollView(
      controller: controller,
      slivers: [
        SliverToBoxAdapter(child: _Top(title)),
        content,
        SliverSafeArea(
          top: false,
          sliver: SliverToBoxAdapter(
            child: SizedBox(height: context.mapTokens.tabBarHeight),
          ),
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
    constraints: BoxConstraints(minHeight: context.sizes.control),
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
    final isFiltered = view.filter.isNotEmpty;
    final count = view.shownCount;
    final share = view.shownShare;
    final total = l10n.headlineTotal(view.total, share);
    final caption = isFiltered
        ? l10n.headlineFilteredCaption
        : l10n.headlineReachableCaption;
    return Semantics(
      header: true,
      label: isFiltered
          ? l10n.headlineFiltered(count, view.total, share)
          : l10n.headlineReachable(count, view.total, share),
      excludeSemantics: true,
      child: Flex(
        direction: context.hasLargeText ? Axis.vertical : Axis.horizontal,
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: context.hasLargeText
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        spacing: context.hasLargeText ? 0 : context.spacing.md,
        children: [
          FlapNumber(l10n.number(count), style: context.textTheme.displaySmall),
          Flexible(
            // Each on a line of its own, so that neither ever breaks
            // elsewhere.
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Fading(
                  Text(
                    total,
                    key: ValueKey(total),
                    style: context.textTheme.titleMedium,
                  ),
                ),
                _Fading(
                  Text(
                    caption,
                    key: ValueKey(caption),
                    style: context.textTheme.titleMedium?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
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

/// A line that fades into its next words.
class _Fading extends StatelessWidget {
  const new(this.child);

  /// Keyed by its words.
  final Widget child;

  @override
  Widget build(BuildContext context) => AnimatedSwitcher(
    duration: MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : context.mapTokens.fade,
    layoutBuilder: (current, previous) => Stack(
      alignment: AlignmentDirectional.centerStart,
      children: [...previous, ?current],
    ),
    child: child,
  );
}
