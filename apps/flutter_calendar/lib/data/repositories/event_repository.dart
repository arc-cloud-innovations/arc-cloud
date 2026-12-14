import 'package:flutter/foundation.dart';
import '../models/event.dart';
import 'dart:collection';
import 'package:uuid/uuid.dart';

class EventRepository extends ChangeNotifier {
  final List<Event> _events = [];
  final Uuid _uuid = const Uuid();

  UnmodifiableListView<Event> get events => UnmodifiableListView(_events);

  void addEvent(String title, DateTime dateTime) {
    final event = Event(
      id: _uuid.v4(),
      title: title,
      dateTime: dateTime,
    );
    _events.add(event);
    notifyListeners();
  }

  void removeEvent(String id) {
    _events.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  List<Event> eventsForDay(DateTime day) {
    return _events.where((e) =>
        e.dateTime.year == day.year &&
        e.dateTime.month == day.month &&
        e.dateTime.day == day.day).toList();
  }
}