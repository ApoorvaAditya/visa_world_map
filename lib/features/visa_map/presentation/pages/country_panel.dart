import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/features/places/domain/entities/place.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/places/presentation/widgets/place_flag.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/services/ease_suggestions.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/localized_text.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/pages/home_panel.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/open_link.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/status_mark.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// The panel about one country: how to get in, and what would make it easier.
class CountryPanel extends StatelessWidget {
  /// Creates the panel for the place with [code].
  const new({required this.code, super.key});

  /// Code of the place, as it is in the address.
  final String code;

  @override
  Widget build(BuildContext context) => BlocBuilder<VisaMapBloc, VisaMapState>(
    builder: (context, state) => switch (state) {
      VisaMapLoading() || VisaMapFailed() => const SizedBox.shrink(),
      final VisaMapReady ready => _content(context, ready),
    },
  );

  Widget _content(BuildContext context, VisaMapReady state) {
    final place = PlaceCode.create(code.toUpperCase())
        .toOption()
        .flatMap((code) => Option.fromNullable(state.catalog.places[code]))
        .toNullable();
    return ListView(
      padding: EdgeInsets.only(
        left: context.spacing.md,
        right: context.spacing.md,
        top: context.spacing.md,
        bottom: MediaQuery.paddingOf(context).bottom + context.spacing.lg,
      ),
      children: [
        _Title(place: place),
        if (place == null)
          Padding(
            padding: EdgeInsets.all(context.spacing.md),
            child: Text(context.l10n.unknownPlace),
          )
        else
          _Details(place: place, state: state),
      ],
    );
  }
}

class _Title extends StatelessWidget {
  const new({required this.place});

  final Place? place;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      IconButton(
        tooltip: context.l10n.backToList,
        icon: const BackButtonIcon(),
        onPressed: () => const MapRoute().go(context),
      ),
      if (place case final Place place) ...[
        PlaceFlag(place, size: 32),
        SizedBox(width: context.spacing.sm),
        Expanded(
          child: Semantics(
            header: true,
            child: Text(
              context.placeNames.nameOf(place.code),
              style: context.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                height: 1.15,
              ),
            ),
          ),
        ),
      ],
    ],
  );
}

class _Details extends StatelessWidget {
  const new({required this.place, required this.state});

  final Place place;
  final VisaMapReady state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final access =
        state.access[place.code] ??
        const PlaceAccess(status: AccessStatus.noData, ways: []);
    final suggestions = easeSuggestions(
      place: place.code,
      current: access.status,
      date: state.date,
      documents: state.documents,
      catalog: state.catalog,
    );
    final changes = [
      for (final entry in state.timeline)
        for (final change in entry.changes)
          if (change.place == place.code && entry.date.isAfter(state.date))
            (entry.date, change.after),
    ];
    // Notes belong to the passport that gives the best way in.
    final rules = access.best
        .flatMap(
          (way) => switch (way) {
            RuleWay(:final passport) || PerkWay(:final passport) =>
              Option.fromNullable(state.catalog.passports[passport.issuer]),
            HomeWay() || CoveredWay() => const None(),
          },
        )
        .toNullable();
    final notes =
        rules
            ?.requirementOn(state.date, place.code)
            .match(() => const <String>[], (r) => r.notes) ??
        const <String>[];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(height: context.spacing.sm),
        if (access.ways case [final best, ...final others]) ...[
          _Way(way: best, isBest: true),
          if (others.isNotEmpty) _Heading(l10n.otherWaysTitle),
          for (final way in others) _Way(way: way),
        ] else
          _Item(
            child: StatusLabel(
              access.status,
              style: context.textTheme.titleLarge,
            ),
          ),
        if (access.status == AccessStatus.notSet)
          const Center(child: AddPassportButton()),
        if (changes.isNotEmpty) _Heading(l10n.changesTitle),
        for (final (date, after) in changes)
          _Item(
            child: StatusLabel(
              after.status,
              text: l10n.changeItem(
                date.label(l10n),
                [after.status.label(l10n), ?after.stayLabel(l10n)].join(', '),
              ),
            ),
          ),
        if (suggestions.isNotEmpty) _Heading(l10n.easierTitle),
        for (final suggestion in suggestions) _Suggestion(suggestion),
        if (notes.isNotEmpty) _Heading(l10n.notesTitle),
        for (final note in notes)
          _Item(
            // Read out as what it is, whatever the language of the app.
            child: Text(note, locale: const Locale('en')),
          ),
        if (rules case PassportRules(:final source))
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              icon: Icon(AppIcons.link.material),
              label: Text(l10n.aboutRulesSource(source.date.label(l10n))),
              onPressed: () => openLink(context, source.url),
            ),
          ),
        _Item(
          child: Text(
            l10n.aboutDisclaimer,
            style: context.textTheme.bodySmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}

class _Heading extends StatelessWidget {
  const new(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(
      context.spacing.sm,
      context.spacing.lg,
      context.spacing.sm,
      context.spacing.xs,
    ),
    child: Semantics(
      header: true,
      child: Text(text, style: context.textTheme.titleMedium),
    ),
  );
}

class _Item extends StatelessWidget {
  const new({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.symmetric(
      horizontal: context.spacing.sm,
      vertical: context.spacing.sm,
    ),
    child: child,
  );
}

class _Way extends StatelessWidget {
  const new({required this.way, this.isBest = false});

  final AccessWay way;
  final bool isBest;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final condition = switch (way) {
      PerkWay(:final perk) => perk.condition.toNullable(),
      HomeWay() || CoveredWay() || RuleWay() => null,
    };
    final minValidity = switch (way) {
      PerkWay(:final perk) => perk.minValidity.toNullable(),
      HomeWay() || CoveredWay() || RuleWay() => null,
    };
    final stay = switch (way) {
      HomeWay() => null,
      CoveredWay() || RuleWay() || PerkWay() => way.stay.toNullable(),
    };
    return _Item(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: context.spacing.xs,
        children: [
          StatusLabel(
            way.status,
            text: way.label(l10n),
            style: isBest
                ? context.textTheme.titleLarge
                : context.textTheme.titleMedium,
          ),
          if (stay != null)
            Text(stay.label(l10n), style: context.textTheme.bodyLarge),
          _Small(way.source(l10n, context.placeNames)),
          if (minValidity != null)
            _Small(l10n.minValidity(minValidity.label(l10n))),
          if (condition != null) _Condition(condition),
        ],
      ),
    );
  }
}

class _Suggestion extends StatelessWidget {
  const new(this.suggestion);

  final EaseSuggestion suggestion;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final names = context.placeNames;
    return _Item(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: context.spacing.xs,
        children: [
          StatusLabel(
            suggestion.status,
            text: [
              suggestion.status.label(l10n),
              ?suggestion.stay.toNullable()?.label(l10n),
            ].join(', '),
            style: context.textTheme.titleMedium,
          ),
          Text(
            l10n.easierItem(
              suggestion.accepts.label(l10n),
              joinOr(l10n, [
                for (final issuer in suggestion.issuers)
                  issuer.label(l10n, names),
              ]),
            ),
          ),
          if (suggestion.minValidity case Some(value: final period))
            _Small(l10n.minValidity(period.label(l10n))),
          if (suggestion.condition case Some(value: final condition))
            _Condition(condition),
        ],
      ),
    );
  }
}

class _Condition extends StatelessWidget {
  const new(this.text);

  final LocalizedText text;

  @override
  Widget build(BuildContext context) =>
      _Small(text.inLanguage(Localizations.localeOf(context).languageCode));
}

class _Small extends StatelessWidget {
  const new(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: context.textTheme.bodyMedium?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    ),
  );
}
