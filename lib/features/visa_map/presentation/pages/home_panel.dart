import 'dart:math' show max;

import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoPage;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:go_router/go_router.dart' show NoTransitionPage;
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/drawer_scaffold.dart';
import 'package:visa_world_map/design_system/fading_text.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/friends/presentation/pages/friends_list.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';
import 'package:visa_world_map/features/travel_documents/presentation/widgets/documents_notice.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/map_overlay.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/countries_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/documents_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/flap_number.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/map_ready_builder.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/more_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/plan_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/timeline_tab.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// The tabs of the bar.
enum _Tab {
  countries(_Section.countries),
  documents(_Section.documents),
  more(_Section.more);

  new(this.first);

  /// What it opens with.
  final _Section first;
}

/// What the panel shows.
enum _Section {
  countries,
  documents,
  more,
  timeline,
  plan,
  friends;

  /// The tab it belongs to.
  _Tab get tab => switch (this) {
    countries => _Tab.countries,
    documents => _Tab.documents,
    more || timeline || plan || friends => _Tab.more,
  };
}

/// The panel over the map when no country is open.
class HomePanel extends HookWidget {
  /// Creates the panel.
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final section = useState(_Section.countries);
    final scroll = useScrollController();
    final l10n = context.l10n;
    useEffect(() {
      final now = section.value;
      changeMapOverlay(context, (overlay) {
        overlay.wantsFilter.value =
            now == _Section.countries || now == _Section.timeline;
        // The day of the timeline goes with it.
        if (now != _Section.timeline) {
          overlay.preview.value = const None();
          overlay.counted.value = const None();
        }
      });
      return null;
    }, [section.value]);
    final tab = section.value.tab;
    final back = section.value == tab.first
        ? null
        : () => section.value = tab.first;
    final body = MapReadyBuilder(
      builder: (context, view) => Stack(
        children: [
          Positioned.fill(
            child: switch (section.value) {
              _Section.countries => _Page(
                controller: scroll,
                title: _Headline(view),
                content: CountriesTab(view: view),
              ),
              _Section.documents => _Page(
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
              _Section.more ||
              _Section.timeline ||
              _Section.plan ||
              _Section.friends => _MorePages(
                section: section.value,
                view: view,
                scroll: scroll,
                onOpen: (next) => section.value = next,
              ),
            },
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: GlassTabs<_Tab>(
              values: _Tab.values,
              selected: tab,
              labelOf: (value) => switch (value) {
                _Tab.countries => l10n.tabCountries,
                _Tab.documents => l10n.tabDocuments,
                _Tab.more => l10n.tabMore,
              },
              iconOf: (value) => switch (value) {
                _Tab.countries => AppIcons.places,
                _Tab.documents => AppIcons.documents,
                _Tab.more => AppIcons.more,
              },
              // Also when it is the one that shows: that leads back to its
              // start.
              onChanged: (tab) {
                section.value = tab.first;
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
    return PopScope(
      canPop: back == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) back?.call();
      },
      child: body,
    );
  }
}

/// The list of More, and the page that was opened from it. That one slides in
/// over the list from the end side, and back out, also under a finger that
/// swipes from the edge.
class _MorePages extends StatelessWidget {
  const new({
    required this.section,
    required this.view,
    required this.scroll,
    required this.onOpen,
  });

  /// The page on top.
  final _Section section;
  final MapView view;

  /// Scrolls the list of More.
  final ScrollController scroll;

  /// Called with the page to go to.
  final ValueChanged<_Section> onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    void back() => onOpen(_Section.more);
    // The timeline shows no name: the day on the map is its title.
    Page<void> page(_Section section, Widget child, {String? name}) {
      final key = ValueKey(section);
      // It hides the one below.
      final opaque = ColoredBox(
        color: context.colorScheme.surfaceContainerLow,
        child: name == null
            ? child
            : Semantics(
                scopesRoute: true,
                namesRoute: true,
                explicitChildNodes: true,
                label: name,
                child: child,
              ),
      );
      return reduceMotion
          ? NoTransitionPage(key: key, child: opaque)
          : CupertinoPage(key: key, child: opaque);
    }

    final leading = DrawerIconButton(
      icon: AppIcons.back,
      label: l10n.backToMore,
      onPressed: back,
    );
    // The one around it belongs to the navigator with the drawers.
    return HeroControllerScope.none(
      child: Navigator(
        pages: [
          page(
            _Section.more,
            _Page(
              controller: scroll,
              title: _Title(l10n.tabMore),
              content: BlocBuilder<TravelDocumentsBloc, TravelDocumentsState>(
                builder: (context, documents) {
                  final bloc = context.read<TravelDocumentsBloc>();
                  return MoreTab(
                    onTimeline: () => onOpen(_Section.timeline),
                    onPlan: () => onOpen(_Section.plan),
                    onFriends: () => onOpen(_Section.friends),
                    demo: documents.documentsMode,
                    onDemoChanged: (isOn) => bloc.add(
                      isOn
                          ? const TravelDocumentsEvent.demoStarted()
                          : const TravelDocumentsEvent.demoEnded(),
                    ),
                    onCopy: () =>
                        bloc.add(const TravelDocumentsEvent.demoCopied()),
                  );
                },
              ),
            ),
          ),
          if (section == _Section.timeline)
            page(
              section,
              name: l10n.tabTimeline,
              Padding(
                padding: EdgeInsets.only(top: context.sizes.sheetGrip),
                child: TimelineTab(
                  view: view,
                  leading: leading,
                  notice: const DocumentsNotice(),
                ),
              ),
            ),
          if (section == _Section.plan)
            page(
              section,
              name: l10n.planTitle,
              _Page(
                title: _Title(l10n.planTitle, leading: leading),
                content: PlanTab(view: view),
              ),
            ),
          if (section == _Section.friends)
            page(
              section,
              name: l10n.friendsTitle,
              _Page(
                title: _Title(l10n.friendsTitle, leading: leading),
                content: const FriendsList(),
              ),
            ),
        ],
        // A swipe took it away.
        onDidRemovePage: (page) {
          if (page.key == ValueKey(section)) back();
        },
      ),
    );
  }
}

/// A tab that scrolls as a whole. Its title does too: the panel can be too low,
/// and the text too large, for one that stays.
class _Page extends StatelessWidget {
  const new({required this.title, required this.content, this.controller});

  final ScrollController? controller;
  final Widget title;

  /// A sliver.
  final Widget content;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(top: context.sizes.sheetGrip),
    child: CustomScrollView(
      controller: controller,
      primary: false,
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
  const new(this.text, {this.leading, this.action});

  final String text;
  final Widget? leading;
  final Widget? action;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: BoxConstraints(minHeight: context.sizes.control),
    child: Row(
      spacing: context.spacing.md,
      children: [
        ?leading,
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
          FlapNumber(
            // Always three tiles, so that the words next to it stay in place.
            NumberFormat('000', l10n.localeName).format(count),
            padding: max(0, 3 - '$count'.length),
            style: context.textTheme.displaySmall,
          ),
          Flexible(
            // Each on a line of its own, so that neither ever breaks
            // elsewhere.
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FadingText(total, style: context.textTheme.titleMedium),
                FadingText(
                  caption,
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
