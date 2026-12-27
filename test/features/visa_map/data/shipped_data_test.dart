// Checks the files in `assets/` themselves: they are written by scripts and
// by hand, and a mistake in them is a wrong answer in the app.
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/app_language.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/visa_type.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/visa_data.dart';

void main() {
  late VisaMapData data;
  late VisaCatalog catalog;
  late PassportRules india;

  setUpAll(() async {
    data = await shippedData();
    catalog = data.catalog;
    india = catalog.passports[placeOf('IND')]!;
  });

  test('every place on the map is known, and the other way round', () {
    expect(data.outline.positions.keys.toSet(), catalog.places.keys.toSet());
    final drawn = {
      for (final shape in data.outline.shapes)
        if (shape.place case Some(value: final place)) place,
    };
    expect(catalog.places.keys, containsAll(drawn));
    // Whatever has no shape can still be tapped as a dot.
    for (final place in catalog.places.keys) {
      if (drawn.contains(place)) continue;
      expect(data.outline.positions[place]!.isDot, isTrue, reason: '$place');
    }
  });

  test('coordinates are on the globe', () {
    for (final shape in data.outline.shapes) {
      for (final polygon in shape.polygons) {
        expect(polygon.border.length, greaterThan(2));
        for (final p in [
          ...polygon.border,
          ...polygon.holes.expand((h) => h),
        ]) {
          expect(p.lat, inInclusiveRange(-90, 90));
          expect(p.lng, inInclusiveRange(-180, 180));
        }
      }
    }
  });

  test('zones have their number of members', () {
    expect(catalog.zones[Zone.schengen], hasLength(29));
    expect(catalog.zones[Zone.eu], hasLength(27));
    expect(catalog.zones[Zone.gcc], hasLength(6));
    expect(catalog.zones[Zone.schengen], isNot(contains(placeOf('CYP'))));
  });

  test('zones, coverage and rules only name known places', () {
    final known = catalog.places.keys.toSet();
    final named = <PlaceCode>{
      ...catalog.zones.values.expand((members) => members),
      for (final rule in catalog.coverage) ...rule.covers,
      ...india.requirements.keys,
      ...india.perks.keys,
      for (final perk in india.perks.values.expand((p) => p))
        for (final issuer in perk.issuers)
          if (issuer case IssuerCountry(:final code)) code,
    };
    expect(named.difference(known), isEmpty);
  });

  test('whoever a perk names can be picked as an issuer', () {
    for (final perk in india.perks.values.expand((p) => p)) {
      for (final issuer in perk.issuers) {
        if (issuer case IssuerCountry(:final code)) {
          expect(catalog.places[code]!.issuesDocuments, isTrue);
        }
      }
    }
  });

  test('the Indian passport has a rule for every other place', () {
    final missing = catalog.places.keys.toSet().difference(
      india.requirements.keys.toSet(),
    );
    expect(missing, {
      placeOf('IND'),
      // US Minor Outlying Islands: no civilians, not on the source page.
      placeOf('UMI'),
    });
  });

  test('options go from easiest to hardest', () {
    for (final requirement in india.requirements.values.expand(
      (all) => all.items,
    )) {
      final order = [
        for (final option in requirement.options.items)
          option.type.status.index,
      ];
      expect(order, [...order]..sort());
    }
  });

  test('conditions exist in every language of the app', () {
    for (final perk in india.perks.values.expand((p) => p)) {
      if (perk.condition case Some(value: final text)) {
        expect(text.byLanguage.keys.toSet(), {
          for (final language in AppLanguage.values) language.code,
        });
      }
    }
  });

  test('a sample of rows says what the source page says', () {
    final today = dateOf('2026-12-27');
    Map<VisaType, String?> optionsOf(String place) => {
      for (final option
          in india
              .requirementOn(today, placeOf(place))
              .toNullable()!
              .options
              .items)
        option.type: option.stay.map((stay) => '$stay').toNullable(),
    };

    expect(optionsOf('NPL').keys, [VisaType.freeMovement]);
    expect(optionsOf('THA').keys, [VisaType.visaFree]);
    expect(optionsOf('LKA').keys, [VisaType.visaOnArrival, VisaType.eta]);
    expect(optionsOf('PHL').keys, [VisaType.visaFree, VisaType.eVisa]);
    expect(optionsOf('FRA').keys, [VisaType.visaRequired]);
    expect(optionsOf('PAK').keys, [VisaType.admissionRestricted]);
    // For groups only, so not for a solo traveller.
    expect(optionsOf('TUN').keys, [VisaType.visaRequired]);
    expect(optionsOf('PHL')[VisaType.visaFree], contains('14'));
    expect(optionsOf('PHL')[VisaType.eVisa], contains('59'));
  });
}
