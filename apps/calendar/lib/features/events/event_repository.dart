import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'event_model.dart';

class EventNotifier extends Notifier<List<CalendarEvent>> {
  @override
  List<CalendarEvent> build() => const [];

  void addEvent(CalendarEvent event) {
    state = [...state, event];
  }

  void updateEvent(CalendarEvent updated) {
    state = [
      for (final e in state)
        if (e.id == updated.id) updated else e,
    ];
  }

  void deleteEvent(String id) {
    state = state.where((e) => e.id != id).toList();
  }

  CalendarEvent? duplicateEvent(String id, String newId) {
    final idx = state.indexWhere((e) => e.id == id);
    if (idx < 0) return null;
    final copy = state[idx].copyWith(id: newId, title: '${state[idx].title} (Copy)');
    addEvent(copy);
    return copy;
  }
}

final eventProvider = NotifierProvider<EventNotifier, List<CalendarEvent>>(EventNotifier.new);
