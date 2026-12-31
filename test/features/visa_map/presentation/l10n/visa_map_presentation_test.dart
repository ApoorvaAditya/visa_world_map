import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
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
      test('does not say that others make up for a transit visa', () {
        final transit = TimelineCause.issued(transitVisaOf('CHN'));
        final visa = TimelineCause.issued(visaOf('USA'));
        String note(List<TimelineCause> causes, {bool isPast = false}) =>
            TimelineEntry.noEffect(
              date: dateOf('2027-01-01'),
              milestones: NonEmptyList.fromList(
                causes.whereType<DocumentMilestone>().toList(),
              ).getOrElse(() => fail('no milestones')),
            ).note(l10n, isPast: isPast) ??
            fail('no note');

        expect(note([transit]), l10n.timelineNoChangeTransit);
        expect(
          note([TimelineCause.expired(transitVisaOf('CHN'))]),
          l10n.timelineNoChangeTransit,
        );
        expect(note([transit, visa]), l10n.timelineNoChange);
        expect(note([transit], isPast: true), l10n.timelineNoChangePast);
      });

      test('every status, type and zone has its own name', () {
        allDifferent(AccessStatus.values.map((v) => v.label(l10n)));
        allDifferent(VisaType.values.map((v) => v.label(l10n)));
        allDifferent(Zone.values.map((v) => v.label(l10n)));
        allDifferent([
          for (final isPast in [false, true])
            for (final kind in ChangeKind.values)
              kind.counted(l10n, 3, isPast: isPast),
        ]);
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
        final causes = [
          TimelineCause.expired(visaOf('USA')),
          TimelineCause.tooShort(visaOf('USA')),
          TimelineCause.tooOld(visaOf('USA')),
        ];
        // What begins is said in one way, whenever that is.
        final beginnings = [
          TimelineCause.issued(visaOf('USA')),
          TimelineCause.newRules(passportOf('IND')),
        ];
        allDifferent([
          for (final isPast in [false, true])
            for (final cause in causes)
              cause.label(l10n, names, isPast: isPast),
          for (final cause in beginnings)
            cause.label(l10n, names, isPast: true),
        ]);
        allDifferent([
          for (final isPast in [false, true])
            for (final cause in [...causes, if (isPast) ...beginnings])
              cause.labelForPlace(l10n, names, isPast: isPast),
        ]);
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
      ('2027-12-20', '11 months left', null, 'Quedan 11 meses', null),
      (
        '2028-03-20',
        '1 yr 2 mo left',
        '1 year and 2 months left',
        '1 año y 2 meses',
        'Queda 1 año y 2 meses',
      ),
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

    for (final (date, ahead, ago, spanishAhead, spanishAgo) in [
      ('2027-01-16', 'Tomorrow', 'Yesterday', 'Mañana', 'Ayer'),
      ('2027-03-05', 'In 49 days', '49 days ago', 'En 49 días', 'Hace 49 días'),
      (
        '2027-12-20',
        'In 11 months',
        '11 months ago',
        'En 11 meses',
        'Hace 11 meses',
      ),
      ('2029-01-15', 'In 2 years', '2 years ago', 'En 2 años', 'Hace 2 años'),
      (
        '2028-06-15',
        'In 1 year and 5 months',
        '1 year and 5 months ago',
        'En 1 año y 5 meses',
        'Hace 1 año y 5 meses',
      ),
    ]) {
      test('until and since a change, $date', () {
        expect(until(date).ahead(l10n), ahead);
        expect(until(date).ago(l10n), ago);
        expect(until(date).ahead(es), spanishAhead);
        expect(until(date).ago(es), spanishAgo);
      });
    }

    test('since today is none', () {
      expect(until('2027-01-15').ago(l10n), 'Today');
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
    String effect(
      PlaceAccess before,
      PlaceAccess after, [
      AppLocalizations? language,
    ]) =>
        PlaceChange.between(placeOf('MEX'), before: before, after: after).match(
          () => fail('nothing changes'),
          (change) => change.effect(language ?? l10n, 'May 1'),
        );
    final month = entering(VisaType.visaFree, Stay.upTo(periodOf('P1M')));
    final week = entering(VisaType.visaFree, Stay.upTo(periodOf('P1W')));

    expect(effect(month, week), 'From May 1: Up to 1 week');
    expect(
      effect(month, entering(VisaType.visaFree)),
      'From May 1: Length of stay not known',
    );
    expect(
      effect(entering(VisaType.visaRequired), week),
      'From May 1 you need no visa. Up to 1 week',
    );
    expect(
      effect(week, entering(VisaType.visaRequired)),
      'From May 1 you need a visa from an embassy',
    );
  });

  test('a change without a known reason is named after what comes', () async {
    await initializeDateFormatting('en');
    PlaceAccess entering(VisaType type) => PlaceAccess.of(
      NonEmptyList.of(
        AccessWay.rule(
          passport: passportOf('IND'),
          option: EntryOption(
            type: type,
            stay: const None(),
            condition: const None(),
          ),
        ),
      ),
    );
    final entry =
        PlaceChange.between(
          placeOf('MEX'),
          before: entering(VisaType.visaFree),
          after: entering(VisaType.visaRequired),
        ).match(
          () => fail('nothing changes'),
          (change) => TimelineEntry.changed(
            date: dateOf('2027-05-01'),
            // It has nothing to do with Mexico.
            causes: NonEmptyList.of(TimelineCause.expired(visaOf('USA'))),
            changes: NonEmptyList.of(change),
          ),
        );
    expect(
      entry
          .linesFor(placeOf('MEX'), l10n, PlaceNames(const Locale('en')))
          .single
          .reason,
      AccessStatus.embassy.label(l10n),
    );
  });

  test('two passports of one country are named once', () {
    final names = PlaceNames(const Locale('en'));
    final first = passportOf('IND', expiry: '2027-06-30');
    final second = Passport(
      id: idOf('second passport'),
      issuer: first.issuer,
      validity: first.validity,
    );
    final entry = TimelineEntry.noPassport(
      date: dateOf('2027-07-01'),
      expired: NonEmptyList.of(first, [second]),
    );

    expect(entry.reasonLabels(l10n, names, isPast: false), [
      'Your India passport is no longer valid',
    ]);
    expect(entry.linesFor(placeOf('MEX'), l10n, names), hasLength(1));
  });

  test('every status reads as a sentence of its own', () {
    final es = lookupAppLocalizations(const Locale('es'));
    for (final language in [l10n, es]) {
      final sentences = {
        for (final status in AccessStatus.values)
          if (status != AccessStatus.notSet)
            language.changeEffect('X', status.name),
      };
      expect(sentences, hasLength(AccessStatus.values.length - 1));
    }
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
    ('green to blue', MapColors.greenToBlue, {AccessStatus.restricted}),
    ('green to red', MapColors.greenToRed, <AccessStatus>{}),
    ('colour-blind', MapColors.colorBlind, {AccessStatus.restricted}),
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
