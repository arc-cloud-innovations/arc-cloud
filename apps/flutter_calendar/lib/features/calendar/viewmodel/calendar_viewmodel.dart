import 'package:flutter/foundation.dart';
import '../../../../../data/repositories/event_repository.dart';
import '../../../../../data/models/event.dart';

class CalendarViewModel extends ChangeNotifier {
  EventRepository? _eventRepository;
  set eventRepository(EventRepository repo) {
    _eventRepository = repo;
    notifyListeners();
  }

  DateTime _focusedDay = DateTime.now();
  DateTime get focusedDay => _focusedDay;

  DateTime _selectedDay = DateTime.now();
  DateTime get selectedDay => _selectedDay;

  List<Event> get eventsForSelectedDay {
    if (_eventRepository == null) return [];
    return _eventRepository!.eventsForDay(_selectedDay);
  }

  void selectDay(DateTime day) {
    _selectedDay = day;
    notifyListeners();
  }

  void addEvent(String title) {
    _eventRepository?.addEvent(title, _selectedDay);
  }
}