import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/stay.dart';

part 'place_access.freezed.dart';

/// One way for you to enter a place.
@freezed
sealed class AccessWay with _$AccessWay {
  const new _();

  /// Your [passport] is from here.
  const factory home(TravelDocument passport) = HomeWay;

  /// Your visa or permit [document] is for here.
  const factory covered(TravelDocument document) = CoveredWay;

  /// What the place asks of your [passport] anyway.
  const factory rule({
    required TravelDocument passport,
    required EntryOption option,
  }) = RuleWay;

  /// What your [passport] gets because you also hold [document].
  const factory perk({
    required TravelDocument passport,
    required TravelDocument document,
    required Perk perk,
  }) = PerkWay;

  /// The group it belongs to.
  AccessStatus get status => switch (this) {
    HomeWay() => AccessStatus.home,
    CoveredWay() => AccessStatus.covered,
    RuleWay(:final option) => option.type.status,
    PerkWay(:final perk) => perk.option.type.status,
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
@freezed
abstract class PlaceAccess with _$PlaceAccess {
  /// Creates the answer. [ways] go from easiest to hardest, and [status] is
  /// that of the first one.
  const factory({required AccessStatus status, required List<AccessWay> ways}) =
      _PlaceAccess;

  const new _();

  /// The easiest way in, when there is any.
  Option<AccessWay> get best => ways.firstOption;

  /// How long the easiest way lets you stay, when known.
  Option<Stay> get stay => best.flatMap((way) => way.stay);

  /// The groups a filter finds this place in.
  ///
  /// A place that offers two ways to everyone (a visa on arrival or an eVisa)
  /// is in both groups. When a document of yours opens an easier way, the
  /// harder ones no longer matter.
  Set<AccessStatus> get groups => {
    status,
    if (best case Some(value: RuleWay(:final passport)))
      for (final way in ways)
        if (way case RuleWay(passport: final other) when other == passport)
          way.status,
  };
}
