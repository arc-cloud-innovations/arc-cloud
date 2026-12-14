import '../models/event.dart';
import '../models/reminder.dart';

class CalendarRepository {
  final List<Event> _events = [];
  final List<Reminder> _reminders = [];

  // Event operations
  List<Event> getAllEvents() => List.unmodifiable(_events);

  void addEvent(Event event) {
    _events.add(event);
  }

  void removeEvent(String id) {
    _events.removeWhere((e) => e.id == id);
  }

  // Reminder operations
  List<Reminder> getAllReminders() => List.unmodifiable(_reminders);

  void addReminder(Reminder reminder) {
    _reminders.add(reminder);
  }

  void removeReminder(String id) {
    _reminders.removeWhere((r) => r.id == id);
  }
}