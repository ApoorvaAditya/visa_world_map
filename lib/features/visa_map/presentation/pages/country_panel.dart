import 'dart:math' show max;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/drawer_scaffold.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/design_system/grouped_list.dart';
import 'package:visa_world_map/design_system/scroll_ink.dart';
import 'package:visa_world_map/features/favorites/presentation/bloc/favorites_bloc.dart';
import 'package:visa_world_map/features/favorites/presentation/l10n/favorites_presentation.dart';
import 'package:visa_world_map/features/places/domain/entities/place.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/places/presentation/widgets/place_flag.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/services/ease_suggestions.dart';
import 'package:visa_world_map/features/visa_map/domain/services/past_access.dart';
import 'package:visa_world_map/features/visa_map/domain/services/visa_advice.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/routes/map_route.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/fact_card.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/map_ready_builder.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/passport_button.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/status_mark.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/visa_comparison.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// The panel about one country: how to get in, and what would make it easier.
class CountryPanel extends StatelessWidget {
  /// Creates the panel for the place with [code].
  const new({required this.code, super.key});

  /// Which place; `None` when the address makes no sense.
  final Option<PlaceCode> code;

  @override
  Widget build(BuildContext context) => MapReadyBuilder(builder: _content);

  Widget _content(BuildContext context, MapView view) {
    final place = code
        .flatMap((code) => Option.fromNullable(view.catalog.places[code]))
        .toNullable();
    return FitsDrawer(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DrawerBar(
            action: place == null ? null : _FavoriteButton(place.code),
            child: _Title(place: place),
          ),
          Flexible(
            child: ScrollInk(
              child: ListView(
                shrinkWrap: true,
                padding: EdgeInsets.only(
                  left: context.spacing.md,
                  right: context.spacing.md,
                  bottom: max(
                    context.spacing.lg,
                    MediaQuery.paddingOf(context).bottom,
                  ),
                ),
                children: [
                  if (place == null)
                    Padding(
                      padding: EdgeInsets.all(context.spacing.md),
                      child: Text(context.l10n.unknownPlace),
                    )
                  else
                    _Details(place: place, view: view),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The star of the country with [code]. Reports when it cannot be saved.
class _FavoriteButton extends StatelessWidget {
  const new(this.code);

  final PlaceCode code;

  @override
  Widget build(BuildContext context) =>
      BlocConsumer<FavoritesBloc, FavoritesState>(
        listenWhen: (previous, current) => previous != current,
        listener: (context, state) {
          if (state case FavoritesReady(failure: Some(value: final failure))) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(content: Text(failure.message(context.l10n))),
              );
          }
        },
        builder: (context, state) {
          final isFavorite = state.inEffect.contains(code);
          return DrawerIconButton(
            icon: isFavorite ? AppIcons.favorited : AppIcons.favorite,
            label: isFavorite
                ? context.l10n.removeFavorite
                : context.l10n.addFavorite,
            onPressed: () =>
                context.read<FavoritesBloc>().add(FavoritesEvent.toggled(code)),
          );
        },
      );
}

class _Title extends StatelessWidget {
  const new({required this.place});

  final Place? place;

  @override
  Widget build(BuildContext context) => switch (place) {
    null => const SizedBox.shrink(),
    final Place place => DrawerHeading(
      context.placeNames.nameOf(place.code),
      picture: PlaceFlag(place, size: context.mapTokens.flagLarge),
    ),
  };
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
      () => VisaComparison.between(
        view,
        place.code,
      ).filter((comparison) => comparison.isWorthSaying),
      // The filter of the map does not matter here.
      [view.catalog, view.documents, view.today, place.code],
    );
    final past = useMemoized(() => pastAccess(view, place.code), [
      view.catalog,
      view.documents,
      view.today,
      place.code,
    ]);
    final ways = _distinctWays(access.ways, l10n, context.placeNames);
    final suggestions = <EaseSuggestion>{
      for (final suggestion in easeSuggestions(
        place: place.code,
        current: access.status,
        date: view.today,
        documents: view.documents,
        catalog: view.catalog,
      ))
        // The comparison already names the visas.
        ?(comparison.isNone() ? Some(suggestion) : suggestion.besidesNewVisas)
            .toNullable(),
    };
    final changes = [
      for (final entry in view.timeline.upcoming)
        if (entry.date.isAfter(view.today))
          ...entry.linesFor(place.code, l10n, context.placeNames),
    ];
    // Notes belong to the passport that gives the best way in.
    final notes = access.best
        .flatMap(
          (way) => switch (way) {
            RuleWay(:final passport) || PerkWay(:final passport) =>
              Option.fromNullable(view.catalog.passports[passport.issuer]),
            HomeWay() || CoveredWay() => const None(),
          },
        )
        .flatMap((rules) => rules.requirementOn(view.today, place.code))
        .match(() => const <String>[], (requirement) => requirement.notes);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(height: context.spacing.md),
        if (ways case [final best, ...final others]) ...[
          FactCard(
            tint: best.status.colorIn(context.mapColors),
            children: [_Way(way: best, date: view.today, isBest: true)],
          ),
          if (others.isNotEmpty)
            FactCard(
              title: l10n.otherWaysTitle,
              children: [
                for (final way in others)
                  _Way(
                    way: way,
                    date: view.today,
                    // Once is enough.
                    showsSource:
                        way.source(l10n, context.placeNames) !=
                        best.source(l10n, context.placeNames),
                  ),
              ],
            ),
        ] else if (view.endedPassport case Some(value: final ended))
          _Ended(ended, view: view)
        else ...[
          FactCard(
            children: [
              StatusLabel(access.status, style: context.textTheme.titleLarge),
            ],
          ),
          if (access.status == AccessStatus.notSet) PassportButton(view: view),
        ],
        // Nobody asks whether they may go home.
        if (ways case [final best, ...] when best is! HomeWay)
          GroupedSection(
            children: [
              GroupedRow(
                leading: Icon(AppIcons.calendar.of(context)),
                title: Text(l10n.tripTitle),
                trailing: Icon(AppIcons.forward.of(context)),
                onTap: () =>
                    TripRoute(code: place.code.value).push<void>(context),
              ),
            ],
          ),
        if (changes.isNotEmpty)
          FactCard(
            title: l10n.changesTitle,
            children: [
              for (final (:status, :reason, :effect) in changes)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: context.spacing.xs,
                  children: [
                    StatusLabel(
                      status,
                      text: reason,
                      style: context.textTheme.titleMedium,
                    ),
                    FactDetail(effect),
                  ],
                ),
            ],
          ),
        if (past.isNotEmpty)
          FactCard(
            title: l10n.pastTitle,
            children: [for (final period in past) _Past(period)],
          ),
        if (comparison case Some(value: final comparison))
          VisaComparisonCard(comparison, catalog: view.catalog),
        if (suggestions.isNotEmpty)
          FactCard(
            title: l10n.easierTitle,
            children: [
              for (final suggestion in suggestions) _Suggestion(suggestion),
            ],
          ),
        if (notes.isNotEmpty)
          FactCard(
            title: Localizations.localeOf(context).languageCode == 'en'
                ? l10n.notesTitle
                : l10n.notesTitleEnglish,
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
      ],
    );
  }
}

/// [ways] without those that read the same, such as the ones of a visa and its
/// renewal. The one whose document lasts longest stays.
List<AccessWay> _distinctWays(
  Iterable<AccessWay> ways,
  AppLocalizations l10n,
  PlaceNames names,
) {
  final distinct = <Object, AccessWay>{};
  for (final way in ways) {
    distinct.update(
      (way.label(l10n), way.stay, way.source(l10n, names), way.condition),
      (known) => _lastsLonger(way, known) ? way : known,
      ifAbsent: () => way,
    );
  }
  return distinct.values.toList();
}

bool _lastsLonger(AccessWay a, AccessWay b) =>
    switch ((_lastDayOf(a), _lastDayOf(b))) {
      (Some(value: final x), Some(value: final y)) => x.isAfter(y),
      (None(), Some()) => true,
      (_, None()) => false,
    };

/// The last day of the visa or permit that opens [way].
Option<CalendarDate> _lastDayOf(AccessWay way) => switch (way) {
  CoveredWay(:final document) || PerkWay(:final document) => document.expiry,
  HomeWay() || RuleWay() => const None(),
};

/// Stands in for the answer when no passport counts any more.
class _Ended extends StatelessWidget {
  const new(this.ended, {required this.view});

  final EndedPassport ended;
  final MapView view;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final passport = ended.passport;
    return FactCard(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: context.spacing.xs,
          children: [
            StatusLabel(
              AccessStatus.notSet,
              text: l10n.causeExpired(
                passport.inSentence(l10n, context.placeNames),
              ),
              style: context.textTheme.titleLarge,
            ),
            FactDetail(l10n.expiredOn(ended.lastDay.label(l10n))),
          ],
        ),
        PassportButton(view: view),
      ],
    );
  }
}

/// How long [way] lets you stay, and which documents it takes.
({String? stay, String? source}) _detailsOf(
  AccessWay way,
  AppLocalizations l10n,
  PlaceNames names,
) => switch (way) {
  // Its label already says that it is the passport.
  HomeWay() => (stay: null, source: null),
  CoveredWay() || RuleWay() || PerkWay() => (
    stay: way.stay.toNullable()?.label(l10n),
    source: way.source(l10n, names),
  ),
};

class _Way extends StatelessWidget {
  const new({
    required this.way,
    required this.date,
    this.isBest = false,
    this.showsSource = true,
  });

  final AccessWay way;

  /// The day shown.
  final CalendarDate date;
  final bool isBest;

  /// Whether to say which documents it takes.
  final bool showsSource;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final required = way.requiredValidity(l10n);
    final validity = way.validity(l10n, context.placeNames, date);
    final (:stay, :source) = _detailsOf(way, l10n, context.placeNames);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: context.spacing.xs,
      children: [
        StatusLabel(
          way.status,
          text: way.label(l10n),
          style: isBest
              ? context.textTheme.headlineSmall?.copyWith(
                  fontSize: context.mapTokens.bestWayText,
                )
              : context.textTheme.titleMedium,
        ),
        if (stay != null) Text(stay, style: context.textTheme.bodyLarge),
        if (source != null && showsSource) FactDetail(source),
        if (validity != null) FactDetail(validity),
        if (required != null) FactDetail(required),
        if (way.condition case Some(value: final condition))
          FactCondition(condition),
      ],
    );
  }
}

class _Past extends StatelessWidget {
  const new(this.period);

  final PastAccess period;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (:way, :from, :until) = period;
    final (:stay, :source) = _detailsOf(way, l10n, context.placeNames);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: context.spacing.xs,
      children: [
        StatusLabel(
          way.status,
          text: way.label(l10n),
          style: context.textTheme.titleMedium,
        ),
        if (stay != null) Text(stay, style: context.textTheme.bodyLarge),
        FactDetail(l10n.pastPeriod(from.label(l10n), until.label(l10n))),
        if (source != null) FactDetail(source),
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
        Text(
          l10n.easierItem(
            suggestion.accepts.label(l10n),
            joinOr(l10n, [
              for (final issuer in suggestion.issuers.items)
                issuer.label(l10n, names),
            ]),
          ),
          style: context.textTheme.titleMedium,
        ),
        StatusLabel(
          suggestion.status,
          text: [
            suggestion.status.label(l10n),
            ?suggestion.stay.toNullable()?.label(l10n),
          ].join(', '),
          style: context.textTheme.bodyLarge,
        ),
        if (suggestion.validity.label(l10n) case final String validity)
          FactDetail(validity),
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
          FactCondition(condition),
      ],
    );
  }
}
