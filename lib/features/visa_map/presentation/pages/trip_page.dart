import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/design_system/app_icon.dart';
import 'package:visa_world_map/design_system/glass.dart';
import 'package:visa_world_map/design_system/grouped_list.dart';
import 'package:visa_world_map/features/places/domain/entities/place.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/places/presentation/widgets/place_flag.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/services/check_trip.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/trip.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/date_section.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/fact_card.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/map_ready_builder.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/passport_button.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/place_picker.dart';
import 'package:visa_world_map/features/visa_map/presentation/widgets/status_mark.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/theme_context.dart';

/// Asks for the days of a trip to a country, and says whether the documents
/// are good for all of it. Nothing about the trip is kept.
class TripPage extends StatelessWidget {
  /// Creates the page for the place with [code].
  const new({required this.code, super.key}) : _asks = false;

  /// Creates the page that asks for the place as well.
  const new anywhere({super.key}) : code = const None(), _asks = true;

  /// Which place; `None` when the address makes no sense, or the page asks.
  final Option<PlaceCode> code;

  final bool _asks;

  @override
  Widget build(BuildContext context) => MapReadyBuilder(
    builder: (context, view) => _asks
        ? _Trip(place: const None(), view: view)
        : code
              .flatMap((code) => Option.fromNullable(view.catalog.places[code]))
              .match(
                () => GroupedPage(
                  title: context.l10n.tripTitle,
                  children: [Text(context.l10n.unknownPlace)],
                ),
                (place) => _Trip(place: Some(place), view: view),
              ),
  );
}

class _Trip extends HookWidget {
  const new({required this.place, required this.view});

  /// How many years ahead a trip can be. Rules are not known much further.
  static const int _years = 5;

  /// Where the trip goes. `None` to ask for it.
  final Option<Place> place;
  final MapView view;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final to = useState(place);
    final arrival = useState<Option<CalendarDate>>(const None());
    final departure = useState<Option<CalendarDate>>(const None());
    final trip =
        Option.Do(
          ($) => (arrival: $(arrival.value), departure: $(departure.value)),
        ).flatMap(
          (days) => Trip.create(
            arrival: days.arrival,
            departure: days.departure,
          ).toOption(),
        );
    final last = view.today.addMonths(_years * 12);
    return GroupedPage(
      title: l10n.tripTitle,
      children: [
        GroupedSection(
          children: [
            GroupedRow(
              leading: to.value.map(PlaceFlag.new).toNullable(),
              title: Text(
                to.value.match(
                  () => l10n.fieldIssuerHint,
                  (place) => context.placeNames.nameOf(place.code),
                ),
              ),
              trailing: place.isNone()
                  ? Icon(AppIcons.choose.of(context))
                  : null,
              onTap: place.isNone()
                  ? () async {
                      final picked = await pickPlace(
                        context,
                        catalog: view.catalog,
                        purpose: PickerPurpose.trip,
                      );
                      to.value = Option.fromNullable(picked)
                          .flatMap(
                            (code) =>
                                Option.fromNullable(view.catalog.places[code]),
                          )
                          .alt(() => to.value);
                    }
                  : null,
            ),
          ],
        ),
        DateSection(
          header: l10n.tripArrival,
          addLabel: l10n.tripPickDate,
          date: arrival.value,
          first: view.today,
          last: last,
          today: view.today,
          onChanged: (day) {
            arrival.value = Some(day);
            departure.value = departure.value.filter(
              (last) => !last.isBefore(day),
            );
          },
        ),
        DateSection(
          header: l10n.tripDeparture,
          addLabel: l10n.tripPickDate,
          date: departure.value,
          first: arrival.value.getOrElse(() => view.today),
          last: last,
          today: view.today,
          onChanged: (day) => departure.value = Some(day),
        ),
        if ((to.value, trip) case (
          Some(value: final place),
          Some(value: final trip),
        ))
          Semantics(
            liveRegion: true,
            container: true,
            child: _Answer(place: place, view: view, trip: trip),
          ),
      ],
    );
  }
}

class _Answer extends HookWidget {
  const new({required this.place, required this.view, required this.trip});

  final Place place;
  final MapView view;
  final Trip trip;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final names = context.placeNames;
    // It comes below the questions, where half a drawer may end. After the
    // next frame: only then the drawer knows how high the page is with it.
    useEffect(() {
      final binding = WidgetsBinding.instance;
      binding.addPostFrameCallback((_) {
        binding
          ..addPostFrameCallback((_) {
            if (context.mounted) {
              const SheetHeightRequest(SheetHeight.full).dispatch(context);
            }
          })
          ..ensureVisualUpdate();
      });
      return null;
    }, const []);
    return switch (checkTrip(view, place.code, trip)) {
      TripWithoutPassport() => FactCard(
        children: [
          StatusLabel(
            AccessStatus.notSet,
            text: l10n.tripNoPassport(trip.arrival.label(l10n)),
            style: context.textTheme.titleLarge,
          ),
          PassportButton(view: view),
        ],
      ),
      TripUnknown() => FactCard(
        children: [
          StatusLabel(
            AccessStatus.noData,
            text: l10n.tripUnknown,
            style: context.textTheme.titleLarge,
          ),
        ],
      ),
      TripAnswered(:final ways, :final endsSoon) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FactCard(
            tint: ways.first.works
                ? ways.first.way.status.colorIn(context.mapColors)
                : null,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: context.spacing.xs,
                children: [
                  Text(
                    _verdict(ways.first, l10n),
                    style: context.textTheme.titleLarge,
                  ),
                  FactDetail(l10n.tripLength(trip.days)),
                ],
              ),
              _Way(ways.first),
              if (endsSoon case Some(value: (:final passport, :final lastDay)))
                Text(
                  l10n.tripEndsSoon(
                    passport.inSentence(l10n, names),
                    lastDay.label(l10n),
                  ),
                ),
              FactDetail(l10n.tripFootnote),
            ],
          ),
          if (_othersOf(ways.items, l10n, names) case final others
              when others.isNotEmpty)
            FactCard(
              title: l10n.otherWaysTitle,
              children: [for (final way in others) _Way(way)],
            ),
        ],
      ),
    };
  }
}

String _verdict(TripWay way, AppLocalizations l10n) => way.problems.isNotEmpty
    ? l10n.tripNotEnough
    : switch (way.way.status) {
        AccessStatus.home ||
        AccessStatus.noVisa ||
        AccessStatus.covered => l10n.tripEnough,
        AccessStatus.onArrival => l10n.tripEnoughOnArrival,
        AccessStatus.online => l10n.tripEnoughOnline,
        AccessStatus.embassy => l10n.tripNeedsVisa,
        AccessStatus.noData ||
        AccessStatus.notSet ||
        AccessStatus.restricted => l10n.tripClosed,
      };

/// All but the first way, without those that read the same as one before, such
/// as the ones of a visa and its renewal.
List<TripWay> _othersOf(
  Iterable<TripWay> ways,
  AppLocalizations l10n,
  PlaceNames names,
) {
  final shown = <Object>{};
  return [
    for (final trip in ways)
      if (shown.add((
        trip.way.label(l10n),
        trip.way.stay,
        trip.way.source(l10n, names),
        trip.way.condition,
      )))
        trip,
  ].skip(1).toList();
}

class _Way extends StatelessWidget {
  const new(this.trip);

  final TripWay trip;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final names = context.placeNames;
    final TripWay(:way, :problems) = trip;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: context.spacing.xs,
      children: [
        StatusLabel(
          way.status,
          text: way.label(l10n),
          style: context.textTheme.titleMedium,
        ),
        if (way.stay case Some(value: final stay)) Text(stay.label(l10n)),
        for (final problem in problems)
          Text(switch (problem) {
            TripTooLong(:final lastDay) => l10n.tripTooLong(
              lastDay.label(l10n),
            ),
            TripDocumentEnds(:final document, :final lastDay) =>
              l10n.tripDocumentEnds(
                document.inSentence(l10n, names),
                lastDay.label(l10n),
              ),
          }),
        // The label of your own country names the passport already.
        if (way is! HomeWay) FactDetail(way.source(l10n, names)),
        if (way.condition case Some(value: final condition))
          FactCondition(condition),
      ],
    );
  }
}
