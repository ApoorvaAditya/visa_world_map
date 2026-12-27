import 'package:app_responsive/app_responsive.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/adaptive_buttons.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/settings/presentation/routes/settings_route.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/preview_banner.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/world_map.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/map_colors.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// The map on the whole screen, with [panel] floating over it: a sheet on
/// narrow windows, a side panel on wide ones.
class MapPage extends HookWidget {
  /// Creates the page.
  const new({required this.selected, required this.panel, super.key});

  static const double _panelWidth = 400;

  /// Code of the country that [panel] is about, as it is in the address.
  final String? selected;

  /// What floats over the map.
  final Widget panel;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<VisaMapBloc>();
    // Turning a phone moves the globe to another layout. It must not start
    // again there.
    final mapKey = useMemoized(GlobalKey.new);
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
              final VisaMapReady ready => ResponsiveBuilder(
                builder: (context, window) =>
                    _layout(context, window, ready, mapKey),
              ),
            },
          ),
        ),
      ),
    );
  }

  Widget _layout(
    BuildContext context,
    WindowClass window,
    VisaMapReady state,
    GlobalKey mapKey,
  ) {
    final l10n = context.l10n;
    final code = Option.fromNullable(selected)
        .flatMap((raw) => PlaceCode.create(raw.toUpperCase()).toOption());
    final isWide = switch ((window.width, window.height)) {
      (WindowWidthClass.compact, _) => false,
      // A phone on its side has no height for a sheet.
      (WindowWidthClass.medium, WindowHeightClass.compact) => true,
      (WindowWidthClass.medium, _) => false,
      (
        WindowWidthClass.expanded ||
            WindowWidthClass.large ||
            WindowWidthClass.extraLarge,
        _,
      ) =>
        true,
    };
    Widget map({required EdgeInsets covered, required double controlsStart}) =>
        _MapWithControls(
          key: mapKey,
          state: state,
          selected: code,
          covered: covered,
          controlsStart: controlsStart,
        );
    if (!isWide) {
      return GlassSheet(
        handleLabel: l10n.sheetHandleLabel,
        heightLabelOf: (height) => switch (height) {
          SheetHeight.peek => l10n.sheetPeek,
          SheetHeight.half => l10n.sheetHalf,
          SheetHeight.full => l10n.sheetFull,
        },
        showing: code.toNullable(),
        behind: (height) => map(
          covered: EdgeInsets.only(
            top: MediaQuery.paddingOf(context).top,
            bottom: switch (height) {
              SheetHeight.peek => GlassSheet.peekHeight,
              SheetHeight.half || SheetHeight.full =>
                MediaQuery.sizeOf(context).height * GlassSheet.halfFraction,
            },
          ),
          controlsStart: 16,
        ),
        child: panel,
      );
    }
    return Stack(
      children: [
        Positioned.fill(
          child: map(
            covered: const EdgeInsetsDirectional.only(start: _panelWidth + 32)
                .resolve(Directionality.of(context)),
            controlsStart: _panelWidth + 32,
          ),
        ),
        PositionedDirectional(
          start: 0,
          top: 0,
          bottom: 0,
          width: _panelWidth + 32,
          child: SafeArea(
            minimum: const EdgeInsets.all(16),
            child: SolidPanel(child: panel),
          ),
        ),
      ],
    );
  }
}

class _MapWithControls extends HookWidget {
  const new({
    required this.state,
    required this.selected,
    required this.covered,
    required this.controlsStart,
    super.key,
  });

  final VisaMapReady state;
  final Option<PlaceCode> selected;
  final EdgeInsets covered;
  final double controlsStart;

  @override
  Widget build(BuildContext context) {
    final palette = context.mapColors;
    final lit = useMemoized(
      () => {
        for (final MapEntry(key: code, value: access) in state.access.entries)
          if (state.shows(code)) code: ?access.status.colorIn(palette),
      },
      [state.access, state.filter, palette],
    );
    return Stack(
      children: [
        Positioned.fill(
          child: WorldMap(
            outline: state.data.outline,
            lit: lit,
            selected: selected,
            start: state.documents.whereType<Passport>().firstOption.map(
              (passport) => passport.issuer,
            ),
            covered: covered,
            onSelected: (code) => code.match(
              () => const MapRoute().go(context),
              (code) => CountryRoute(code: code.value).go(context),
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
                    MapColors.space.withValues(alpha: 0.7),
                    MapColors.space.withValues(alpha: 0),
                  ],
                ),
              ),
            ),
          ),
        ),
        PositionedDirectional(
          start: controlsStart,
          end: 16,
          top: 0,
          child: SafeArea(
            minimum: const EdgeInsets.only(top: 16),
            child: Row(
              spacing: context.spacing.sm,
              children: [
                Expanded(
                  child: state.preview.match(
                    () => const SizedBox.shrink(),
                    (date) => PreviewBanner(date: date),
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
