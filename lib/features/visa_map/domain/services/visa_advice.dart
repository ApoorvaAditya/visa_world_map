import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/validity.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/timeline_entry.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/services/access_on.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';

part 'visa_advice.freezed.dart';

/// How you apply for a visa.
enum VisaApplication {
  /// On the internet.
  online,

  /// At an embassy or consulate.
  embassy;

  /// How you apply for the visa of a country that you enter as [status] says.
  /// `None` when you need none, or the rules do not say.
  static Option<VisaApplication> forStatus(AccessStatus status) =>
      switch (status) {
        AccessStatus.online => const Some(online),
        AccessStatus.embassy => const Some(embassy),
        AccessStatus.home ||
        AccessStatus.noVisa ||
        AccessStatus.covered ||
        AccessStatus.onArrival ||
        AccessStatus.restricted ||
        AccessStatus.noData ||
        AccessStatus.notSet => const None(),
      };
}

/// A visa that you do not have, and what it would change.
///
/// `copyWith` is disabled: everything follows from the rules.
@Freezed(copyWith: false)
abstract class VisaIdea with _$VisaIdea {
  const new _();

  const factory _internal({
    /// Whose visa: a country, or a zone that shares one.
    required Issuer issuer,
    required VisaApplication application,

    /// Every place that gets easier with a multiple-entry visa.
    required NonEmptyList<PlaceChange> changes,

    /// How many places are new with a visa for a single entry.
    required int newWithSingleEntry,

    /// Members of the zone whose visas open fewer new places than this.
    required List<PlaceCode> lessFrom,
  }) = _VisaIdea;

  VisaIdea _withLessFrom(List<PlaceCode> members) => VisaIdea._internal(
    issuer: issuer,
    application: application,
    changes: changes,
    newWithSingleEntry: newWithSingleEntry,
    lessFrom: members,
  );

  /// Places that you cannot enter without an embassy visit today.
  List<PlaceChange> get newPlaces => [
    for (final change in changes.items)
      if (change.isOpening) change,
  ];

  /// The new places that the visa is not for.
  List<PlaceChange> get newPlacesBeyond => [
    for (final change in newPlaces)
      if (change.after.status != AccessStatus.covered) change,
  ];

  /// How many places you can already enter, but not as easily.
  int get easierPlaces => changes.items.length - newPlaces.length;

  /// How many of the new places ask for something the app cannot check.
  int get newWithCondition =>
      newPlaces.where((change) => change.after.hasCondition).length;

  /// How many places are new, not counting [place].
  int newBesides(PlaceCode place) =>
      newPlaces.where((change) => change.place != place).length;

  /// What it changes for [place].
  Option<PlaceChange> changeOf(PlaceCode place) =>
      changes.items.where((change) => change.place == place).firstOption;
}

/// Visas that open more than the country that issues them, those that open
/// the most new places first.
///
/// It counts on visas that are valid for long enough. Whether you would get
/// one, and what it costs, is not in the rules.
List<VisaIdea> visaIdeas(MapView view) {
  final issuers = <Issuer, List<PlaceCode>>{};
  for (final code in view.catalog.issuersThatOpenMore(view.passports)) {
    final issuer = view.catalog
        .sharedVisaZone(code)
        .match(() => Issuer.country(code), Issuer.zone);
    issuers.putIfAbsent(issuer, () => []).add(code);
  }
  return [
        for (final MapEntry(key: issuer, value: members) in issuers.entries)
          if (_ideaFor(view, issuer, members) case Some(value: final idea))
            idea,
      ]
      .where(
        (idea) => idea.changes.items.any(
          (change) => idea.issuer != Issuer.country(change.place),
        ),
      )
      .toList()
      .sortWith((idea) => idea, _mostNewFirst);
}

/// The [visaIdeas] worth planning for: those that open more than what the visa
/// itself is for, which is a country with its territories, or a zone.
List<VisaIdea> visasToPlan(MapView view) => [
  for (final idea in visaIdeas(view))
    if (idea.newPlacesBeyond.isNotEmpty) idea,
];

/// The one of [visaIdeas] from [issuer], if there is one.
Option<VisaIdea> visaIdeaOf(MapView view, Issuer issuer) =>
    visaIdeas(view).where((idea) => idea.issuer == issuer).firstOption;

final Order<VisaIdea> _mostNewFirst = Order.from((a, b) {
  final byNew = b.newPlaces.length.compareTo(a.newPlaces.length);
  return byNew != 0 ? byNew : b.easierPlaces.compareTo(a.easierPlaces);
});

/// What to do to get into a place.
@freezed
sealed class VisaVerdict with _$VisaVerdict {
  /// Apply for its own visa, on the internet: no other visa is less trouble.
  const factory ownOnline() = OwnVisaOnline;

  /// Apply for its own visa at an embassy: no other one lets you in and opens
  /// more.
  const factory own() = OwnVisa;

  /// Apply for another visa: it lets you in too, and opens more.
  const factory other(VisaIdea idea) = OtherVisa;
}

/// The visas that would let you into a place that asks you to apply for one.
///
/// `copyWith` is disabled: the [verdict] follows from the rest.
@Freezed(copyWith: false)
abstract class VisaComparison with _$VisaComparison {
  const new _();

  const factory _internal({
    required PlaceCode place,

    /// The visa of the place itself. `None` when it issues none, such as a
    /// territory of another country.
    required Option<VisaIdea> own,

    /// Other visas that make it easier, the easiest way in first.
    required List<VisaIdea> others,
    required VisaVerdict verdict,
  }) = _VisaComparison;

  /// Every visa that would do, the one to get first. The others keep their
  /// order, after the visa of the place itself.
  List<VisaIdea> get options => switch (verdict) {
    OwnVisaOnline() || OwnVisa() => [?own.toNullable(), ...others],
    OtherVisa(:final idea) => [
      idea,
      ?own.toNullable(),
      ...others.where((other) => other != idea),
    ],
  };

  /// Whether it says more than how you get into [place] today. That already
  /// names the visa of the place itself, so alone it has to open other places.
  bool get isWorthSaying =>
      others.isNotEmpty ||
      own.match(() => false, (own) => own.newBesides(place) > 0);

  /// `None` when you need no visa for [place], or no visa is known to help.
  static Option<VisaComparison> between(MapView view, PlaceCode place) {
    final status = view.access[place]?.status ?? AccessStatus.noData;
    final mayApply = switch (status) {
      AccessStatus.online ||
      AccessStatus.embassy ||
      AccessStatus.restricted => true,
      AccessStatus.home ||
      AccessStatus.noVisa ||
      AccessStatus.covered ||
      AccessStatus.onArrival ||
      AccessStatus.noData ||
      AccessStatus.notSet => false,
    };
    if (!mayApply) return const None();
    final own = view.catalog.places[place]?.issuesDocuments ?? false
        ? _ideaFor(view, Issuer.country(place), [place])
        : const None();
    // A zone's visa has to come from the member you go to, so the zone is not
    // another way in.
    final ownZone = view.catalog.sharedVisaZone(place).map(Issuer.zone);
    AccessStatus statusWith(VisaIdea idea) => idea
        .changeOf(place)
        .match(() => status, (change) => change.after.status);
    final others = visaIdeas(view)
        .where((idea) => idea.issuer != Issuer.country(place))
        .where((idea) => Some(idea.issuer) != ownZone)
        .where((idea) => statusWith(idea).isReachable)
        .where((idea) => statusWith(idea).isEasierThan(status))
        .toList();
    final best = own.match(
      () => others.firstOption,
      (own) => others
          .where((idea) => idea.newPlaces.length > own.newPlaces.length)
          .firstOption,
    );
    final easiestFirst = Order.from<VisaIdea>((a, b) {
      final byStatus = statusWith(a).index - statusWith(b).index;
      return byStatus != 0 ? byStatus : _mostNewFirst.compare(a, b);
    });
    return _verdict(own, best).map(
      (verdict) => VisaComparison._internal(
        place: place,
        own: own,
        others: others.sortWith<VisaIdea>((idea) => idea, easiestFirst),
        verdict: verdict,
      ),
    );
  }

  static Option<VisaVerdict> _verdict(
    Option<VisaIdea> own,
    Option<VisaIdea> best,
  ) => switch ((own, best)) {
    (Some(value: VisaIdea(application: VisaApplication.online)), _) =>
      const Some(VisaVerdict.ownOnline()),
    (_, Some(value: final idea)) => Some(VisaVerdict.other(idea)),
    (Some(), None()) => const Some(VisaVerdict.own()),
    (None(), None()) => const None(),
  };
}

/// What a visa from the best of [members] would change. `None` when you need
/// no visa for any of them, or it would change nothing.
Option<VisaIdea> _ideaFor(
  MapView view,
  Issuer issuer,
  List<PlaceCode> members,
) {
  final ideas = [
    for (final member in members)
      if (_ideaFrom(view, issuer, member) case Some(value: final idea))
        (member: member, idea: idea),
  ].sortWith((entry) => entry.idea, _mostNewFirst);
  return ideas.firstOption.map(
    (best) => best.idea._withLessFrom([
      for (final entry in ideas)
        if (entry.idea.newPlaces.length < best.idea.newPlaces.length)
          entry.member,
    ]),
  );
}

/// How many days a visa that you do not have would last: more than any rule
/// asks for.
const int _longEnough = 3650;

/// What a visa of [issuer] would change when [member] issues it.
Option<VisaIdea> _ideaFrom(MapView view, Issuer issuer, PlaceCode member) =>
    Option.Do(($) {
      final application = $(
        VisaApplication.forStatus(
          view.access[member]?.status ?? AccessStatus.noData,
        ),
      );
      final passport = $(view.passports.firstOption);
      final validity = $(
        Validity.create(
          issued: view.today,
          expiry: view.today.addDays(_longEnough),
        ).toOption(),
      );
      Map<PlaceCode, PlaceAccess> accessWith(VisaEntries entries) =>
          accessOn(view.today, [
            ...view.documents,
            Visa(
              // It is never stored or shown, so it needs no id of its own.
              id: passport.id,
              issuer: member,
              validity: validity,
              entries: entries,
            ),
          ], view.catalog);
      final changes = [
        for (final MapEntry(key: place, value: after) in accessWith(
          VisaEntries.multiple,
        ).entries)
          if (view.access[place] case final PlaceAccess before)
            if (after.status.isEasierThan(before.status))
              if (PlaceChange.between(place, before: before, after: after)
                  case Some(value: final change))
                change,
      ];
      return VisaIdea._internal(
        issuer: issuer,
        application: application,
        changes: $(NonEmptyList.fromList(changes)),
        newWithSingleEntry:
            accessWith(VisaEntries.single).values
                .where((access) => access.status.isReachable)
                .length -
            view.reachable,
        lessFrom: const [],
      );
    });
