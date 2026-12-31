import 'package:app_core/app_core.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_world_map/features/friends/domain/entities/friend.dart';
import 'package:visa_world_map/features/friends/domain/services/compare_access.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/services/access_on.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/map_app.dart';
import '../../../helpers/visa_data.dart';

/// Gets in as [status] says.
PlaceAccess _as(VisaMapData data, AccessStatus status) => readyMap(data, [
  passportOf('IND'),
]).access.values.firstWhere((access) => access.status == status);

Future<void> main() async {
  final data = await shippedData();
  final home = _as(data, AccessStatus.home);
  final noVisa = _as(data, AccessStatus.noVisa);
  final embassy = _as(data, AccessStatus.embassy);

  GroupAccess groupOf(PlaceAccess first, List<PlaceAccess> others) =>
      GroupAccess(NonEmptyList.of(first, others));

  group('GroupAccess', () {
    test('the hardest way counts, however many', () {
      expect(groupOf(home, [embassy]).together, AccessStatus.embassy);
      expect(groupOf(embassy, [home]).together, AccessStatus.embassy);
      expect(
        groupOf(noVisa, [home, noVisa, embassy, home, noVisa]).together,
        AccessStatus.embassy,
      );
    });

    test('home and held visas ask no more than no visa', () {
      expect(groupOf(home, [home]).together, AccessStatus.noVisa);
      expect(groupOf(home, [noVisa]).together, AccessStatus.noVisa);
      expect(groupOf(home, [noVisa]).harderFor, isEmpty);
    });

    test('without data for one there is none for all', () {
      for (final unknown in [PlaceAccess.noData, PlaceAccess.notSet]) {
        expect(groupOf(noVisa, [embassy, unknown]).together, unknown.status);
      }
    });

    test('keeps the condition of those who have it hardest', () {
      final qatar = accessOn(dateOf('2026-07-01'), [
        passportOf('IND'),
      ], data.catalog)[placeOf('QAT')]!;
      expect(qatar.hasCondition, isTrue);
      expect(groupOf(home, [qatar]).hasCondition, isTrue);
      expect(groupOf(home, [home]).hasCondition, isFalse);
      // Somebody has it harder still, and that is what counts.
      expect(groupOf(qatar, [embassy]).hasCondition, isFalse);
    });

    test('says who has it harder', () {
      expect(groupOf(noVisa, [embassy]).harderFor, [1]);
      expect(groupOf(embassy, [noVisa, embassy]).harderFor, [0, 2]);
      // The same for all.
      expect(groupOf(embassy, [embassy]).harderFor, isEmpty);
    });
  });

  test('compareAccess sorts the places by the hardest way', () {
    final a = placeOf('AAA');
    final b = placeOf('BBB');
    final c = placeOf('CCC');
    final comparison = compareAccess(
      {a: noVisa, b: noVisa, c: noVisa}.lock,
      NonEmptyList.of({a: home, b: noVisa, c: noVisa}.lock, [
        // Nothing is known about this friend and c.
        {a: noVisa, b: embassy}.lock,
      ]),
    );
    expect(comparison.reachableByAll, 1);
    expect(comparison.of(AccessStatus.noVisa), [a]);
    expect(comparison.of(AccessStatus.embassy), [b]);
    expect(comparison.of(AccessStatus.noData), [c]);
    expect(comparison.of(AccessStatus.online), isEmpty);
    expect(comparison.together[c], AccessStatus.noData);
    expect(comparison.places[b]?.each.length, 3);
  });

  test('standingOf says what the documents are good for', () {
    final view = readyMap(data, []);
    Standing of(List<String> passports, {String? expiry}) => standingOf(
      [for (final issuer in passports) passportOf(issuer, expiry: expiry)],
      view.today,
      view.catalog,
    );
    expect(of([]), Standing.noPassport);
    expect(
      standingOf([visaOf('USA')], view.today, view.catalog),
      Standing.noPassport,
    );
    expect(of(['IND'], expiry: '2020-01-01'), Standing.passportNotValid);
    expect(of(['FRA']), Standing.noRules);
    expect(of(['FRA', 'IND']), Standing.ready);
  });

  group('AccessComparer', () {
    final amy = friendOf('Amy', [passportOf('USA')]);
    final bo = friendOf('Bo', [passportOf('IND')]);
    NonEmptyList<Friend> of(Friend first, [List<Friend> rest = const []]) =>
        NonEmptyList.of(first, rest);

    test('works it out once per input', () {
      final comparer = AccessComparer();
      final view = readyMap(data, [passportOf('IND')]);
      final first = comparer.compare(view, of(amy, [bo]));
      expect(comparer.compare(view, of(amy, [bo])), same(first));
      // The filter does not matter.
      expect(
        comparer.compare(view.toggling(AccessStatus.noVisa), of(amy, [bo])),
        same(first),
      );
    });

    test('works out each friend once, whoever else is compared', () {
      final comparer = AccessComparer();
      final view = readyMap(data, [passportOf('IND')]);
      final code = placeOf('MEX');
      final alone = comparer.compare(view, of(amy));
      final both = comparer.compare(view, of(bo, [amy]));
      expect(both, isNot(same(alone)));
      expect(
        both.places[code]?.each.items[2],
        same(alone.places[code]?.each.items[1]),
      );
    });

    test('works it out again when something changes', () {
      final comparer = AccessComparer();
      final view = readyMap(data, [passportOf('IND')]);
      expect(comparer.compare(view, of(bo)).reachableByAll, greaterThan(0));
      expect(
        comparer.compare(view.withDocuments([]), of(bo)).reachableByAll,
        0,
      );
      expect(
        comparer
            .compare(view.onDay(dateOf('2100-01-01')), of(bo))
            .reachableByAll,
        0,
      );
    });
  });
}
