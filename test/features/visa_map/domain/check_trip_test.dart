import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/services/check_trip.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/trip.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/visa_data.dart';

void main() {
  late VisaMapData data;
  setUpAll(() async => data = await shippedData());

  final india = passportOf('IND');

  Trip trip(String arrival, String departure) => Trip.create(
    arrival: dateOf(arrival),
    departure: dateOf(departure),
  ).getOrElse((f) => fail('$f'));

  TripCheck check(
    String place,
    List<TravelDocument> documents,
    String arrival,
    String departure,
  ) => checkTrip(
    MapView.of(data: data, documents: documents, today: dateOf('2027-01-02')),
    placeOf(place),
    trip(arrival, departure),
  );

  TripAnswered answered(TripCheck check) => switch (check) {
    final TripAnswered answered => answered,
    _ => fail('$check'),
  };

  test('a trip has at least one day', () {
    expect(trip('2027-03-01', '2027-03-01').days, 1);
    expect(trip('2027-03-01', '2027-03-30').days, 30);
    expect(
      Trip.create(
        arrival: dateOf('2027-03-02'),
        departure: dateOf('2027-03-01'),
      ).isLeft(),
      isTrue,
    );
  });

  test('counts the day of arrival and the last day of a stay', () {
    // 30 days.
    final fits = answered(check('THA', [india], '2027-03-01', '2027-03-30'));
    expect(fits.ways.first.works, isTrue);
    expect(fits.endsSoon.isNone(), isTrue);

    final long = answered(check('THA', [india], '2027-03-01', '2027-03-31'));
    expect(long.ways.first.works, isFalse);
    expect(long.ways.first.problems, [
      TripProblem.tooLong(dateOf('2027-03-30')),
    ]);
  });

  test('a passport and a visa have to last until the end', () {
    final passport = passportOf('IND', expiry: '2027-03-10');
    expect(
      answered(check('THA', [passport], '2027-03-01', '2027-03-11'))
          .ways
          .first
          .problems,
      [TripProblem.documentEnds(passport, dateOf('2027-03-10'))],
    );

    final visa = visaOf('USA', expiry: '2027-03-10');
    expect(
      answered(check('USA', [india, visa], '2027-03-01', '2027-03-11'))
          .ways
          .first
          .problems,
      [TripProblem.documentEnds(visa, dateOf('2027-03-10'))],
    );
    expect(
      answered(check('USA', [india, visa], '2027-03-01', '2027-03-10'))
          .ways
          .first
          .works,
      isTrue,
    );
    // The same visa opens Mexico, by a rule about both.
    final both = answered(
      check('MEX', [india, visa], '2027-03-01', '2027-03-11'),
    );
    expect(both.ways.first.problems, [
      TripProblem.documentEnds(visa, dateOf('2027-03-10')),
    ]);
  });

  test('what does for the whole trip comes first', () {
    final visa = visaOf('THA', expiry: '2027-12-31');
    // Easier without a visa, but not for as long.
    final ways = answered(
      check('THA', [india, visa], '2027-03-01', '2027-08-01'),
    ).ways.items;
    expect(ways.first.way.status, AccessStatus.covered);
    expect(ways.first.works, isTrue);
    expect(ways.last.works, isFalse);
  });

  test('an embassy visit does not count as working', () {
    final answer = answered(check('MEX', [india], '2027-03-01', '2027-03-05'));
    expect(answer.ways.first.problems, isEmpty);
    expect(answer.ways.first.works, isFalse);
  });

  test('an old visa that still counts need not last', () {
    final visa = visaOf('USA', expiry: '2026-01-31');
    expect(
      answered(check('TWN', [india, visa], '2027-03-01', '2027-03-05'))
          .ways
          .first
          .works,
      isTrue,
    );
  });

  test('warns about a passport that ends soon after', () {
    Option<Object> soon(String expiry) => answered(
      check(
        'THA',
        [passportOf('IND', expiry: expiry)],
        '2027-03-01',
        '2027-03-05',
      ),
    ).endsSoon;
    expect(soon('2027-09-04').isSome(), isTrue);
    expect(soon('2027-09-05').isNone(), isTrue);
    // It ends before the trip does, which is said already.
    expect(soon('2027-03-04').isNone(), isTrue);
  });

  test('your own country asks for no more than a passport', () {
    final answer = answered(
      check(
        'IND',
        [passportOf('IND', expiry: '2027-03-02')],
        '2027-03-01',
        '2027-12-01',
      ),
    );
    expect(answer.ways.first.works, isTrue);
    expect(answer.endsSoon.isNone(), isTrue);
  });

  test('says when there is nothing to go by', () {
    expect(
      check('THA', [visaOf('USA')], '2027-03-01', '2027-03-05'),
      const TripCheck.noPassport(),
    );
    // Valid today, but not on the day of arrival.
    expect(
      check(
        'THA',
        [passportOf('IND', expiry: '2027-02-01')],
        '2027-03-01',
        '2027-03-05',
      ),
      const TripCheck.noPassport(),
    );
    expect(
      check('UMI', [india], '2027-03-01', '2027-03-05'),
      const TripCheck.unknown(),
    );
  });
}
