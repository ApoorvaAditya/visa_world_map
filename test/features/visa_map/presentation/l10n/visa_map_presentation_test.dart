import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/travel_documents/domain/failures/travel_documents_failure.dart';
import 'package:visa_world_map/features/travel_documents/domain/value_objects/calendar_date.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/timeline_entry.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/stay.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/visa_type.dart';
import 'package:visa_world_map/features/visa_map/presentation/l10n/visa_map_presentation.dart';
import 'package:visa_world_map/l10n/l10n.dart';
import 'package:visa_world_map/theme/map_colors.dart';

import '../../../../helpers/fixtures.dart';

void main() {
  for (final locale in AppLocalizations.supportedLocales) {
    final l10n = lookupAppLocalizations(locale);
    final names = PlaceNames(locale);

    void allDifferent(Iterable<String> labels) {
      expect(labels, everyElement(isNotEmpty));
      expect(labels.toSet(), hasLength(labels.length));
    }

    group('$locale', () {
      test('every status, type and zone has its own name', () {
        allDifferent(AccessStatus.values.map((v) => v.label(l10n)));
        allDifferent(VisaType.values.map((v) => v.label(l10n)));
        allDifferent(Zone.values.map((v) => v.label(l10n)));
        allDifferent(ChangeKind.values.map((v) => v.counted(l10n, 3)));
      });

      test('every document, failure and cause has its own words', () {
        final documents = [passportOf('IND'), visaOf('IND'), permitOf('IND')];
        allDifferent(documents.map((d) => d.kind(l10n)));
        allDifferent(documents.map((d) => d.inSentence(l10n, names)));
        allDifferent(
          const [
            TravelDocumentsFailure.storage(),
            TravelDocumentsFailure.corruptedData(),
          ].map((f) => f.message(l10n)),
        );
        allDifferent(
          [
            TimelineCause.expired(visaOf('USA')),
            TimelineCause.tooShort(visaOf('USA')),
            TimelineCause.tooOld(visaOf('USA')),
            TimelineCause.newRules(passportOf('IND')),
          ].map((c) => c.label(l10n, names)),
        );
      });

      test('every set of accepted documents has its own words', () {
        const all = AcceptedDocument.values;
        final sets = [
          for (var bits = 0; bits < 1 << all.length; bits++)
            NonEmptyList.fromList([
              for (final (i, document) in all.indexed)
                if (bits & (1 << i) != 0) document,
            ]),
        ];
        allDifferent([
          for (final set in sets)
            if (set case Some(value: final documents)) documents.label(l10n),
        ]);
        expect(joinOr(l10n, const []), isEmpty);
      });
    });
  }

  final l10n = lookupAppLocalizations(const Locale('en'));

  test('periods and stays', () {
    expect(periodOf('P1D').label(l10n), '1 day');
    expect(periodOf('P2W').label(l10n), '2 weeks');
    expect(periodOf('P6M').label(l10n), '6 months');
    expect(periodOf('P1Y').label(l10n), '1 year');
    expect(const Stay.unlimited().label(l10n), 'No time limit');
  });

  group('the time left', () {
    final es = lookupAppLocalizations(const Locale('es'));
    TimeLeft until(String date) => dateOf('2027-01-15').timeUntil(dateOf(date));

    for (final (date, english, spoken, spanish, spanishSpoken) in [
      ('2027-01-15', 'Last day', null, 'Último día', null),
      ('2027-01-16', '1 day left', null, 'Queda 1 día', null),
      ('2027-03-05', '49 days left', null, 'Quedan 49 días', null),
      ('2028-03-20', '14 months left', null, 'Quedan 14 meses', null),
      ('2031-01-15', '4 years left', null, 'Quedan 4 años', null),
      (
        '2031-02-15',
        '4 yr 1 mo left',
        '4 years and 1 month left',
        '4 años y 1 mes',
        'Quedan 4 años y 1 mes',
      ),
      (
        '2031-12-20',
        '4 yr 11 mo left',
        '4 years and 11 months left',
        '4 años y 11 meses',
        'Quedan 4 años y 11 meses',
      ),
    ]) {
      test('of a document until $date', () {
        expect(until(date).left(l10n), english);
        expect(until(date).leftInWords(l10n), spoken ?? english);
        expect(until(date).left(es), spanish);
        expect(until(date).leftInWords(es), spanishSpoken ?? spanish);
      });
    }

    for (final (date, number, unit, label, spanishUnit, spanishLabel) in [
      ('2027-01-16', 1, 'day', 'Tomorrow', 'día', 'Mañana'),
      ('2027-03-05', 49, 'days', 'In 49 days', 'días', 'En 49 días'),
      ('2028-03-20', 14, 'months', 'In 14 months', 'meses', 'En 14 meses'),
      ('2029-01-15', 2, 'years', 'In 2 years', 'años', 'En 2 años'),
      (
        '2029-06-15',
        2,
        'years',
        'In 2 years and 5 months',
        'años',
        'En 2 años y 5 meses',
      ),
    ]) {
      test('until a change on $date', () {
        expect(until(date).countdown(l10n), (
          number: number,
          unit: unit,
          label: label,
        ));
        expect(until(date).countdown(es), (
          number: number,
          unit: spanishUnit,
          label: spanishLabel,
        ));
      });
    }

    test('rounds years, but says them exactly', () {
      expect(until('2029-07-15').countdown(l10n), (
        number: 3,
        unit: 'years',
        label: 'In 2 years and 6 months',
      ));
      expect(until('2031-12-20').countdown(l10n), (
        number: 5,
        unit: 'years',
        label: 'In 4 years and 11 months',
      ));
    });
  });

  test('a change only says what is new', () {
    PlaceAccess entering(VisaType type, [Stay? stay]) => PlaceAccess.of(
      NonEmptyList.of(
        AccessWay.rule(
          passport: passportOf('IND'),
          option: EntryOption(
            type: type,
            stay: Option.fromNullable(stay),
            condition: const None(),
          ),
        ),
      ),
    );
    String news(PlaceAccess before, PlaceAccess after) => PlaceChange.between(
      placeOf('MEX'),
      before: before,
      after: after,
    ).match(() => fail('nothing changes'), (change) => change.news(l10n));
    final month = entering(VisaType.visaFree, Stay.upTo(periodOf('P1M')));
    final week = entering(VisaType.visaFree, Stay.upTo(periodOf('P1W')));

    expect(news(month, week), 'Up to 1 week');
    expect(news(month, entering(VisaType.visaFree)), 'No visa');
    expect(
      news(entering(VisaType.visaRequired), week),
      'No visa, Up to 1 week',
    );
    expect(news(week, entering(VisaType.visaRequired)), 'Embassy');
  });

  test('issuers can be zones', () {
    final names = PlaceNames(const Locale('en'));
    expect(
      const Issuer.zone(Zone.schengen).label(l10n, names),
      'Schengen area',
    );
    expect(Issuer.country(placeOf('JPN')).label(l10n, names), 'Japan');
  });

  test('without a way in there is no stay', () {
    expect(PlaceAccess.noData.stayLabel(l10n), isNull);
  });

  for (final (name, colors, dark) in [
    ('green to blue', MapColors.greenToBlue, {AccessStatus.embassy}),
    ('green to red', MapColors.greenToRed, <AccessStatus>{}),
    ('colour-blind', MapColors.colorBlind, {AccessStatus.embassy}),
  ]) {
    test('$name: every status has its own colour, or stays dark', () {
      const all = AccessStatus.values;
      expect(all.where((status) => status.colorIn(colors) == null), {
        ...dark,
        AccessStatus.noData,
        AccessStatus.notSet,
      });
      final used = all.map((status) => status.colorIn(colors)).nonNulls;
      expect(used.toSet(), hasLength(used.length));
    });
  }
}
