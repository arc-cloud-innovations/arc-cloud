import 'package:flutter/foundation.dart';
import '../models/event.dart';
import '../models/reminder.dart';

class InMemoryRepository extends ChangeNotifier {
  final List<Event> _events = [];
  final List<Reminder> _reminders = [];

  // Event operations
  List<Event> get events => List.unmodifiable(_events);

  void addEvent(Event event) {
    _events.add(event);
    notifyListeners();
  }

  void removeEvent(String id) {
    _events.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  // Reminder operations
  List<Reminder> get reminders => List.unmodifiable(_reminders);

  void addReminder(Reminder reminder) {
    _reminders.add(reminder);
    notifyListeners();
  }

  void removeReminder(String id) {
    _reminders.removeWhere((r) => r.id == id);
    notifyListeners();
  }
}