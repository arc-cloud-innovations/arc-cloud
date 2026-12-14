import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_calendar/data/models/event.dart';
import 'package:flutter_calendar/data/models/reminder.dart';
import 'package:flutter_calendar/data/repositories/calendar_repository.dart';

void main() {
  group('CalendarRepository', () {
    late CalendarRepository repo;

    setUp(() {
      repo = CalendarRepository();
    });

    test('add and retrieve events', () {
      final event = Event(
        id: '1',
        title: 'Test Event',
        dateTime: DateTime.now(),
      );
      repo.addEvent(event);
      expect(repo.getAllEvents(), contains(event));
    });

    test('remove event', () {
      final event = Event(id: '2', title: 'To Delete', dateTime: DateTime.now());
      repo.addEvent(event);
      repo.removeEvent(event.id);
      expect(repo.getAllEvents(), isNot(contains(event)));
    });

    test('add and retrieve reminders', () {
      final reminder = Reminder(
        id: 'r1',
        message: 'Test Reminder',
        dateTime: DateTime.now(),
      );
      repo.addReminder(reminder);
      expect(repo.getAllReminders(), contains(reminder));
    });

    test('remove reminder', () {
      final reminder = Reminder(id: 'r2', message: 'Delete Me', dateTime: DateTime.now());
      repo.addReminder(reminder);
      repo.removeReminder(reminder.id);
      expect(repo.getAllReminders(), isNot(contains(reminder)));
    });
  });
}