import 'package:flutter/foundation.dart';
import '../models/reminder.dart';
import 'dart:collection';
import 'package:uuid/uuid.dart';

class ReminderRepository extends ChangeNotifier {
  final List<Reminder> _reminders = [];
  final Uuid _uuid = const Uuid();

  UnmodifiableListView<Reminder> get reminders => UnmodifiableListView(_reminders);

  void addReminder(String message, DateTime dateTime) {
    final reminder = Reminder(
      id: _uuid.v4(),
      message: message,
      dateTime: dateTime,
    );
    _reminders.add(reminder);
    notifyListeners();
  }

  void removeReminder(String id) {
    _reminders.removeWhere((r) => r.id == id);
    notifyListeners();
  }
}