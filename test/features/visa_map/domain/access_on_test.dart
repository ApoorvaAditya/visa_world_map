import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/place_access.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/services/access_on.dart';
import 'package:visa_world_map/features/visa_map/domain/services/ease_suggestions.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/localized_text.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/stay.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/visa_data.dart';

void main() {
  late VisaCatalog catalog;
  setUpAll(() async => catalog = (await shippedData()).catalog);

  final india = passportOf('IND');

  Map<PlaceCode, PlaceAccess> access(
    List<TravelDocument> documents, {
    String on = '2026-12-27',
  }) => accessOn(dateOf(on), documents, catalog);

  AccessStatus status(
    String place,
    List<TravelDocument> documents, {
    String on = '2026-12-27',
  }) => access(documents, on: on)[placeOf(place)]!.status;

  test('without a passport nothing is set, whatever else you hold', () {
    for (final documents in <List<TravelDocument>>[
      [],
      [visaOf('USA')],
      [passportOf('IND', expiry: '2026-12-26'), visaOf('USA')],
    ]) {
      expect(access(documents).values.map((a) => a.status).toSet(), {
        AccessStatus.notSet,
      });
    }
  });

  test('one more document changes just what is asked for apart', () {
    final today = dateOf('2026-12-27');
    final held = [india, passportOf('CHE'), visaOf('GBR')];
    final before = access(held);
    for (final code in catalog.issuersThatOpenMore([india])) {
      for (final document in <EntryDocument>[
        visaOf(code.value),
        permitOf(code.value),
      ]) {
        final after = access([...held, document]);
        final changed = accessAdding(document, today, held, catalog);
        expect({...before, ...changed}, after, reason: '$document');
      }
    }
    expect(accessAdding(visaOf('USA'), today, [], catalog).values.toSet(), {
      PlaceAccess.notSet,
    });
  });

  test('a transit visa opens nothing, not even its own country', () {
    final transit = [india, transitVisaOf('USA'), transitVisaOf('CHN')];
    expect(access(transit), access([india]));
    // A visa would.
    expect(status('MEX', [india, visaOf('USA')]), AccessStatus.noVisa);
    expect(status('MEX', transit), AccessStatus.embassy);
    expect(status('USA', transit), AccessStatus.embassy);
  });

  test('an Indian passport alone', () {
    expect(status('IND', [india]), AccessStatus.home);
    expect(status('THA', [india]), AccessStatus.noVisa);
    expect(status('IDN', [india]), AccessStatus.onArrival);
    expect(status('VNM', [india]), AccessStatus.online);
    expect(status('MEX', [india]), AccessStatus.embassy);
    expect(status('PAK', [india]), AccessStatus.restricted);
    expect(status('UMI', [india]), AccessStatus.noData);
  });

  test('Taiwan takes visas for ten years after they expired', () {
    final visa = visaOf('USA', expiry: '2020-01-31');
    expect(status('TWN', [india, visa]), AccessStatus.online);
    expect(status('MEX', [india, visa]), AccessStatus.embassy);
    expect(status('TWN', [india, visa], on: '2030-01-31'), AccessStatus.online);
    expect(
      status('TWN', [india, visa], on: '2030-02-01'),
      AccessStatus.embassy,
    );
    final permit = permitOf('USA', expiry: '2020-01-31');
    expect(status('TWN', [india, permit]), AccessStatus.embassy);
  });

  test('conditions belong to the easiest way', () {
    bool hasCondition(String place) =>
        access([india])[placeOf(place)]!.hasCondition;
    expect(hasCondition('QAT'), isTrue);
    expect(hasCondition('MEX'), isFalse);
    expect(hasCondition('IND'), isFalse);
  });

  test('a passport without rules still has a home and covers', () {
    final documents = [passportOf('BRA'), visaOf('USA')];
    expect(status('BRA', documents), AccessStatus.home);
    expect(status('USA', documents), AccessStatus.covered);
    expect(status('PRI', documents), AccessStatus.covered);
    // Perks belong to the Indian passport.
    expect(status('MEX', documents), AccessStatus.noData);
  });

  test('a US visa opens Mexico, whatever the number of entries', () {
    expect(status('MEX', [india, visaOf('USA')]), AccessStatus.noVisa);
    expect(
      status('MEX', [india, visaOf('USA', entries: VisaEntries.single)]),
      AccessStatus.noVisa,
    );
  });

  test('perks for multiple entries stay locked with a single entry', () {
    expect(status('BMU', [india, visaOf('USA')]), AccessStatus.noVisa);
    expect(
      status('BMU', [india, visaOf('USA', entries: VisaEntries.single)]),
      AccessStatus.embassy,
    );
  });

  test('a Schengen permit does not open Gibraltar, a multiple visa does', () {
    expect(status('GIB', [india, permitOf('FRA')]), AccessStatus.embassy);
    expect(status('GIB', [india, visaOf('FRA')]), AccessStatus.noVisa);
  });

  test('only a permanent US permit opens Canada', () {
    expect(status('CAN', [india, permitOf('USA')]), AccessStatus.embassy);
    expect(
      status('CAN', [india, permanentPermitOf('USA')]),
      AccessStatus.noVisa,
    );
  });

  test('a Schengen visa covers the whole area and its microstates', () {
    final documents = [india, visaOf('DEU')];
    for (final place in ['DEU', 'FRA', 'CHE', 'MCO', 'VAT', 'ALA']) {
      expect(status(place, documents), AccessStatus.covered, reason: place);
    }
    for (final place in ['IRL', 'GRL', 'GUF']) {
      expect(status(place, documents), AccessStatus.embassy, reason: place);
    }
  });

  test('Peru needs six more months on the visa', () {
    final documents = [india, visaOf('USA', expiry: '2027-08-31')];
    expect(status('PER', documents, on: '2027-02-28'), AccessStatus.noVisa);
    expect(status('PER', documents, on: '2027-03-01'), AccessStatus.embassy);
    // Mexico does not mind.
    expect(status('MEX', documents, on: '2027-08-31'), AccessStatus.noVisa);
    expect(status('MEX', documents, on: '2027-09-01'), AccessStatus.embassy);
  });

  test('announced changes start on their day', () {
    expect(status('MYS', [india], on: '2026-12-31'), AccessStatus.noVisa);
    expect(status('MYS', [india], on: '2027-01-01'), AccessStatus.embassy);
  });

  test('a longer stay wins within a group', () {
    final best = access([india, visaOf('USA')])[placeOf('PHL')]!.best;
    expect(best.flatMap((way) => way.stay), Some(Stay.upTo(periodOf('P30D'))));
  });

  test('ways are sorted and the first one gives the status', () {
    final all = access([
      india,
      passportOf('BRA'),
      visaOf('USA'),
      permitOf('ARE'),
      visaOf('GBR'),
    ]);
    for (final MapEntry(key: place, value: answer) in all.entries) {
      final order = answer.ways.map((way) => way.status.index).toList();
      expect(order, [...order]..sort(), reason: '$place');
      if (answer.ways.isNotEmpty) {
        expect(answer.ways.first.status, answer.status);
      }
    }
  });

  test('a filter finds both general ways, but not ones made pointless', () {
    expect(access([india])[placeOf('KHM')]!.groups, {
      AccessStatus.onArrival,
      AccessStatus.online,
    });
    expect(access([india, visaOf('USA')])[placeOf('MEX')]!.groups, {
      AccessStatus.noVisa,
    });
    expect(access([])[placeOf('MEX')]!.groups, {AccessStatus.notSet});
  });

  group('Stay', () {
    test('compares', () {
      final month = Stay.upTo(periodOf('P1M'));
      final year = Stay.upTo(periodOf('P1Y'));
      const forever = Stay.unlimited();
      expect(year.isLongerThan(month), isTrue);
      expect(month.isLongerThan(year), isFalse);
      expect(forever.isLongerThan(year), isTrue);
      expect(year.isLongerThan(forever), isFalse);
      expect(forever.isLongerThan(forever), isFalse);
    });
  });

  group('LocalizedText', () {
    test('falls back to English', () {
      final text = LocalizedText.create({'en': 'Hi', 'es': 'Hola'})
          .getOrElse(() => fail('valid'));
      expect(text.inLanguage('es'), 'Hola');
      expect(text.inLanguage('fr'), 'Hi');
      expect(LocalizedText.create({'es': 'Hola'}).isNone(), isTrue);
    });
  });

  group('easeSuggestions', () {
    List<EaseSuggestion> suggest(
      String place,
      List<TravelDocument> documents,
    ) => easeSuggestions(
      place: placeOf(place),
      current: status(place, documents),
      date: dateOf('2026-12-27'),
      documents: documents,
      catalog: catalog,
    );

    test('names what would help, easiest first', () {
      final mexico = suggest('MEX', [india]);
      expect(mexico.single.status, AccessStatus.noVisa);
      expect(
        mexico.single.issuers.items,
        contains(Issuer.country(placeOf('USA'))),
      );
      final statuses = [
        for (final s in suggest('ALB', [india])) s.status.index,
      ];
      expect(statuses, [...statuses]..sort());
    });

    test('names a document of yours that ends too soon', () {
      final visa = visaOf('USA', expiry: '2027-02-14');
      final peru = suggest('PER', [india, visa]).first;
      expect(
        peru.tooShort,
        Some((document: visa, lastDay: dateOf('2027-02-14'))),
      );
      expect(suggest('PER', [india]).first.tooShort, const None());
    });

    test('has only permits left next to a comparison of new visas', () {
      Iterable<AcceptedDocument> left(EaseSuggestion suggestion) => suggestion
          .besidesNewVisas
          .match(() => const [], (rest) => rest.accepts.items);
      expect(left(suggest('MEX', [india]).single), [
        AcceptedDocument.permanentPermit,
      ]);
      expect(left(suggest('IRL', [india]).single), isEmpty);

      // One of yours that ends too soon is not a new visa.
      final peru = suggest('PER', [
        india,
        visaOf('USA', expiry: '2027-02-14'),
      ]).first;
      expect(peru.besidesNewVisas, Some(peru));
    });

    test('says that a Schengen visa covers France', () {
      final france = suggest('FRA', [india]).single;
      expect(france.status, AccessStatus.covered);
      expect(france.issuers.items, [const Issuer.zone(Zone.schengen)]);
    });

    test('is empty when nothing would be easier, or without a passport', () {
      expect(suggest('MEX', [india, visaOf('USA')]), isEmpty);
      expect(suggest('THA', [india]), isEmpty);
      expect(suggest('MEX', []), isEmpty);
    });
  });
}
