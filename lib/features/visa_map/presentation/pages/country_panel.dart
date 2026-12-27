import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/features/places/domain/entities/place.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/places/presentation/widgets/place_flag.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/services/ease_suggestions.dart';
import 'package:visa_world_map/features/visa_map/domain/services/visa_advice.dart';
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

  /// Which place; `None` when the address makes no sense.
  final Option<PlaceCode> code;

  @override
  Widget build(BuildContext context) => BlocBuilder<VisaMapBloc, VisaMapState>(
    builder: (context, state) => switch (state) {
      VisaMapLoading() || VisaMapFailed() => const SizedBox.shrink(),
      VisaMapReady(:final view) => _content(context, view),
    },
  );

  Widget _content(BuildContext context, MapView view) {
    final place = code
        .flatMap((code) => Option.fromNullable(view.catalog.places[code]))
        .toNullable();
    return ListView(
      padding: EdgeInsets.only(
        left: context.spacing.md,
        right: context.spacing.md,
        top: context.spacing.lg,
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
          _Details(place: place, view: view),
      ],
    );
  }
}

class _Title extends StatelessWidget {
  const new({required this.place});

  final Place? place;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: context.spacing.md,
    children: [
      if (place case final Place place) ...[
        PlaceFlag(place, size: 40),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Semantics(
              header: true,
              child: Text(
                context.placeNames.nameOf(place.code),
                style: context.textTheme.headlineMedium,
              ),
            ),
          ),
        ),
      ] else
        const Spacer(),
      IconButton.filledTonal(
        tooltip: context.l10n.backToList,
        icon: Icon(AppIcons.close.of(context)),
        onPressed: () => const MapRoute().go(context),
      ),
    ],
  );
}

class _Details extends HookWidget {
  const new({required this.place, required this.view});

  final Place place;
  final MapView view;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final access = view.access[place.code] ?? PlaceAccess.noData;
    final comparison = useMemoized(
      () => VisaComparison.between(view, place.code),
      // The filter of the map does not matter here.
      [view.catalog, view.documents, view.date, place.code],
    );
    final suggestions =
        easeSuggestions(
              place: place.code,
              current: access.status,
              date: view.date,
              documents: view.documents,
              catalog: view.catalog,
            )
            // The comparison already says so.
            .where((s) => comparison.isNone() || !s.isOnlyAboutNewVisas)
            .toList();
    final changes = [
      for (final entry in view.timeline)
        for (final change in entry.placeChanges)
          if (change.place == place.code && entry.date.isAfter(view.date))
            (entry.date, change.after),
    ];
    // Notes belong to the passport that gives the best way in.
    final rules = access.best
        .flatMap(
          (way) => switch (way) {
            RuleWay(:final passport) || PerkWay(:final passport) =>
              Option.fromNullable(view.catalog.passports[passport.issuer]),
            HomeWay() || CoveredWay() => const None(),
          },
        )
        .toNullable();
    final notes =
        rules
            ?.requirementOn(view.date, place.code)
            .match(() => const <String>[], (r) => r.notes) ??
        const <String>[];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(height: context.spacing.md),
        if (access.ways case [final best, ...final others]) ...[
          _Card(
            tint: best.status.colorIn(context.mapColors),
            children: [_Way(way: best, date: view.date, isBest: true)],
          ),
          if (others.isNotEmpty)
            _Card(
              title: l10n.otherWaysTitle,
              children: [
                for (final way in others) _Way(way: way, date: view.date),
              ],
            ),
        ] else
          _Card(
            children: [
              StatusLabel(access.status, style: context.textTheme.titleLarge),
            ],
          ),
        if (access.status == AccessStatus.notSet)
          const Center(child: AddPassportButton()),
        if (changes.isNotEmpty)
          _Card(
            title: l10n.changesTitle,
            children: [
              for (final (date, after) in changes)
                StatusLabel(
                  after.status,
                  text: l10n.changeItem(
                    date.label(l10n),
                    [
                      after.status.label(l10n),
                      ?after.stayLabel(l10n),
                    ].join(', '),
                  ),
                ),
            ],
          ),
        if (comparison case Some(value: final comparison))
          _Comparison(comparison),
        if (suggestions.isNotEmpty)
          _Card(
            title: l10n.easierTitle,
            children: [
              for (final suggestion in suggestions) _Suggestion(suggestion),
            ],
          ),
        if (notes.isNotEmpty)
          _Card(
            title: l10n.notesTitle,
            children: [
              for (final note in notes)
                // Read out as what it is, whatever the language of the app.
                Text(
                  note,
                  locale: const Locale('en'),
                  style: context.textTheme.bodyMedium,
                ),
            ],
          ),
        if (rules case PassportRules(:final source))
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              icon: Icon(AppIcons.link.of(context)),
              label: Text(l10n.aboutRulesSource(source.date.label(l10n))),
              onPressed: () => openLink(context, source.url),
            ),
          ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: context.spacing.sm),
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

/// A group of facts, with lines between them.
class _Card extends StatelessWidget {
  const new({required this.children, this.title, this.tint});

  final List<Widget> children;
  final String? title;

  /// Colours the card a little, for the answer itself.
  final Color? tint;

  @override
  Widget build(BuildContext context) {
    final onSurface = context.colorScheme.onSurface;
    return Padding(
      padding: EdgeInsets.only(bottom: context.spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: context.spacing.sm,
        children: [
          if (title case final title?)
            Padding(
              padding: EdgeInsets.only(
                left: context.spacing.sm,
                right: context.spacing.sm,
                top: context.spacing.sm,
              ),
              child: Semantics(
                header: true,
                child: Text(title, style: context.textTheme.titleMedium),
              ),
            ),
          DecoratedBox(
            decoration: ShapeDecoration(
              shape: RoundedSuperellipseBorder(
                borderRadius: BorderRadius.circular(22),
              ),
              color:
                  tint?.withValues(alpha: 0.2) ??
                  onSurface.withValues(alpha: 0.07),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (index, child) in children.indexed) ...[
                    if (index > 0)
                      Divider(
                        height: 1,
                        thickness: 0.5,
                        color: onSurface.withValues(alpha: 0.15),
                      ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      child: child,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Way extends StatelessWidget {
  const new({required this.way, required this.date, this.isBest = false});

  final AccessWay way;

  /// The day shown.
  final CalendarDate date;
  final bool isBest;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final required = switch (way) {
      PerkWay(:final perk) => perk.validity.label(l10n),
      HomeWay() || CoveredWay() || RuleWay() => null,
    };
    final validity = way.validity(l10n, context.placeNames, date);
    final stay = switch (way) {
      HomeWay() => null,
      CoveredWay() || RuleWay() || PerkWay() => way.stay.toNullable(),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: context.spacing.xs,
      children: [
        StatusLabel(
          way.status,
          text: way.label(l10n),
          style: isBest
              ? context.textTheme.headlineSmall?.copyWith(fontSize: 22)
              : context.textTheme.titleMedium,
        ),
        if (stay != null)
          Text(stay.label(l10n), style: context.textTheme.bodyLarge),
        _Small(way.source(l10n, context.placeNames)),
        if (validity != null) _Small(validity),
        if (required != null) _Small(required),
        if (way.condition case Some(value: final condition))
          _Condition(condition),
      ],
    );
  }
}

/// Which visa to get for this country: its own, or one that opens others on
/// the way.
class _Comparison extends StatelessWidget {
  const new(this.comparison);

  final VisaComparison comparison;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final names = context.placeNames;
    return _Card(
      title: l10n.compareTitle,
      children: [
        Text(switch (comparison.verdict) {
          OwnVisaOnline() => l10n.compareOwnOnline,
          OwnVisa() => l10n.compareOwn,
          OtherVisa(:final idea) => [
            l10n.compareOther(
              idea.issuer.visaLabel(l10n, names),
              idea.newBesides(comparison.place),
            ),
            if (idea
                .changeOf(comparison.place)
                .match(() => false, (change) => change.after.hasCondition))
              l10n.compareConditions,
          ].join(' '),
        }, style: context.textTheme.titleMedium),
        if (comparison.own case Some(value: final own))
          _Choice(
            idea: own,
            place: comparison.place,
            title: l10n.compareOwnTitle,
          ),
        for (final idea in comparison.others)
          _Choice(
            idea: idea,
            place: comparison.place,
            title: idea.issuer.visaLabel(l10n, names),
          ),
      ],
    );
  }
}

/// A visa that gets you into [place], and what else it does.
class _Choice extends StatelessWidget {
  const new({required this.idea, required this.place, required this.title});

  final VisaIdea idea;
  final PlaceCode place;
  final String title;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final way = idea.changeOf(place).flatMap((change) => change.after.best);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: context.spacing.xs,
      children: [
        Text(title, style: context.textTheme.titleMedium),
        // Its own visa is for here, so only another one has to say how.
        if (way case Some(value: final PerkWay way)) ...[
          StatusLabel(
            way.status,
            text: [
              way.label(l10n),
              ?way.stay.toNullable()?.label(l10n),
            ].join(', '),
          ),
          if (way.perk.validity.label(l10n) case final String validity)
            _Small(validity),
          if (way.condition case Some(value: final condition))
            _Condition(condition),
        ],
        _Small(idea.application.label(l10n)),
        _Small(l10n.compareBesides(idea.newBesides(place))),
      ],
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
    return Column(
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
              for (final issuer in suggestion.issuers.items)
                issuer.label(l10n, names),
            ]),
          ),
        ),
        if (suggestion.validity.label(l10n) case final String validity)
          _Small(validity),
        if (suggestion.tooShort case Some(
          value: (:final document, :final lastDay),
        ))
          Text(
            l10n.easierTooShort(
              document.inSentence(l10n, names),
              lastDay.label(l10n),
            ),
          ),
        if (suggestion.condition case Some(value: final condition))
          _Condition(condition),
      ],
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
