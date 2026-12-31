import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/places/domain/value_objects/place_code.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_catalog.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/services/visa_advice.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/map_app.dart';
import '../../../helpers/visa_data.dart';

/// Uses the shipped rules: the advice is only as good as they are.
void main() {
  late VisaMapData data;
  setUpAll(() async => data = await shippedData());

  final india = passportOf('IND');
  const schengen = Issuer.zone(Zone.schengen);
  Issuer country(String code) => Issuer.country(placeOf(code));

  MapView holding(List<TravelDocument> documents) => readyMap(data, documents);
  VisaIdea visaIdeaOf(MapView view, Issuer issuer) =>
      visaIdeas(view).firstWhere((idea) => idea.issuer == issuer);
  VisaComparison compare(MapView view, String place) => VisaComparison.between(
    view,
    placeOf(place),
  ).getOrElse(() => fail('nothing to compare for $place'));

  group('ideas', () {
    test('start with the visa that opens the most places', () {
      final ideas = visaIdeas(holding([india]));

      expect(ideas.take(2).map((idea) => idea.issuer), [
        schengen,
        country('USA'),
      ]);
      final counts = [for (final idea in ideas) idea.newPlaces.length];
      expect(counts, [...counts]..sort((a, b) => b.compareTo(a)));
    });

    test('count exactly what the map would gain', () {
      final before = holding([india]);
      final idea = visaIdeaOf(before, country('USA'));
      final after = holding([india, visaOf('USA')]);
      final single = holding([
        india,
        visaOf('USA', entries: VisaEntries.single),
      ]);

      expect(idea.newPlaces.length, after.reachable - before.reachable);
      expect(idea.newWithSingleEntry, single.reachable - before.reachable);
      expect(idea.newWithSingleEntry, lessThan(idea.newPlaces.length));
      expect(idea.easierPlaces, greaterThan(0));
      expect(idea.newWithCondition, inExclusiveRange(0, idea.newPlaces.length));
    });

    test('name the Schengen area once, and who opens less of the rest', () {
      final ideas = visaIdeas(holding([india]));

      expect(ideas.where((idea) => idea.issuer is IssuerZone), hasLength(1));
      expect(visaIdeaOf(holding([india]), schengen).lessFrom.toSet(), {
        placeOf('CHE'),
        placeOf('ISL'),
        placeOf('LIE'),
        placeOf('NOR'),
      });
    });

    test('only count what your documents do not open already', () {
      final alone = visaIdeaOf(holding([india]), schengen);
      final withUs = visaIdeaOf(holding([india, visaOf('USA')]), schengen);

      expect(withUs.newPlaces.length, lessThan(alone.newPlaces.length));
    });

    test('leave out visas you hold, and ones that open only their country', () {
      final issuers = visaIdeas(
        holding([india, visaOf('USA'), visaOf('FRA'), visaOf('GBR')]),
      ).map((idea) => idea.issuer);

      expect(issuers, isNot(contains(country('USA'))));
      expect(issuers, isNot(contains(schengen)));
      expect(issuers, isNot(contains(country('NZL'))));
    });

    test(
      'are worth planning for when they open more than what they are for',
      () {
        final view = holding([india]);
        final all = visaIdeas(view);
        final planned = ideasToPlan(view).whereType<VisaIdea>();

        expect(planned.length, lessThan(all.length));
        expect(planned, everyElement(isIn(all)));
        expect(
          planned.map((idea) => idea.issuer),
          containsAll([schengen, country('USA')]),
        );
        for (final idea in all) {
          final others = idea.newPlaces.where(
            (change) => change.after.status != AccessStatus.covered,
          );
          expect(planned.contains(idea), others.isNotEmpty);
        }
        expect(
          ideasToPlan(holding([india, visaOf('USA')]))
              .whereType<VisaIdea>()
              .map((i) => i.issuer),
          isNot(contains(country('USA'))),
        );
      },
    );

    for (final (name, held, issuer) in [
      ('for one entry', visaOf('USA', entries: VisaEntries.single), 'USA'),
      ('about to expire', visaOf('USA', expiry: '2027-01-20'), 'USA'),
      ('from a member of a zone', visaOf('FRA'), 'schengen'),
    ]) {
      test('are not worth planning for when you have one $name', () {
        final wanted = issuer == 'schengen' ? schengen : country(issuer);
        List<Issuer> planned(List<TravelDocument> documents) => [
          for (final idea in ideasToPlan(
            holding(documents),
          ).whereType<VisaIdea>())
            idea.issuer,
        ];
        expect(planned([india]), contains(wanted));
        expect(planned([india, held]), isNot(contains(wanted)));
      });
    }

    test('do not take a transit visa for a visa you hold', () {
      final view = holding([india, transitVisaOf('USA')]);

      expect(visaIdeas(view), visaIdeas(holding([india])));
      expect(visaIdeaOf(view, country('USA')).newPlaces, isNotEmpty);
    });

    test('come back once a visa has expired', () {
      final view = holding([india, visaOf('USA', expiry: '2027-02-14')]);
      final later = MapView.of(
        data: data,
        documents: view.documents,
        today: dateOf('2027-02-15'),
      );

      expect(
        visaIdeas(view).map((idea) => idea.issuer),
        isNot(contains(country('USA'))),
      );
      expect(
        visaIdeas(later).map((idea) => idea.issuer),
        contains(country('USA')),
      );
    });

    test('need a passport with rules', () {
      expect(visaIdeas(holding([])), isEmpty);
      expect(visaIdeas(holding([passportOf('CHN')])), isEmpty);
    });
  });

  group('residence permits', () {
    PermitIdea permitOf(MapView view, Issuer issuer) =>
        permitIdeas(view).firstWhere((idea) => idea.issuer == issuer);
    List<Issuer> planned(List<TravelDocument> documents) => [
      for (final idea in ideasToPlan(holding(documents)))
        if (idea is PermitIdea) idea.issuer,
    ];

    test('count exactly what the map would gain', () {
      final before = holding([india]);
      final idea = permitOf(before, country('USA'));
      int gain(TravelDocument document) =>
          holding([india, document]).reachable - before.reachable;

      expect(
        idea.newPlaces.length,
        gain(
          ResidencePermit(
            id: idOf('permit'),
            issuer: placeOf('USA'),
            validity: validityOf(expiry: '2035-01-01'),
          ),
        ),
      );
      expect(
        idea.newWhenPermanent,
        gain(
          PermanentResidence(
            id: idOf('green card'),
            issuer: placeOf('USA'),
            since: before.today,
          ),
        ),
      );
      expect(idea.newWhenPermanent, greaterThan(idea.newPlaces.length));
    });

    test('with as many new places go by how many get easier', () {
      final ideas = ideasToPlan(holding([india]));
      final ties = [
        for (final (index, next) in ideas.skip(1).indexed)
          if (ideas[index] case final idea
              when idea.newPlaces.length == next.newPlaces.length)
            (idea.easierPlaces, next.easierPlaces),
      ];

      expect(ties, isNotEmpty);
      for (final (first, second) in ties) {
        expect(first, greaterThanOrEqualTo(second));
      }
    });

    test('are planned among the visas, by how much they open', () {
      final ideas = ideasToPlan(holding([india]));
      final counts = [for (final idea in ideas) idea.newPlaces.length];

      expect(counts, [...counts]..sort((a, b) => b.compareTo(a)));
      expect(ideas.take(3).map((idea) => (idea.kind, idea.issuer)), [
        (IdeaKind.visa, schengen),
        (IdeaKind.permit, schengen),
        (IdeaKind.visa, country('USA')),
      ]);
    });

    test('help where you need no visa to go', () {
      final view = holding([india]);
      expect(view.access[placeOf('QAT')]?.status, AccessStatus.noVisa);
      expect(planned([india]), contains(country('QAT')));
    });

    test('are left out for one you hold, and for your own country', () {
      final permit = ResidencePermit(
        id: idOf('permit'),
        issuer: placeOf('USA'),
        validity: validityOf(expiry: '2035-01-01'),
      );
      expect(planned([india]), contains(country('USA')));
      expect(planned([india, permit]), isNot(contains(country('USA'))));
      expect(
        planned([india, passportOf('USA')]),
        isNot(contains(country('USA'))),
      );
    });

    test('are found by who issues them', () {
      final view = holding([india]);
      for (final kind in IdeaKind.values) {
        final idea = ideaOf(view, kind, country('USA')).toNullable();
        expect((idea?.kind, idea?.issuer), (kind, country('USA')));
        expect(ideaOf(view, kind, country('IND')), const None());
      }
    });

    test('need a passport', () {
      expect(permitIdeas(holding([])), isEmpty);
    });
  });

  group('comparing visas for one country', () {
    Issuer? easiest(VisaComparison comparison) =>
        comparison.easiest.toNullable()?.issuer;
    Issuer? opensMost(VisaComparison comparison) =>
        comparison.opensMost.toNullable()?.issuer;

    test('another visa is better when it opens more on the way', () {
      final view = holding([india]);
      final comparison = compare(view, 'MEX');

      expect(opensMost(comparison), schengen);
      expect(easiest(comparison), isNull);
      final own = comparison.own.toNullable()!;
      expect(own.newPlaces.map((c) => c.place), [placeOf('MEX')]);
      expect(own.newBesides(placeOf('MEX')), 0);
      expect(comparison.others.map((idea) => idea.issuer), [
        schengen,
        country('USA'),
        ...[country('GBR'), country('CAN')],
        country('JPN'),
      ]);
      for (final idea in comparison.others) {
        final change = idea.changeOf(placeOf('MEX')).toNullable()!;
        expect(change.after.status, AccessStatus.noVisa);
      }
    });

    test('one visa alone is not the best at anything', () {
      final comparison = compare(holding([india]), 'BRA');

      expect(comparison.others, isEmpty);
      expect(easiest(comparison), isNull);
      expect(opensMost(comparison), isNull);
    });

    test('its own visa is easiest when you can apply for it online', () {
      final comparison = compare(holding([india]), 'ALB');

      expect(easiest(comparison), country('ALB'));
      expect(opensMost(comparison), schengen);
      expect(comparison.options.take(2).map((idea) => idea.issuer), [
        country('ALB'),
        schengen,
      ]);
    });

    test('one visa can be the easiest and open the most', () {
      final comparison = compare(holding([india]), 'GBR');

      expect(easiest(comparison), country('GBR'));
      expect(opensMost(comparison), country('GBR'));
    });

    test('what opens the most says so with the number shown', () {
      final view = holding([india]);
      for (final place in view.access.keys) {
        if (VisaComparison.between(view, place) case Some(
          value: final comparison,
        )) {
          if (comparison.opensMost case Some(value: final most)) {
            for (final idea in comparison.options) {
              if (idea == most) continue;
              expect(
                most.newBesides(place),
                greaterThan(idea.newBesides(place)),
                reason: place.value,
              );
            }
          }
        }
      }
    });

    test('a Schengen country is not compared with Schengen', () {
      final comparison = compare(holding([india]), 'NOR');

      expect(
        comparison.own.toNullable()!.newBesides(placeOf('NOR')),
        greaterThan(28),
      );
      expect(
        comparison.others.map((idea) => idea.issuer),
        isNot(contains(schengen)),
      );
    });

    test('a territory without visas of its own needs another one', () {
      final comparison = compare(holding([india]), 'PRI');

      expect(comparison.own, const None());
      expect(comparison.others.single.issuer, country('USA'));
    });

    test('the options start with the marked ones, and name each once', () {
      List<Issuer> options(String place) => [
        for (final idea in compare(holding([india]), place).options)
          idea.issuer,
      ];
      // Another one opens the most; its own comes next.
      expect(options('MEX').take(3), [
        schengen,
        country('MEX'),
        country('USA'),
      ]);
      expect(options('MEX'), hasLength(6));
      // Its own is marked, or the only one.
      expect(options('GBR').first, country('GBR'));
      expect(options('BRA'), [country('BRA')]);
      // There is none of its own.
      expect(options('PRI').first, country('USA'));
      for (final place in ['MEX', 'GBR', 'PRI']) {
        expect(options(place).toSet(), hasLength(options(place).length));
      }
    });

    test('its own visa alone is worth saying when it opens other places', () {
      final view = holding([india]);
      expect(compare(view, 'BRA').isWorthSaying, isFalse);
      expect(compare(view, 'NOR').isWorthSaying, isTrue);
      expect(compare(view, 'MEX').isWorthSaying, isTrue);
      expect(compare(view, 'PRI').isWorthSaying, isTrue);
    });

    test('there is nothing to compare without a need for a visa', () {
      Option<VisaComparison> between(MapView view, PlaceCode place) =>
          VisaComparison.between(view, place);

      expect(between(holding([]), placeOf('MEX')), const None());
      expect(between(holding([india]), placeOf('IND')), const None());
      expect(between(holding([india]), placeOf('NPL')), const None());
      expect(
        between(holding([india, visaOf('USA')]), placeOf('MEX')),
        const None(),
      );
    });

    test('nor when no visa is known to help', () {
      final view = holding([india]);
      final closed = view.access.entries
          .where((e) => e.value.status == AccessStatus.restricted)
          .map((e) => VisaComparison.between(view, e.key));

      expect(closed, contains(const None()));
    });
  });
}
