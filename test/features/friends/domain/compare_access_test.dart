import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visa_world_map/features/friends/domain/services/compare_access.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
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

  group('PairedAccess', () {
    test('the harder way counts', () {
      expect(
        PairedAccess(yours: home, theirs: embassy).harder,
        AccessStatus.embassy,
      );
      expect(
        PairedAccess(yours: embassy, theirs: home).harder,
        AccessStatus.embassy,
      );
      expect(
        PairedAccess(yours: home, theirs: noVisa).harder,
        AccessStatus.noVisa,
      );
    });

    test('without data for one there is none for both', () {
      for (final unknown in [PlaceAccess.noData, PlaceAccess.notSet]) {
        final pair = PairedAccess(yours: unknown, theirs: embassy);
        expect(pair.harder, unknown.status);
        expect(pair.reach, isNull);
        expect(PairedAccess(yours: noVisa, theirs: unknown).reach, isNull);
      }
    });

    test('says who can go', () {
      Reach? of(PlaceAccess yours, PlaceAccess theirs) =>
          PairedAccess(yours: yours, theirs: theirs).reach;
      expect(of(noVisa, home), Reach.both);
      expect(of(noVisa, embassy), Reach.onlyYou);
      expect(of(embassy, noVisa), Reach.onlyFriend);
      expect(of(embassy, embassy), Reach.neither);
    });
  });

  test('compareAccess sorts the places and counts them', () {
    final a = placeOf('AAA');
    final b = placeOf('BBB');
    final c = placeOf('CCC');
    final comparison = compareAccess(
      {a: noVisa, b: noVisa, c: noVisa}.lock,
      // Nothing is known about the friend and c.
      {a: noVisa, b: embassy}.lock,
    );
    expect(comparison.yours, 3);
    expect(comparison.theirs, 1);
    expect(comparison.together, 1);
    expect(comparison.of(Reach.both), [a]);
    expect(comparison.of(Reach.onlyYou), [b]);
    expect(comparison.of(Reach.onlyFriend), isEmpty);
    expect(comparison.of(Reach.neither), isEmpty);
    expect(comparison.harder[c], AccessStatus.noData);
    expect(comparison.places[b]?.theirs, embassy);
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
    final friend = friendOf('Amy', [passportOf('USA')]);

    test('works it out once per input', () {
      final comparer = AccessComparer();
      final view = readyMap(data, [passportOf('IND')]);
      final first = comparer.compare(view, friend);
      expect(comparer.compare(view, friend), same(first));
      // The filter does not matter.
      expect(
        comparer.compare(view.toggling(AccessStatus.noVisa), friend),
        same(first),
      );
    });

    test('works it out again when something changes', () {
      final comparer = AccessComparer();
      final view = readyMap(data, [passportOf('IND')]);
      final first = comparer.compare(view, friend);
      final other = comparer.compare(
        view,
        friendOf('Amy', [passportOf('IND')]),
      );
      expect(other, isNot(same(first)));
      expect(other.yours, other.theirs);
      expect(comparer.compare(view.withDocuments([]), friend).yours, 0);
      expect(
        comparer.compare(view.onDay(dateOf('2100-01-01')), friend).theirs,
        0,
      );
    });
  });
}
