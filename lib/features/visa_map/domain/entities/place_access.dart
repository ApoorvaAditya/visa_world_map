import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/localized_text.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/stay.dart';

part 'place_access.freezed.dart';

/// One way for you to enter a place.
@freezed
sealed class AccessWay with _$AccessWay {
  const new _();

  /// Your [passport] is from here.
  const factory home(Passport passport) = HomeWay;

  /// Your visa or permit [document] is for here.
  const factory covered(EntryDocument document) = CoveredWay;

  /// What the place asks of your [passport] anyway.
  const factory rule({
    required Passport passport,
    required EntryOption option,
  }) = RuleWay;

  /// What your [passport] gets because you also hold [document].
  const factory perk({
    required Passport passport,
    required EntryDocument document,
    required Perk perk,
  }) = PerkWay;

  /// The group it belongs to.
  AccessStatus get status => switch (this) {
    HomeWay() => AccessStatus.home,
    CoveredWay() => AccessStatus.covered,
    RuleWay(:final option) => option.type.status,
    PerkWay(:final perk) => perk.option.type.status,
  };

  /// What it asks for that the app cannot check.
  Option<LocalizedText> get condition => switch (this) {
    HomeWay() || CoveredWay() => const None(),
    RuleWay(:final option) => option.condition,
    PerkWay(:final perk) => perk.option.condition,
  };

  /// How long you may stay, when known.
  Option<Stay> get stay => switch (this) {
    HomeWay() => const Some(Stay.unlimited()),
    CoveredWay() => const None(),
    RuleWay(:final option) => option.stay,
    PerkWay(:final perk) => perk.option.stay,
  };
}

/// Whether and how you can enter a place on a certain day.
///
/// `copyWith` is disabled: it would let callers give a status that none of the
/// ways has.
@Freezed(copyWith: false)
abstract class PlaceAccess with _$PlaceAccess {
  const new _();

  /// [ways] go from easiest to hardest, and [status] is that of the first one.
  const factory _internal(AccessStatus status, IList<AccessWay> ways) =
      _PlaceAccess;

  /// You have no valid passport, so nothing is known yet.
  static const PlaceAccess notSet = PlaceAccess._internal(
    AccessStatus.notSet,
    IListConst([]),
  );

  /// None of your passports has rules for the place.
  static const PlaceAccess noData = PlaceAccess._internal(
    AccessStatus.noData,
    IListConst([]),
  );

  /// The answer when there are [ways] in, in any order.
  // ignore: prefer_constructors_over_static_methods (a public constructor with arguments would look like it skips validation; this one sorts the ways and reads the status off them)
  static PlaceAccess of(NonEmptyList<AccessWay> ways) => PlaceAccess._internal(
    ways.items
        .map((way) => way.status)
        .reduce((a, b) => a.isEasierThan(b) ? a : b),
    ways.items.sortWith((way) => way, _easiestFirst).lock,
  );

  /// The easiest way in, when there is any.
  Option<AccessWay> get best => ways.firstOption;

  /// How long the easiest way lets you stay, when known.
  Option<Stay> get stay => best.flatMap((way) => way.stay);

  /// Whether the easiest way asks for something the app cannot check.
  bool get hasCondition => best.flatMap((way) => way.condition).isSome();

  /// The groups a filter finds this place in.
  ///
  /// A place that offers two ways to everyone (a visa on arrival or an eVisa)
  /// is in both groups. When a document of yours opens an easier way, the
  /// harder ones no longer matter.
  Set<AccessStatus> get groups => {
    status.group,
    if (best case Some(value: RuleWay(:final passport)))
      for (final way in ways)
        if (way case RuleWay(passport: final other) when other == passport)
          way.status,
  };
}

/// By group, then by longest stay. An unknown stay comes last.
final Order<AccessWay> _easiestFirst = Order.from((a, b) {
  final byStatus = a.status.index.compareTo(b.status.index);
  if (byStatus != 0) return byStatus;
  return switch ((a.stay, b.stay)) {
    (Some(value: final x), Some(value: final y)) =>
      x.isLongerThan(y)
          ? -1
          : y.isLongerThan(x)
          ? 1
          : 0,
    (Some(), None()) => -1,
    (None(), Some()) => 1,
    (None(), None()) => 0,
  };
});
