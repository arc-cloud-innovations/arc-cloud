import '../models/event.dart';
import '../models/reminder.dart';

/// A very simple in‑memory repository. In a real app this would be backed by
/// a database or remote API.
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
    // Also clean up related reminders
    _reminders.removeWhere((r) => r.eventId == id);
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