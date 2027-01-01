import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/adaptive_buttons.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/drawer_route.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/friends/domain/entities/friend.dart';
import 'package:visa_world_map/features/friends/domain/services/compare_access.dart';
import 'package:visa_world_map/features/friends/presentation/bloc/friends_bloc.dart';
import 'package:visa_world_map/features/friends/presentation/l10n/friends_presentation.dart';
import 'package:visa_world_map/features/friends/presentation/widgets/group_filter.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/services/document_impact.dart';
import 'package:visa_world_map/features/visa_map/domain/services/visa_advice.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/map_overlay.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/map_scene.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/demo_pill.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/map_banner.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/status_filter.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/world_map.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/map_colors.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// The map on the whole screen, with drawers over it.
class MapPage extends HookWidget {
  /// Creates the page.
  const new({
    required this.scene,
    required this.drawers,
    this.isHome = false,
    this.isTimeline = false,
    super.key,
  });

  /// What the map shows; `None` leaves it as it is.
  final Option<MapScene> scene;

  /// Whether the home drawer is on top, with nothing over it.
  final bool isHome;

  /// Whether the page on top is the timeline, which picks the day on the map
  /// and uses the filter over it.
  final bool isTimeline;

  /// The navigator with the drawers.
  final Widget drawers;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<VisaMapBloc>();
    final shown = useRef<MapScene>(const MapScene.today());
    shown.value = scene.getOrElse(() => shown.value);
    final height = useValueNotifier(SheetHeight.half);
    final covered = useValueNotifier<double?>(null);
    final top = useValueNotifier<double?>(null);
    final preview = useValueNotifier<Option<CalendarDate>>(const None());
    final counted = useValueNotifier<Option<IMap<PlaceCode, PlaceAccess>>>(
      const None(),
    );
    final wantsFilter = useValueNotifier(true);
    final groupFilter = useValueNotifier<ISet<AccessStatus>>(
      const ISetConst({}),
    );
    useOnAppLifecycleStateChange((_, state) {
      if (state == AppLifecycleState.resumed) {
        bloc.add(const VisaMapEvent.resumed());
      }
    });
    // The day goes with its timeline.
    useEffect(() {
      if (!isHome) return null;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!context.mounted) return;
        preview.value = const None();
        counted.value = const None();
      });
      return null;
    }, [isHome]);
    Widget floating({
      required Key key,
      required Widget child,
      ValueListenable<bool>? isWanted,
      bool isAlwaysWanted = false,
    }) => ListenableBuilder(
      key: key,
      listenable: Listenable.merge([height, covered, top, isWanted]),
      builder: (context, child) => _FloatsOnDrawer(
        isShown:
            (isAlwaysWanted || (isWanted?.value ?? true)) &&
            height.value != SheetHeight.full,
        covered: covered.value,
        top: top.value,
        child: child,
      ),
      // Built apart: the drawer moves it at every frame, and all its buttons
      // would be built again each time.
      child: RepaintBoundary(child: child),
    );
    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Space is black in every theme.
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: MapColors.space,
        // The sheet makes room for the keyboard itself.
        resizeToAvoidBottomInset: false,
        body: BlocListener<TravelDocumentsBloc, TravelDocumentsState>(
          listener: (context, state) {
            if (state case TravelDocumentsReady(
              failure: Some(value: final failure),
            )) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(content: Text(failure.message(context.l10n))),
                );
            }
          },
          child: BlocBuilder<VisaMapBloc, VisaMapState>(
            builder: (context, state) => switch (state) {
              VisaMapLoading() => Center(
                child: CircularProgressIndicator(
                  semanticsLabel: context.l10n.loadingSemanticLabel,
                ),
              ),
              VisaMapFailed() => _LoadError(
                onRetry: () => bloc.add(const VisaMapEvent.started()),
              ),
              VisaMapReady(:final view) => MapOverlay(
                preview: preview,
                counted: counted,
                wantsFilter: wantsFilter,
                groupFilter: groupFilter,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: ListenableBuilder(
                        listenable: Listenable.merge([
                          covered,
                          preview,
                          groupFilter,
                        ]),
                        builder: (context, _) => _MapWithControls(
                          view: view,
                          scene: switch ((
                            shown.value,
                            isHome ? const None() : preview.value,
                          )) {
                            (SceneToday(), Some(value: final date)) =>
                              MapScene.later(date),
                            (final scene, _) => scene,
                          },
                          page: shown.value,
                          isPreview: isTimeline && preview.value.isSome(),
                          groupFilter: groupFilter.value,
                          covered: covered.value,
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: DrawerHeights(
                        notifier: height,
                        covered: covered,
                        top: top,
                        child: drawers,
                      ),
                    ),
                    if ((isHome || isTimeline) && view.passports.isNotEmpty)
                      floating(
                        key: const ValueKey(StatusFilter),
                        isWanted: wantsFilter,
                        isAlwaysWanted: isTimeline,
                        child: ValueListenableBuilder(
                          valueListenable: counted,
                          builder: (context, counted, _) => StatusFilter(
                            view: view,
                            counted: isTimeline ? counted.toNullable() : null,
                          ),
                        ),
                      ),
                    // Apart from the one above, which would otherwise fade
                    // with the numbers of another map. Always there, to fade
                    // out after its comparison has gone.
                    floating(
                      key: const ValueKey(GroupFilter),
                      child: _Fades(
                        // Not for the scene that stays behind a page which has
                        // none of its own.
                        child: switch (scene) {
                          Some(value: SceneFriends(:final ids)) => GroupFilter(
                            ids: ids,
                            view: view,
                            filter: groupFilter,
                          ),
                          _ => null,
                        },
                      ),
                    ),
                  ],
                ),
              ),
            },
          ),
        ),
      ),
    );
  }
}

/// Fades its child in, and back out. What follows another child of the same
/// kind takes its place at once.
class _Fades extends StatelessWidget {
  const new({required this.child});

  /// `null` while there is nothing to show.
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return AnimatedSwitcher(
      // Comes with the drawer it belongs to.
      duration: reduceMotion ? Duration.zero : context.motion.sheet,
      reverseDuration: reduceMotion ? Duration.zero : context.mapTokens.fade,
      layoutBuilder: (current, previous) => Stack(
        fit: StackFit.passthrough,
        children: [
          for (final each in [...previous, ?current])
            // On its way out it does nothing any more. Wrapped the same way
            // before, so that it keeps its state.
            IgnorePointer(
              key: each.key,
              ignoring: each != current,
              child: ExcludeSemantics(excluding: each != current, child: each),
            ),
        ],
      ),
      child: child ?? const SizedBox.shrink(key: ValueKey(_Fades)),
    );
  }
}

/// Keeps [child] just above the drawer. It rises with the drawer and fades as
/// it goes, so that it is gone before the drawer is full.
class _FloatsOnDrawer extends StatelessWidget {
  const new({
    required this.isShown,
    required this.covered,
    required this.top,
    required this.child,
  });

  /// Whether it is in sight: it goes away while the drawer is full.
  final bool isShown;

  /// How much of the map the drawer covers. `null` until there is one.
  final double? covered;

  /// Where the top of the drawer is right now. `null` until it says.
  final double? top;

  /// What floats there: the filters.
  final Widget? child;

  /// Part of the way from half to full after which it is out of sight.
  // not-a-token: a part of the drawer's rise, not a size
  static const double _goneAt = 0.6;

  @override
  Widget build(BuildContext context) {
    final isAside = drawersStandAside(context);
    final screen = MediaQuery.sizeOf(context).height;
    final half = covered ?? screen * GlassSheet.halfFraction;
    final edge = isAside ? null : top ?? half;
    final bottom = switch (edge) {
      null => MediaQuery.paddingOf(context).bottom + context.spacing.md,
      final edge => edge + context.spacing.sm,
    };
    // How far the drawer is on its way from half to full.
    final rise = switch (edge) {
      final edge? when edge > half =>
        ((edge - half) / (screen * GlassSheet.fullFraction - half)).clamp(
          0.0,
          1.0,
        ),
      _ => 0.0,
    };
    final followed = (1 - rise / _goneAt).clamp(0.0, 1.0);
    final isInSight = isShown && followed > 0;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return PositionedDirectional(
      start: isAside ? context.layout.sheetAsideWidth : 0,
      end: 0,
      bottom: bottom,
      child: IgnorePointer(
        ignoring: !isInSight,
        child: Opacity(
          opacity: followed,
          child: AnimatedOpacity(
            opacity: isShown ? 1 : 0,
            duration: reduceMotion ? Duration.zero : context.mapTokens.fade,
            child: ExcludeSemantics(excluding: !isInSight, child: child),
          ),
        ),
      ),
    );
  }
}

class _MapWithControls extends HookWidget {
  const new({
    required this.view,
    required this.scene,
    required this.page,
    required this.covered,
    required this.groupFilter,
    this.isPreview = false,
  });

  final MapView view;
  final MapScene scene;

  /// What the page on top is about: [scene], unless that is a day that the
  /// timeline picks.
  final MapScene page;

  /// Whether [scene] is a day that the timeline picks, which the filter
  /// applies to.
  final bool isPreview;

  /// Which ways in a comparison with friends shows. Empty shows everything.
  final ISet<AccessStatus> groupFilter;

  /// How much of the map the drawer over it covers. `null` until there is one.
  final double? covered;

  @override
  Widget build(BuildContext context) {
    final isAside = drawersStandAside(context);
    final size = MediaQuery.sizeOf(context);
    final isDemo = context.select<TravelDocumentsBloc, bool>(
      (bloc) => bloc.state.documentsMode.isDemo,
    );
    final palette = context.mapColors;
    final friends = switch (scene) {
      SceneFriends(:final ids) => context.select<FriendsBloc, IList<Friend>>(
        (bloc) => bloc.state.inEffect.withIds(ids),
      ),
      SceneToday() ||
      SceneCountry() ||
      SceneLater() ||
      SceneWithIdea() ||
      SceneDocument() => const IListConst<Friend>([]),
    };
    final comparer = context.read<AccessComparer>();
    final lit = useMemoized(() {
      final statuses = switch (scene) {
        SceneFriends() => NonEmptyList.fromList(friends.unlock).match(
          () => _statusesOf(view.access.unlockView),
          (friends) => {
            for (final MapEntry(key: code, value: way)
                in comparer.compare(view, friends).together.entries)
              if (groupFilter.isEmpty || groupFilter.contains(way)) code: way,
          },
        ),
        // The filter belongs to the list of today.
        SceneToday() || SceneCountry() => {
          for (final MapEntry(key: code, value: access) in view.access.entries)
            if (view.shows(code)) code: access.status,
        },
        SceneLater(:final date) when isPreview => {
          for (final MapEntry(key: code, value: access)
              in view.accessLater(date).entries)
            if (view.filter.isEmpty || access.groups.any(view.filter.contains))
              code: access.status,
        },
        SceneLater(:final date) => _statusesOf(
          view.accessLater(date).unlockView,
        ),
        SceneWithIdea(:final kind, :final issuer) => _statusesOf(
          ideaOf(view, kind, issuer).match(
            () => view.access.unlockView,
            (idea) => view.accessAfter(idea.changes.items).unlockView,
          ),
        ),
        SceneDocument(:final id) => documentImpact(view, id).match(
          () => _statusesOf(view.access.unlockView),
          (impact) => {
            for (final change in impact.changes)
              change.place: change.after.status,
          },
        ),
      };
      return {
        for (final MapEntry(key: code, value: status) in statuses.entries)
          code: ?status.colorIn(palette),
      };
    }, [scene, view, palette, isPreview, friends, groupFilter]);
    // Most days look like the one before. The globe is only painted again when
    // it gets another map.
    final painted = useRef(lit);
    if (!mapEquals(painted.value, lit)) painted.value = lit;
    final turnTo = useMemoized(
      () => switch (scene) {
        SceneWithIdea(issuer: IssuerCountry(:final code)) => {code},
        SceneWithIdea(issuer: IssuerZone(:final zone)) => {
          ...?view.catalog.zones[zone],
        },
        SceneDocument(:final id) => {
          for (final document in view.documents)
            if (document.id == id) document.issuer,
        },
        SceneToday() ||
        SceneCountry() ||
        SceneLater() ||
        SceneFriends() => const <PlaceCode>{},
      },
      [scene, view.catalog, view.documents],
    );
    final banner = switch (scene) {
      SceneToday() || SceneCountry() => null,
      SceneFriends() =>
        friends.isEmpty ? null : groupLabel(context.l10n, friends),
      SceneLater(:final date) => context.l10n.previewBanner(
        date.label(context.l10n),
      ),
      SceneWithIdea(:final kind, :final issuer) => kind.mapLabel(
        issuer,
        context.l10n,
        context.placeNames,
      ),
      SceneDocument(:final id) => documentImpact(view, id).match(
        () => null,
        (impact) => switch ((
          impact,
          impact.subject.inSentence(context.l10n, context.placeNames),
        )) {
          (DocumentImpact(:final changes), _) when changes.isEmpty => null,
          (ImpactInPast(), final document) => context.l10n.impactBannerPast(
            document,
          ),
          (ImpactOnEverything() || ImpactOnPlaces(), final document) =>
            context.l10n.impactBanner(document),
        },
      ),
    };
    return Stack(
      children: [
        Positioned.fill(
          child: _OnceSettled(
            page: page,
            child: WorldMap(
              outline: view.data.outline,
              lit: painted.value,
              selected: switch (scene) {
                SceneCountry(:final code) => Some(code),
                SceneToday() ||
                SceneLater() ||
                SceneWithIdea() ||
                SceneDocument() ||
                SceneFriends() => const None(),
              },
              start: view.documents.whereType<Passport>().firstOption.map(
                (passport) => passport.issuer,
              ),
              turnTo: turnTo,
              covered: isAside
                  ? EdgeInsetsDirectional.only(
                      start: context.layout.sheetAsideWidth,
                    ).resolve(Directionality.of(context))
                  : EdgeInsets.only(
                      top: MediaQuery.paddingOf(context).top,
                      bottom: covered ?? size.height * GlassSheet.halfFraction,
                    ),
              onSelected: (code) => _select(context, code),
            ),
          ),
        ),
        // Names on the globe must not run into the clock.
        PositionedDirectional(
          start: 0,
          end: 0,
          top: 0,
          height: MediaQuery.paddingOf(context).top + 40,
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    MapColors.space.withValues(
                      alpha: context.mapTokens.topShadeOpacity,
                    ),
                    MapColors.space.withValues(alpha: 0),
                  ],
                ),
              ),
            ),
          ),
        ),
        PositionedDirectional(
          start: isAside ? context.layout.sheetAsideWidth : context.spacing.md,
          end: context.spacing.md,
          top: 0,
          child: SafeArea(
            minimum: EdgeInsets.only(top: context.spacing.md),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: context.spacing.sm,
              children: [
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: context.spacing.sm,
                    children: [
                      // On top, where a full drawer leaves it in sight.
                      if (isDemo)
                        DemoPill(
                          onEnd: () => context.read<TravelDocumentsBloc>().add(
                            const TravelDocumentsEvent.demoEnded(),
                          ),
                        ),
                      _Fades(child: banner == null ? null : MapBanner(banner)),
                    ],
                  ),
                ),
                GlassIconButton(
                  icon: AppIcons.settings,
                  label: context.l10n.settingsOpenTooltip,
                  onPressed: () => const SettingsRoute().push<void>(context),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// Opens the country under a tap, in place of the one that is open.
  void _select(BuildContext context, PlaceCode code) {
    final country = CountryRoute(code: code.value);
    switch (scene) {
      case SceneCountry():
        country.replace(context);
      case SceneToday() ||
          SceneLater() ||
          SceneWithIdea() ||
          SceneDocument() ||
          SceneFriends():
        country.push<void>(context).ignore();
    }
  }
}

/// Keeps [child] as it was while the drawer of another [page] comes or goes.
///
/// Apple's globe is painted and turned on the thread that also moves what
/// lies on the drawer, which would jerk: on an iPhone, a third of its frames
/// came late.
class _OnceSettled extends HookWidget {
  const new({required this.page, required this.child});

  final MapScene page;
  final Widget child;

  /// Part of the time of a drawer that comes after which nobody sees it move.
  /// One that goes is fast until the end.
  // not-a-token: a part of a duration, not one of its own
  static const double _still = 0.7;

  @override
  Widget build(BuildContext context) {
    final wait = useAnimationController(
      duration:
          context.motion.sheet *
          switch (page) {
            SceneToday() => 1,
            SceneCountry() ||
            SceneLater() ||
            SceneWithIdea() ||
            SceneDocument() ||
            SceneFriends() => _still,
          },
      initialValue: 1,
    );
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    useValueChanged<MapScene, void>(page, (_, _) {
      if (!reduceMotion) wait.forward(from: 0).ignore();
    });
    final waits = useState(0);
    useEffect(() {
      void settle(AnimationStatus status) {
        if (status.isCompleted) waits.value++;
      }

      wait.addStatusListener(settle);
      return () => wait.removeStatusListener(settle);
    }, [wait]);
    final shown = useRef(child);
    if (!wait.isAnimating) shown.value = child;
    return shown.value;
  }
}

/// The status of every place of [access].
Map<PlaceCode, AccessStatus> _statusesOf(Map<PlaceCode, PlaceAccess> access) =>
    {
      for (final MapEntry(key: code, value: access) in access.entries)
        code: access.status,
    };

class _LoadError extends StatelessWidget {
  const new({required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Center(
    child: SingleChildScrollView(
      padding: EdgeInsets.all(context.spacing.lg),
      child: Column(
        spacing: context.spacing.md,
        children: [
          Text(
            context.l10n.mapLoadError,
            textAlign: TextAlign.center,
            style: context.textTheme.bodyLarge,
          ),
          AdaptiveButton(
            label: context.l10n.retryButtonLabel,
            onPressed: onRetry,
          ),
        ],
      ),
    ),
  );
}
