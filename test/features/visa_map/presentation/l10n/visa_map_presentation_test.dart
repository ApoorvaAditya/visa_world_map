import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:material_ui/material_ui.dart';
import 'package:visa_world_map/features/places/presentation/l10n/place_names.dart';
import 'package:visa_world_map/features/travel_documents/domain/failures/travel_documents_failure.dart';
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
