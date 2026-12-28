import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/adaptive_buttons.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/drawer_route.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/services/document_impact.dart';
import 'package:visa_world_map/features/visa_map/domain/services/visa_advice.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/map_scene.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/map_banner.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/world_map.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/map_colors.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// The map on the whole screen, with drawers over it.
class MapPage extends HookWidget {
  /// Creates the page.
  const new({required this.scene, required this.drawers, super.key});

  /// What the map shows; `None` leaves it as it is.
  final Option<MapScene> scene;

  /// The navigator with the drawers.
  final Widget drawers;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<VisaMapBloc>();
    final shown = useRef<MapScene>(const MapScene.today());
    shown.value = scene.getOrElse(() => shown.value);
    final height = useValueNotifier(SheetHeight.half);
    final covered = useValueNotifier<double?>(null);
    useOnAppLifecycleStateChange((_, state) {
      if (state == AppLifecycleState.resumed) {
        bloc.add(const VisaMapEvent.resumed());
      }
    });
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
              VisaMapReady(:final view) => Stack(
                children: [
                  Positioned.fill(
                    child: ValueListenableBuilder(
                      valueListenable: covered,
                      builder: (context, covered, _) => _MapWithControls(
                        view: view,
                        scene: shown.value,
                        covered: covered,
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: DrawerHeights(
                      notifier: height,
                      covered: covered,
                      child: drawers,
                    ),
                  ),
                ],
              ),
            },
          ),
        ),
      ),
    );
  }
}

class _MapWithControls extends HookWidget {
  const new({required this.view, required this.scene, required this.covered});

  final MapView view;
  final MapScene scene;

  /// How much of the map the drawer over it covers. `null` until there is one.
  final double? covered;

  @override
  Widget build(BuildContext context) {
    final isAside = drawersStandAside(context);
    final size = MediaQuery.sizeOf(context);
    final palette = context.mapColors;
    // Apple's map stops everything for a moment when many countries change
    // colour, so that waits until the drawer has come to rest.
    final colored = useDebounced(scene, DrawerRoute.duration) ?? scene;
    final lit = useMemoized(() {
      final access = switch (colored) {
        // The filter belongs to the list of today.
        SceneToday() || SceneCountry() => {
          for (final MapEntry(key: code, value: access) in view.access.entries)
            if (view.shows(code)) code: access,
        },
        SceneLater(:final date) => view.accessLater(date),
        SceneWithVisa(:final issuer) => visaIdeaOf(view, issuer).match(
          () => view.access,
          (idea) => view.accessAfter(idea.changes.items),
        ),
        SceneDocument(:final id) => documentImpact(view, id).match(
          () => view.access,
          (impact) => switch (impact) {
            ImpactOnEverything() => view.access,
            ImpactOnPlaces(:final changes) => {
              for (final change in changes) change.place: change.after,
            },
          },
        ),
      };
      return {
        for (final MapEntry(key: code, value: access) in access.entries)
          code: ?access.status.colorIn(palette),
      };
    }, [colored, view, palette]);
    final turnTo = useMemoized(
      () => switch (scene) {
        SceneWithVisa(issuer: IssuerCountry(:final code)) => {code},
        SceneWithVisa(issuer: IssuerZone(:final zone)) => {
          ...?view.catalog.zones[zone],
        },
        SceneDocument(:final id) => {
          for (final document in view.documents)
            if (document.id == id && document is EntryDocument) document.issuer,
        },
        SceneToday() || SceneCountry() || SceneLater() => const <PlaceCode>{},
      },
      [scene, view.catalog, view.documents],
    );
    final banner = switch (scene) {
      SceneToday() || SceneCountry() => null,
      SceneLater(:final date) => context.l10n.previewBanner(
        date.label(context.l10n),
      ),
      SceneWithVisa(:final issuer) => issuer.mapLabel(
        context.l10n,
        context.placeNames,
      ),
      SceneDocument(:final id) => documentImpact(view, id).match(
        () => null,
        (impact) => switch (impact) {
          ImpactOnPlaces(:final document, changes: [_, ...]) =>
            context.l10n.impactBanner(
              document.inSentence(context.l10n, context.placeNames),
            ),
          ImpactOnPlaces() || ImpactOnEverything() => null,
        },
      ),
    };
    return Stack(
      children: [
        Positioned.fill(
          child: WorldMap(
            outline: view.data.outline,
            lit: lit,
            selected: switch (scene) {
              SceneCountry(:final code) => Some(code),
              SceneToday() ||
              SceneLater() ||
              SceneWithVisa() ||
              SceneDocument() => const None(),
            },
            start: view.documents.whereType<Passport>().firstOption.map(
              (passport) => passport.issuer,
            ),
            turnTo: turnTo,
            covered: isAside
                ? const EdgeInsetsDirectional.only(start: AppDrawer.asideWidth)
                      .resolve(Directionality.of(context))
                : EdgeInsets.only(
                    top: MediaQuery.paddingOf(context).top,
                    bottom: covered ?? size.height * GlassSheet.halfFraction,
                  ),
            onSelected: (code) => _select(context, code),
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
                    MapColors.space.withValues(alpha: 0.7),
                    MapColors.space.withValues(alpha: 0),
                  ],
                ),
              ),
            ),
          ),
        ),
        PositionedDirectional(
          start: isAside ? AppDrawer.asideWidth : 16,
          end: 16,
          top: 0,
          child: SafeArea(
            minimum: const EdgeInsets.only(top: 16),
            child: Row(
              spacing: context.spacing.sm,
              children: [
                Expanded(
                  child: banner == null
                      ? const SizedBox.shrink()
                      : MapBanner(banner),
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
      case SceneToday() || SceneLater() || SceneWithVisa() || SceneDocument():
        country.push<void>(context).ignore();
    }
  }
}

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
