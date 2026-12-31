import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' hide State;
import 'package:mocktail/mocktail.dart';
import 'package:visa_world_map/features/reminders/application/schedule_reminders.dart';
import 'package:visa_world_map/features/reminders/domain/entities/reminder_note.dart';
import 'package:visa_world_map/features/reminders/presentation/widgets/reminders_sync.dart';
import 'package:visa_world_map/features/settings/domain/entities/app_settings.dart';
import 'package:visa_world_map/features/settings/domain/value_objects/reminders_preference.dart';
import 'package:visa_world_map/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/travel_documents/domain/repositories/i_demo_travel_documents_repository.dart';
import 'package:visa_world_map/features/travel_documents/presentation/bloc/travel_documents_bloc.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';
import 'package:visa_world_map/features/visa_map/domain/value_objects/access_status.dart';
import 'package:visa_world_map/features/visa_map/presentation/bloc/visa_map_bloc.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/map_app.dart';
import '../../../helpers/pump_app.dart';
import '../../../helpers/visa_data.dart';

class _MockSchedule extends Mock implements ScheduleReminders;

void main() {
  late VisaMapData data;
  setUpAll(() async => data = await shippedData());

  final visa = visaOf('USA', expiry: '2027-06-30');
  final passport = passportOf('IND', expiry: '2030-01-01');
  final isOn = SettingsState.ready(
    AppSettings.defaults.copyWith(reminders: RemindersPreference.on),
  );

  late _MockSchedule schedule;
  late MockSettingsBloc settings;
  late MockTravelDocumentsBloc documents;
  late MockVisaMapBloc map;
  late StreamController<SettingsState> settingsStates;
  late StreamController<TravelDocumentsState> documentStates;
  late StreamController<VisaMapState> mapStates;

  setUp(() {
    schedule = _MockSchedule();
    when(() => schedule(any())).thenAnswer((_) async => right(unit));
    settings = MockSettingsBloc();
    documents = MockTravelDocumentsBloc();
    map = MockVisaMapBloc();
    settingsStates = StreamController();
    documentStates = StreamController();
    mapStates = StreamController();
  });

  tearDown(() async {
    await settingsStates.close();
    await documentStates.close();
    await mapStates.close();
  });

  TravelDocumentsState stored(
    List<TravelDocument> documents, {
    DocumentsMode mode = DocumentsMode.stored,
  }) => TravelDocumentsState.ready(documents.lock, mode: mode);

  MapView view(List<TravelDocument> documents, {String today = '2027-01-02'}) =>
      MapView.of(data: data, documents: documents, today: dateOf(today));

  Future<void> pump(
    WidgetTester tester, {
    SettingsState? settingsState,
    TravelDocumentsState? documentsState,
    VisaMapState? mapState,
    Locale locale = const Locale('en'),
  }) async {
    whenListen(
      settings,
      settingsStates.stream,
      initialState: settingsState ?? isOn,
    );
    whenListen(
      documents,
      documentStates.stream,
      initialState: documentsState ?? stored([visa]),
    );
    whenListen(
      map,
      mapStates.stream,
      initialState: mapState ?? VisaMapState.ready(view([visa])),
    );
    await tester.pumpApp(
      MultiBlocProvider(
        providers: [
          BlocProvider<SettingsBloc>.value(value: settings),
          BlocProvider<TravelDocumentsBloc>.value(value: documents),
          BlocProvider<VisaMapBloc>.value(value: map),
          RepositoryProvider<ScheduleReminders>.value(value: schedule),
        ],
        child: const RemindersSync(child: SizedBox()),
      ),
      locale: locale,
    );
  }

  /// The lists handed over so far, in order.
  List<List<ReminderNote>> handedOver() =>
      verify(() => schedule(captureAny())).captured
          .whereType<List<ReminderNote>>()
          .toList();

  void expectNothing() => verifyNever(() => schedule(any()));

  testWidgets('hands over what is coming when the app starts', (tester) async {
    await pump(tester);
    expect(handedOver().single, [
      ReminderNote(
        day: dateOf('2027-05-30'),
        title: 'Your United States visa ends soon',
        body:
            'It is valid until Jun 30, 2027, in one month. Renew it before you '
            'travel.',
      ),
      ReminderNote(
        day: dateOf('2027-06-23'),
        title: 'Your United States visa ends soon',
        body: 'It is valid until Jun 30, 2027, in one week.',
      ),
    ]);
  });

  testWidgets('in the language of the app', (tester) async {
    await pump(tester, locale: const Locale('es'));
    expect(
      handedOver().single.first.title,
      'Tu visado de Estados Unidos caduca pronto',
    );
  });

  testWidgets('says why places get harder to enter', (tester) async {
    final both = [passport, visaOf('USA', expiry: '2028-06-30')];
    await pump(
      tester,
      documentsState: stored(both),
      mapState: VisaMapState.ready(view(both)),
    );
    final notes = handedOver().single;
    expect(
      notes.where(
        (note) =>
            note.title.contains('harder to enter next week') &&
            note.body.startsWith('From '),
      ),
      isNotEmpty,
    );
    expect(
      notes.map((note) => note.body),
      contains(startsWith('It is valid until Jan 1, 2030, in six months.')),
    );
  });

  testWidgets('does nothing while they are off or unknown', (tester) async {
    await pump(
      tester,
      settingsState: const SettingsState.ready(AppSettings.defaults),
    );
    expectNothing();
    settingsStates.add(isOn);
    await tester.pumpAndSettle();
    expect(handedOver(), hasLength(1));
  });

  testWidgets('waits for the settings, the documents and the map', (
    tester,
  ) async {
    await pump(
      tester,
      settingsState: const SettingsState.initial(),
      documentsState: const TravelDocumentsState.initial(),
      mapState: const VisaMapState.loading(),
    );
    settingsStates.add(isOn);
    await tester.pumpAndSettle();
    documentStates.add(stored([visa]));
    await tester.pumpAndSettle();
    expectNothing();
    mapStates.add(VisaMapState.ready(view([visa])));
    await tester.pumpAndSettle();
    expect(handedOver(), hasLength(1));
  });

  testWidgets('follows the documents and the day, not the filter', (
    tester,
  ) async {
    await pump(tester);
    clearInteractions(schedule);
    mapStates.add(
      VisaMapState.ready(view([visa]).toggling(AccessStatus.noVisa)),
    );
    await tester.pumpAndSettle();
    expectNothing();

    mapStates.add(VisaMapState.ready(view([visa], today: '2027-06-01')));
    await tester.pumpAndSettle();
    expect(handedOver().single, hasLength(1));

    documentStates.add(stored([]));
    await tester.pumpAndSettle();
    // The map does not know yet.
    expectNothing();
    mapStates.add(VisaMapState.ready(view([], today: '2027-06-01')));
    await tester.pumpAndSettle();
    expect(handedOver().single, isEmpty);
  });

  testWidgets('leaves them as they are during a demo', (tester) async {
    await pump(tester);
    clearInteractions(schedule);
    documentStates.add(stored([], mode: DocumentsMode.demoCanCopy));
    await tester.pumpAndSettle();
    mapStates.add(VisaMapState.ready(view([])));
    await tester.pumpAndSettle();
    // A copy of the user's own.
    documentStates.add(stored([visa], mode: DocumentsMode.demo));
    await tester.pumpAndSettle();
    mapStates.add(VisaMapState.ready(view([visa])));
    await tester.pumpAndSettle();
    documentStates.add(stored([passport], mode: DocumentsMode.demo));
    await tester.pumpAndSettle();
    mapStates.add(VisaMapState.ready(view([passport])));
    await tester.pumpAndSettle();
    expectNothing();

    // Until the map shows the user's own again, it must not be read.
    documentStates.add(stored([visa]));
    await tester.pumpAndSettle();
    expectNothing();
    mapStates.add(VisaMapState.ready(view([visa])));
    await tester.pumpAndSettle();
    expect(handedOver().single, hasLength(2));
  });
}
