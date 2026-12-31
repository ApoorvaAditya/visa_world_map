import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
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

/// The kinds of document that ideas are about.
enum IdeaKind {
  /// A visa.
  visa,

  /// A residence permit.
  permit,
}

/// A document that you do not have, and what it would change.
sealed class DocumentIdea {
  const new();

  /// What it is.
  IdeaKind get kind;

  /// Who issues it: a country, or a zone where it counts the same from most
  /// members.
  Issuer get issuer;

  /// Every place that gets easier.
  NonEmptyList<PlaceChange> get changes;

  /// Members of the zone whose documents open fewer new places than this.
  IList<PlaceCode> get lessFrom;

  /// Places that you cannot enter without an embassy visit today.
  List<PlaceChange> get newPlaces => [
    for (final change in changes.items)
      if (change.isOpening) change,
  ];

  /// The new places that the document is not for.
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

/// A visa that you do not have. It counts on one for several entries.
///
/// `copyWith` is disabled: everything follows from the rules.
@Freezed(copyWith: false)
abstract class VisaIdea extends DocumentIdea with _$VisaIdea {
  const new _();

  const factory _internal({
    required Issuer issuer,
    required VisaApplication application,
    required NonEmptyList<PlaceChange> changes,

    /// How many places are new with a visa for a single entry.
    required int newWithSingleEntry,
    required IList<PlaceCode> lessFrom,
  }) = _VisaIdea;

  @override
  IdeaKind get kind => IdeaKind.visa;

  VisaIdea _withLessFrom(List<PlaceCode> members) => VisaIdea._internal(
    issuer: issuer,
    application: application,
    changes: changes,
    newWithSingleEntry: newWithSingleEntry,
    lessFrom: members.lock,
  );
}

/// A residence permit that you do not have. It counts on one that has to be
/// renewed, which comes before permanent residence.
///
/// `copyWith` is disabled: everything follows from the rules.
@Freezed(copyWith: false)
abstract class PermitIdea extends DocumentIdea with _$PermitIdea {
  const new _();

  const factory _internal({
    required Issuer issuer,
    required NonEmptyList<PlaceChange> changes,

    /// How many places are new with permanent residence.
    required int newWhenPermanent,
    required IList<PlaceCode> lessFrom,
  }) = _PermitIdea;

  @override
  IdeaKind get kind => IdeaKind.permit;

  PermitIdea _withLessFrom(List<PlaceCode> members) => PermitIdea._internal(
    issuer: issuer,
    changes: changes,
    newWhenPermanent: newWhenPermanent,
    lessFrom: members.lock,
  );
}

/// Visas that open more than the country that issues them, those that open
/// the most new places first.
///
/// It counts on visas that are valid for long enough. Whether you would get
/// one, and what it costs, is not in the rules.
List<VisaIdea> visaIdeas(MapView view) =>
    _visaIdeas[view.access] ??= _ideas(view, _visaIdeaFor);

/// The same for residence permits.
List<PermitIdea> permitIdeas(MapView view) =>
    _permitIdeas[view.access] ??= _ideas(
      view,
      (view, issuer, members) => _bestOf([
        for (final member in members)
          if (_permitIdeaFrom(view, issuer, member) case Some(
            value: final idea,
          ))
            (member: member, idea: idea),
      ], (idea, less) => idea._withLessFrom(less)),
    );

// Several pages and the globe ask for the same ones. The answers of a map stay
// the same object while only its filter changes, and take these along when they
// are gone.
final Expando<List<VisaIdea>> _visaIdeas = Expando();
final Expando<List<PermitIdea>> _permitIdeas = Expando();

List<I> _ideas<I extends DocumentIdea>(
  MapView view,
  Option<I> Function(MapView view, Issuer issuer, List<PlaceCode> members)
  ideaFor,
) {
  final issuers = <Issuer, List<PlaceCode>>{};
  for (final code in view.catalog.issuersThatOpenMore(view.passports)) {
    final issuer = view.catalog
        .sharedVisaZone(code)
        .match(() => Issuer.country(code), Issuer.zone);
    issuers.putIfAbsent(issuer, () => []).add(code);
  }
  return [
        for (final MapEntry(key: issuer, value: members) in issuers.entries)
          if (ideaFor(view, issuer, members) case Some(value: final idea)) idea,
      ]
      .where(
        (idea) => idea.changes.items.any(
          (change) => idea.issuer != Issuer.country(change.place),
        ),
      )
      .toList()
      .sortWith((idea) => idea, _mostNewFirst);
}

/// The ideas worth planning for: those that open more than what the document
/// itself is for, which is a country with its territories, or a zone.
List<DocumentIdea> ideasToPlan(MapView view) => [
  for (final idea in [...visaIdeas(view), ...permitIdeas(view)])
    if (idea.newPlacesBeyond.isNotEmpty) idea,
].sortWith((idea) => idea, _mostNewFirst);

/// The idea for a document of [kind] from [issuer], if there is one.
Option<DocumentIdea> ideaOf(MapView view, IdeaKind kind, Issuer issuer) =>
    switch (kind) {
      IdeaKind.visa => visaIdeas(view),
      IdeaKind.permit => permitIdeas(view),
    }.where((idea) => idea.issuer == issuer).firstOption;

final Order<DocumentIdea> _mostNewFirst = Order.from((a, b) {
  final byNew = b.newPlaces.length.compareTo(a.newPlaces.length);
  return byNew != 0 ? byNew : b.easierPlaces.compareTo(a.easierPlaces);
});

/// The visas that would let you into a place that asks you to apply for one.
///
/// `copyWith` is disabled: everything follows from the rules.
@Freezed(copyWith: false)
abstract class VisaComparison with _$VisaComparison {
  const new _();

  const factory _internal({
    required PlaceCode place,

    /// The visa of the place itself. `None` when it issues none, such as a
    /// territory of another country.
    required Option<VisaIdea> own,

    /// Other visas that make it easier, the easiest way in first.
    required IList<VisaIdea> others,
  }) = _VisaComparison;

  /// The least trouble for [place] alone: its own visa, if you can apply for
  /// it on the internet and have another to choose from. The rules cannot tell
  /// which of two visits to an embassy is easier.
  Option<VisaIdea> get easiest => own.filter(
    (own) => own.application == VisaApplication.online && others.isNotEmpty,
  );

  /// The one that opens more other places than each of the rest.
  Option<VisaIdea> get opensMost => switch ([
    ?own.toNullable(),
    ...others,
  ].sortWith((idea) => idea.newBesides(place), Order.orderInt.reverse)) {
    [final most, final next, ...]
        when most.newBesides(place) > next.newBesides(place) =>
      Some(most),
    _ => const None(),
  };

  /// Every visa that would do: the [easiest], the one that [opensMost], that
  /// of the place itself, and the others in their order.
  List<VisaIdea> get options => {
    ?easiest.toNullable(),
    ?opensMost.toNullable(),
    ?own.toNullable(),
    ...others,
  }.toList();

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
        ? _visaIdeaFor(view, Issuer.country(place), [place])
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
    final easiestFirst = Order.from<VisaIdea>((a, b) {
      final byStatus = statusWith(a).index - statusWith(b).index;
      return byStatus != 0 ? byStatus : _mostNewFirst.compare(a, b);
    });
    if (own.isNone() && others.isEmpty) return const None();
    return Some(
      VisaComparison._internal(
        place: place,
        own: own,
        others: others.sortWith<VisaIdea>((idea) => idea, easiestFirst).lock,
      ),
    );
  }
}

/// What a visa from the best of [members] would change. `None` when you need
/// no visa for any of them, or it would change nothing.
Option<VisaIdea> _visaIdeaFor(
  MapView view,
  Issuer issuer,
  List<PlaceCode> members,
) => _bestOf([
  for (final member in members)
    if (_visaIdeaFrom(view, issuer, member) case Some(value: final idea))
      (member: member, idea: idea),
], (idea, less) => idea._withLessFrom(less));

/// The best of [ideas] for the members of a zone, told [withLessFrom] which
/// members open less.
Option<I> _bestOf<I extends DocumentIdea>(
  List<({PlaceCode member, I idea})> ideas,
  I Function(I idea, List<PlaceCode> members) withLessFrom,
) {
  final sorted = ideas.sortWith((entry) => entry.idea, _mostNewFirst);
  return sorted.firstOption.map(
    (best) => withLessFrom(best.idea, [
      for (final entry in sorted)
        if (entry.idea.newPlaces.length < best.idea.newPlaces.length)
          entry.member,
    ]),
  );
}

/// How many days a document that you do not have would last: more than any
/// rule asks for.
const int _longEnough = 3650;

/// How you would get into the places where it counts if you also had what
/// [document] makes for the id and the validity that it is given. `None`
/// without a passport.
Option<Map<PlaceCode, PlaceAccess>> _accessWith(
  MapView view,
  EntryDocument Function(UniqueId id, Validity validity) document,
) => Option.Do(($) {
  // The document is never stored or shown, so it needs no id of its own.
  final passport = $(view.passports.firstOption);
  final validity = $(
    Validity.create(
      issued: view.today,
      expiry: view.today.addDays(_longEnough),
    ).toOption(),
  );
  return accessAdding(
    document(passport.id, validity),
    view.today,
    view.documents,
    view.catalog,
  );
});

/// The places that get easier with [access]. `None` when there are none.
Option<NonEmptyList<PlaceChange>> _easierWith(
  MapView view,
  Map<PlaceCode, PlaceAccess> access,
) => NonEmptyList.fromList([
  for (final MapEntry(key: place, value: after) in access.entries)
    if (view.access[place] case final PlaceAccess before)
      if (after.status.isEasierThan(before.status))
        if (PlaceChange.between(place, before: before, after: after) case Some(
          value: final change,
        ))
          change,
]);

/// How many more places than today you can enter with [access].
int _newWith(MapView view, Map<PlaceCode, PlaceAccess> access) => access.entries
    .where(
      (entry) =>
          entry.value.status.isReachable &&
          !(view.access[entry.key]?.status.isReachable ?? false),
    )
    .length;

/// What a visa of [issuer] would change when [member] issues it.
Option<VisaIdea> _visaIdeaFrom(MapView view, Issuer issuer, PlaceCode member) =>
    Option.Do(($) {
      final application = $(
        VisaApplication.forStatus(
          view.access[member]?.status ?? AccessStatus.noData,
        ),
      );
      Option<Map<PlaceCode, PlaceAccess>> accessWith(VisaEntries entries) =>
          _accessWith(
            view,
            (id, validity) => Visa(
              id: id,
              issuer: member,
              validity: validity,
              entries: entries,
            ),
          );
      return VisaIdea._internal(
        issuer: issuer,
        application: application,
        changes: $(_easierWith(view, $(accessWith(VisaEntries.multiple)))),
        newWithSingleEntry: _newWith(view, $(accessWith(VisaEntries.single))),
        lessFrom: const IListConst([]),
      );
    });

/// What a residence permit of [issuer] would change when [member] issues it.
/// `None` for a country that you have a passport of.
Option<PermitIdea> _permitIdeaFrom(
  MapView view,
  Issuer issuer,
  PlaceCode member,
) => Option.Do(($) {
  if (view.access[member]?.status == AccessStatus.home) return $(const None());
  final access = $(
    _accessWith(
      view,
      (id, validity) =>
          ResidencePermit(id: id, issuer: member, validity: validity),
    ),
  );
  final whenPermanent = $(
    _accessWith(
      view,
      (id, _) => PermanentResidence(id: id, issuer: member, since: view.today),
    ),
  );
  return PermitIdea._internal(
    issuer: issuer,
    changes: $(_easierWith(view, access)),
    newWhenPermanent: _newWith(view, whenPermanent),
    lessFrom: const IListConst([]),
  );
});
