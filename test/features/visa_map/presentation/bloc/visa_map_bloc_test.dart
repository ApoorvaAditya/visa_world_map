import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:visa_world_map/features/visa_map/application/load_visa_map.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/failures/visa_map_failure.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/map_app.dart';
import '../../../../helpers/visa_data.dart';

void main() {
  late VisaMapData data;
  setUpAll(() async => data = await shippedData());

  late FixedVisaMapRepository repository;
  late FakeClock clock;
  late VisaMapBloc bloc;

  setUp(() {
    repository = FixedVisaMapRepository(right(data));
    clock = FakeClock(DateTime(2026, 12, 27, 12));
    bloc = VisaMapBloc(LoadVisaMap(repository), clock);
    addTearDown(bloc.close);
  });

  final india = passportOf('IND');

  Future<VisaMapState> after(List<VisaMapEvent> events) async {
    events.forEach(bloc.add);
    await pumpEventQueue();
    return bloc.state;
  }

  Future<MapView> ready(List<VisaMapEvent> events) async =>
      switch (await after(events)) {
        VisaMapReady(:final view) => view,
        final other => fail('$other'),
      };

  AccessStatus? statusOf(MapView view, String place) =>
      view.access[placeOf(place)]?.status;

  test('documents that arrive before the data are not lost', () async {
    final waiting = await after([
      VisaMapEvent.documentsChanged([india]),
    ]);
    expect(waiting, VisaMapState.loading(documents: [india]));

    final state = await ready([const VisaMapEvent.started()]);
    expect(state.documents, [india]);
    expect(statusOf(state, 'IND'), AccessStatus.home);
    expect(state.date, dateOf('2026-12-27'));
  });

  test('a failed load keeps the documents and can be tried again', () async {
    const failure = VisaMapFailure.unreadableAsset('x');
    repository.result = left(failure);
    expect(
      await after([
        const VisaMapEvent.started(),
        VisaMapEvent.documentsChanged([india]),
      ]),
      VisaMapState.failed(failure, documents: [india]),
    );
    // Nothing to show or filter yet.
    expect(
      await after([
        VisaMapEvent.previewed(Some(dateOf('2027-02-01'))),
        const VisaMapEvent.filterToggled(AccessStatus.online),
        const VisaMapEvent.resumed(),
      ]),
      isA<VisaMapFailed>(),
    );

    repository.result = right(data);
    expect((await ready([const VisaMapEvent.started()])).documents, [india]);
  });

  test(
    'new documents change the map, not what the user is looking at',
    () async {
      final date = dateOf('2027-02-01');
      final state = await ready([
        const VisaMapEvent.started(),
        VisaMapEvent.documentsChanged([india]),
        VisaMapEvent.previewed(Some(date)),
        const VisaMapEvent.filterToggled(AccessStatus.noVisa),
        VisaMapEvent.documentsChanged([india, visaOf('USA')]),
      ]);
      expect(statusOf(state, 'MEX'), AccessStatus.noVisa);
      expect(state.preview, Some(date));
      expect(state.filter, {AccessStatus.noVisa});
    },
  );

  test('previewing shows another day and goes back', () async {
    final before = await ready([
      const VisaMapEvent.started(),
      VisaMapEvent.documentsChanged([india]),
    ]);
    expect(statusOf(before, 'MYS'), AccessStatus.noVisa);

    final later = await ready([
      VisaMapEvent.previewed(Some(dateOf('2027-01-01'))),
    ]);
    expect(later.date, dateOf('2027-01-01'));
    expect(statusOf(later, 'MYS'), AccessStatus.embassy);
    expect(later.reachable, before.reachable - 1);

    final back = await ready([const VisaMapEvent.previewed(None())]);
    expect(back, before);
  });

  test('a filter needs a passport that counts', () async {
    final passport = passportOf('IND', expiry: '2027-02-01');
    final filtered = await ready([
      const VisaMapEvent.started(),
      VisaMapEvent.documentsChanged([passport]),
      const VisaMapEvent.filterToggled(AccessStatus.noVisa),
    ]);
    expect(filtered.filter, {AccessStatus.noVisa});

    // Otherwise the list would be empty, with nothing to clear the filter.
    final expired = await ready([
      VisaMapEvent.previewed(Some(dateOf('2027-02-02'))),
    ]);
    expect(expired.filter, isEmpty);
    expect(expired.shows(placeOf('THA')), isTrue);

    final none = await ready([
      const VisaMapEvent.previewed(None()),
      const VisaMapEvent.filterToggled(AccessStatus.noVisa),
      const VisaMapEvent.documentsChanged([]),
    ]);
    expect(none.filter, isEmpty);
    final ignored = await ready([
      const VisaMapEvent.filterToggled(AccessStatus.noVisa),
    ]);
    expect(ignored.filter, isEmpty);
  });

  test('loading again keeps the documents', () async {
    await ready([
      const VisaMapEvent.started(),
      VisaMapEvent.documentsChanged([india]),
    ]);
    expect((await ready([const VisaMapEvent.started()])).documents, [india]);
  });

  test('today and earlier days are not a preview', () async {
    final state = await ready([
      const VisaMapEvent.started(),
      VisaMapEvent.previewed(Some(dateOf('2026-12-27'))),
    ]);
    expect(state.preview, const None());
  });

  test('filters add up and can be taken out', () async {
    final one = await ready([
      const VisaMapEvent.started(),
      VisaMapEvent.documentsChanged([india]),
      const VisaMapEvent.filterToggled(AccessStatus.noVisa),
    ]);
    expect(one.shows(placeOf('THA')), isTrue);
    expect(one.shows(placeOf('MEX')), isFalse);
    // Not on the map at all.
    expect(one.shows(placeOf('QQQ')), isFalse);

    final two = await ready([
      const VisaMapEvent.filterToggled(AccessStatus.embassy),
    ]);
    expect(two.shows(placeOf('MEX')), isTrue);

    final none = await ready([
      const VisaMapEvent.filterToggled(AccessStatus.noVisa),
      const VisaMapEvent.filterToggled(AccessStatus.embassy),
    ]);
    expect(none.filter, isEmpty);
    expect(none.shows(placeOf('PAK')), isTrue);
  });

  test('coming back on another day moves the map along', () async {
    final before = await ready([
      const VisaMapEvent.started(),
      VisaMapEvent.documentsChanged([india]),
      VisaMapEvent.previewed(Some(dateOf('2027-01-01'))),
    ]);
    expect(await ready([const VisaMapEvent.resumed()]), same(before));
    expect(before.timeline, isNotEmpty);

    clock.advance(const Duration(days: 10));
    final after = await ready([const VisaMapEvent.resumed()]);
    expect(after.today, dateOf('2027-01-06'));
    expect(after.preview, const None());
    expect(after.timeline, isEmpty);
  });

  test('without a passport nothing can be reached', () async {
    final state = await ready([const VisaMapEvent.started()]);
    expect(state.reachable, 0);
    expect(state.countOf(AccessStatus.notSet), data.catalog.places.length);
  });

  test('home does not count as a place you can reach', () async {
    final state = await ready([
      const VisaMapEvent.started(),
      VisaMapEvent.documentsChanged([passportOf('BRA')]),
    ]);
    expect(state.countOf(AccessStatus.home), 1);
    expect(state.reachable, 0);
  });
}
