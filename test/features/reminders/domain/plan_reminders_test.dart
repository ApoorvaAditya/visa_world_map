import 'package:flutter_test/flutter_test.dart';
import 'package:visa_world_map/features/reminders/domain/entities/reminder.dart';
import 'package:visa_world_map/features/reminders/domain/services/plan_reminders.dart';
import 'package:visa_world_map/features/travel_documents/domain/entities/travel_document.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/map_view.dart';
import 'package:visa_world_map/features/visa_map/domain/entities/visa_map_data.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/visa_data.dart';

void main() {
  late VisaMapData data;
  setUpAll(() async => data = await shippedData());

  List<Reminder> plan(
    List<TravelDocument> documents, {
    String today = '2027-01-02',
  }) => planReminders(
    MapView.of(data: data, documents: documents, today: dateOf(today)),
  );

  List<(String, ReminderLead)> leadsOf(
    TravelDocument document, {
    String today = '2027-01-02',
  }) => [
    for (final reminder in plan([document], today: today))
      if (reminder is DocumentEndsReminder) (reminder.day.iso, reminder.lead),
  ];

  test('a passport is mentioned six months and one month before', () {
    expect(leadsOf(passportOf('IND', expiry: '2028-08-31')), [
      // February has no 31st.
      ('2028-02-29', ReminderLead.sixMonths),
      ('2028-07-31', ReminderLead.oneMonth),
    ]);
  });

  test('others one month and one week before', () {
    for (final document in [
      visaOf('USA', expiry: '2027-06-30'),
      transitVisaOf('USA', expiry: '2027-06-30'),
      permitOf('USA', expiry: '2027-06-30'),
    ]) {
      expect(leadsOf(document), [
        ('2027-05-30', ReminderLead.oneMonth),
        ('2027-06-23', ReminderLead.oneWeek),
      ], reason: '$document');
    }
  });

  test('not once the day has gone by', () {
    final visa = visaOf('USA', expiry: '2027-06-30');
    expect(leadsOf(visa, today: '2027-05-30'), hasLength(2));
    expect(leadsOf(visa, today: '2027-05-31'), hasLength(1));
    expect(leadsOf(visa, today: '2027-06-24'), isEmpty);
  });

  test('nothing about what does not end', () {
    expect(plan([permanentPermitOf('USA')]), isEmpty);
  });

  test('a visa with too little time left, a week before that', () {
    final reminders = plan([
      passportOf('IND', expiry: '2040-01-01'),
      visaOf('USA', expiry: '2028-06-30'),
    ]);
    final changes = reminders.whereType<AccessChangesReminder>().toList();
    expect(changes, isNotEmpty);
    for (final reminder in changes) {
      expect(reminder.harder, greaterThan(0));
      expect(reminder.day, reminder.change.date.addDays(-7));
      // The day it ends has reminders of its own.
      expect(reminder.change.date.iso, isNot('2028-07-01'));
    }
    final days = [for (final reminder in reminders) reminder.day.iso];
    expect(days, [...days]..sort());
  });
}
