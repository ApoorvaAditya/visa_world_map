import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_period.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/validity.dart';

import '../../../helpers/fixtures.dart';

void main() {
  group('CalendarPeriod', () {
    test('reads one unit', () {
      expect(periodOf('P30D').count, 30);
      expect(periodOf('P30D').unit, PeriodUnit.days);
      expect(periodOf('P6W').unit, PeriodUnit.weeks);
      expect(periodOf('P3M').unit, PeriodUnit.months);
      expect(periodOf('P1Y').unit, PeriodUnit.years);
    });

    test('rejects zero, several units and other text', () {
      for (final input in [
        '',
        'P0D',
        'P1Y2M',
        '30D',
        'P30',
        'P1X',
        'PT5H',
        'P-1D',
      ]) {
        expect(CalendarPeriod.parse(input).isLeft(), isTrue, reason: input);
      }
    });

    test('compares roughly', () {
      expect(periodOf('P6W').approximateDays, 42);
      expect(periodOf('P3M').approximateDays, periodOf('P90D').approximateDays);
      expect(
        periodOf('P1Y').approximateDays,
        greaterThan(periodOf('P6M').approximateDays),
      );
    });
  });

  group('CalendarDate', () {
    test('reads and writes ISO dates', () {
      expect(dateOf('2027-03-14').iso, '2027-03-14');
      expect(dateOf('2028-02-29').iso, '2028-02-29');
    });

    test('rejects days that do not exist and other text', () {
      for (final input in ['2027-02-30', '2027-13-01', '2027-3-1', '', 'x']) {
        expect(CalendarDate.parse(input).isLeft(), isTrue, reason: input);
      }
    });

    test('takes the day a clock shows, whatever its time zone', () {
      expect(CalendarDate.of(DateTime(2027, 3, 14, 23, 59)).iso, '2027-03-14');
      expect(CalendarDate.of(DateTime.utc(2027, 3, 14)).iso, '2027-03-14');
      expect(dateOf('2027-03-14').local, DateTime(2027, 3, 14));
    });

    test('adds periods, keeping to the end of short months', () {
      final date = dateOf('2027-01-31');
      expect(date.add(periodOf('P1D')).iso, '2027-02-01');
      expect(date.add(periodOf('P2W')).iso, '2027-02-14');
      expect(date.add(periodOf('P1M')).iso, '2027-02-28');
      expect(date.add(periodOf('P13M')).iso, '2028-02-29');
      expect(date.add(periodOf('P1Y')).iso, '2028-01-31');
    });

    test('orders and counts days', () {
      final a = dateOf('2027-03-14');
      final b = dateOf('2027-03-15');
      expect(a.isBefore(b), isTrue);
      expect(b.isAfter(a), isTrue);
      expect(a.isAfter(a), isFalse);
      expect(a.daysUntil(b), 1);
      expect(b.daysUntil(a), -1);
    });

    test('adding days and counting them agree', () {
      final start = dateOf('2026-12-27');
      for (var days = -4000; days <= 4000; days += 37) {
        expect(start.daysUntil(start.addDays(days)), days);
      }
    });
  });

  group('TimeLeft', () {
    String between(String from, String to) =>
        dateOf(from)
            .timeUntil(dateOf(to))
            .match(
              days: (count) => '$count d',
              months: (count) => '$count m',
              years: (years, months) => '$years y $months m',
            );

    for (final (from, to, expected) in [
      ('2027-01-02', '2027-01-02', '0 d'),
      ('2027-01-02', '2027-01-01', '0 d'),
      ('2027-01-02', '2027-01-03', '1 d'),
      // 59 days, although they are two calendar months.
      ('2027-01-01', '2027-03-01', '59 d'),
      ('2028-01-01', '2028-03-01', '2 m'),
      ('2027-07-01', '2027-08-30', '1 m'),
      ('2027-07-01', '2027-08-31', '1 m'),
      ('2027-07-01', '2027-09-01', '2 m'),
      // Not a whole month yet.
      ('2027-01-15', '2028-03-14', '1 y 1 m'),
      ('2027-01-15', '2028-03-15', '1 y 2 m'),
      ('2027-01-15', '2029-01-14', '1 y 11 m'),
      ('2027-01-15', '2028-01-14', '11 m'),
      ('2027-01-15', '2028-01-15', '1 y 0 m'),
      ('2027-01-15', '2029-01-15', '2 y 0 m'),
      ('2027-01-15', '2029-02-15', '2 y 1 m'),
      ('2027-01-28', '2031-12-28', '4 y 11 m'),
      // The end of a short month is as far as a month goes.
      ('2027-08-31', '2027-11-30', '3 m'),
      ('2027-12-31', '2028-02-29', '2 m'),
      ('2027-12-31', '2028-02-28', '59 d'),
      // From and to a leap day.
      ('2028-02-29', '2030-02-28', '2 y 0 m'),
      ('2028-02-29', '2030-02-27', '1 y 11 m'),
      ('2028-02-29', '2032-02-29', '4 y 0 m'),
      ('2028-02-29', '2032-02-28', '3 y 11 m'),
    ]) {
      test('$from to $to is $expected', () {
        expect(between(from, to), expected);
      });
    }

    test('is never more than there is, nor a month less', () {
      final start = dateOf('2027-12-31');
      for (var days = 1; days <= 4000; days += 13) {
        final end = start.addDays(days);
        final months = start.timeUntil(end).wholeMonths;
        if (months > 0) {
          expect(start.add(periodOf('P${months}M')).isAfter(end), isFalse);
        }
        expect(start.add(periodOf('P${months + 1}M')).isAfter(end), isTrue);
      }
    });
  });

  group('TravelDocument', () {
    test('its last day still counts', () {
      final visa = visaOf('USA', expiry: '2027-03-14');
      expect(visa.isValidOn(dateOf('2027-03-14')), isTrue);
      expect(visa.isValidOn(dateOf('2027-03-15')), isFalse);
    });

    test('permanent residence does not end', () {
      final permit = permanentPermitOf('CAN', issued: '2020-01-01');
      expect(permit.issued, dateOf('2020-01-01'));
      expect(permit.expiry, const None());
      expect(permit.isValidOn(dateOf('2019-12-31')), isFalse);
      expect(permit.isValidOn(dateOf('2999-01-01')), isTrue);
    });

    test('is listed by how long it lasts, without an end last', () {
      final documents = [
        permanentPermitOf('CAN'),
        visaOf('USA', expiry: '2027-01-01'),
        permanentPermitOf('USA'),
        visaOf('GBR', expiry: '2030-01-01'),
        passportOf('IND'),
      ];
      Iterable<String> issuers(Iterable<TravelDocument> documents) =>
          documents.inOrder.map((document) => document.issuer.value);
      expect(issuers(documents), ['IND', 'GBR', 'USA', 'CAN', 'USA']);
      expect(issuers(documents.reversed), ['IND', 'GBR', 'USA', 'USA', 'CAN']);
    });

    test('lists transit visas after visas and permits', () {
      final documents = [
        transitVisaOf('CHN', expiry: '2040-01-01'),
        permanentPermitOf('CAN'),
        passportOf('IND'),
      ];
      expect(documents.inOrder.map((document) => document.issuer.value), [
        'IND',
        'CAN',
        'CHN',
      ]);
    });

    test('a transit visa lasts like a visa, but lets you into no country', () {
      final visa = transitVisaOf(
        'CHN',
        issued: '2027-03-01',
        expiry: '2027-03-14',
      );
      expect(visa, isNot(isA<EntryDocument>()));
      expect(visa.issued, dateOf('2027-03-01'));
      expect(visa.expiry, Some(dateOf('2027-03-14')));
      expect(visa.isValidOn(dateOf('2027-02-28')), isFalse);
      expect(visa.isValidOn(dateOf('2027-03-14')), isTrue);
      expect(visa.hasExpiredOn(dateOf('2027-03-15')), isTrue);
    });

    test('counts from the day it was issued', () {
      final visa = visaOf('USA', issued: '2027-03-01', expiry: '2027-03-14');
      expect(visa.isValidOn(dateOf('2027-02-28')), isFalse);
      expect(visa.isValidOn(dateOf('2027-03-01')), isTrue);
    });
  });

  group('Validity', () {
    test('cannot end before it begins', () {
      expect(
        Validity.create(
          issued: dateOf('2027-03-02'),
          expiry: dateOf('2027-03-01'),
        ).isLeft(),
        isTrue,
      );
      expect(
        validityOf(issued: '2027-03-01', expiry: '2027-03-01').issued,
        dateOf('2027-03-01'),
      );
    });

    test('knows how much is left', () {
      final tenDays = validityOf(issued: '2027-03-01', expiry: '2027-03-10');
      for (final (day, share) in [
        ('2027-02-01', 1.0),
        ('2027-03-01', 1.0),
        ('2027-03-06', 0.5),
        ('2027-03-10', 0.1),
        ('2027-03-11', 0.0),
        ('2027-04-01', 0.0),
      ]) {
        expect(tenDays.shareLeftOn(dateOf(day)), share, reason: day);
      }
    });
  });
}
