import 'package:flutter_test/flutter_test.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_period.dart';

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

  group('TravelDocument', () {
    test('its last day still counts', () {
      final visa = visaOf('USA', expiry: '2027-03-14');
      expect(visa.isValidOn(dateOf('2027-03-14')), isTrue);
      expect(visa.isValidOn(dateOf('2027-03-15')), isFalse);
    });

    test('without a last day it always counts', () {
      expect(passportOf('IND').isValidOn(dateOf('2099-01-01')), isTrue);
    });
  });
}
