import 'dart:math' show max;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/drawer_scaffold.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';
import 'package:visa_world_map/features/travel_documents/presentation/widgets/documents_notice.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/map_overlay.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/countries_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/documents_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/map_ready_builder.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/more_tab.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/places_headline.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// The tabs of the bar.
enum _Tab { countries, documents, more }

/// The panel over the map when no other page is open.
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
      changeMapOverlay(
        context,
        (overlay) => overlay.wantsFilter.value = now == _Tab.countries,
      );
      // The others say how high they are.
      if (now == _Tab.countries) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) fillDrawer(context);
        });
      }
      return null;
    }, [tab.value]);
    return MapReadyBuilder(
      builder: (context, view) => Stack(
        children: [
          Positioned.fill(
            child: switch (tab.value) {
              _Tab.countries => _Page(
                controller: scroll,
                title: _Headline(view),
                content: CountriesTab(view: view),
              ),
              _Tab.documents => _Page(
                controller: scroll,
                isShort: true,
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
              _Tab.more => _Page(
                controller: scroll,
                isShort: true,
                title: _Title(l10n.tabMore),
                content: const _More(),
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
                _Tab.more => l10n.tabMore,
              },
              iconOf: (value) => switch (value) {
                _Tab.countries => AppIcons.places,
                _Tab.documents => AppIcons.documents,
                _Tab.more => AppIcons.more,
              },
              // Also when it is the one that shows: that leads back to its
              // start.
              onChanged: (next) {
                tab.value = next;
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

/// The list of More: each row opens a drawer. A sliver.
class _More extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) =>
      BlocBuilder<TravelDocumentsBloc, TravelDocumentsState>(
        builder: (context, documents) {
          final bloc = context.read<TravelDocumentsBloc>();
          // Each opens beside the globe, also when this list is pulled up.
          void open(Future<void> Function(BuildContext context) push) {
            uncoverGlobe(context);
            push(context).ignore();
          }

          return MoreTab(
            onTimeline: () => open(const TimelineRoute().push<void>),
            onPlan: () => open(const PlanRoute().push<void>),
            onTrip: () => open(const NewTripRoute().push<void>),
            onFriends: () => open(const FriendsRoute().push<void>),
            demo: documents.documentsMode,
            onDemoChanged: (isOn) => bloc.add(
              isOn
                  ? const TravelDocumentsEvent.demoStarted()
                  : const TravelDocumentsEvent.demoEnded(),
            ),
            onCopy: () => bloc.add(const TravelDocumentsEvent.demoCopied()),
          );
        },
      );
}

/// A tab that scrolls as a whole. Its title does too: the panel can be too low,
/// and the text too large, for one that stays.
class _Page extends StatelessWidget {
  const new({
    required this.title,
    required this.content,
    required this.controller,
    this.isShort = false,
  });

  final ScrollController controller;

  /// Whether the drawer goes no higher than what it holds. Half the screen is
  /// the least, so that the drawer does not jump from tab to tab there.
  final bool isShort;
  final Widget title;

  /// A sliver.
  final Widget content;

  @override
  Widget build(BuildContext context) {
    final page = Padding(
      padding: EdgeInsets.only(top: context.sizes.sheetGrip),
      child: CustomScrollView(
        controller: controller,
        primary: false,
        shrinkWrap: isShort,
        slivers: [
          SliverToBoxAdapter(child: _Top(title)),
          content,
          SliverToBoxAdapter(
            child: SizedBox(
              height:
                  context.mapTokens.tabBarHeight +
                  switch (MediaQuery.paddingOf(context).bottom) {
                    // The last card of a short page brings room of its own.
                    final edge when isShort => max(
                      0,
                      edge - context.spacing.xl,
                    ),
                    final edge => edge,
                  },
            ),
          ),
        ],
      ),
    );
    if (!isShort) return page;
    return Align(
      alignment: Alignment.topCenter,
      child: FitsDrawer(
        atLeast: MediaQuery.sizeOf(context).height * GlassSheet.halfFraction,
        child: page,
      ),
    );
  }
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
  const new(this.text, {this.action});

  final String text;
  final Widget? action;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: BoxConstraints(minHeight: context.sizes.control),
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
    return PlacesHeadline(
      count: view.shownCount,
      total: view.total,
      isFiltered: view.filter.isNotEmpty,
      isHeader: true,
    );
  }
}
