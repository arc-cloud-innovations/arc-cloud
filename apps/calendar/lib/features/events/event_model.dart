enum RecurrenceFrequency { none, daily, weekly, monthly, yearly }

enum EventPriority { low, medium, high }

class RecurrenceRule {
  const RecurrenceRule({
    this.frequency = RecurrenceFrequency.none,
    this.interval = 1,
    this.endDate,
  });

  final RecurrenceFrequency frequency;
  final int interval;
  final DateTime? endDate;
}

class CalendarEvent {
  const CalendarEvent({
    required this.id,
    required this.title,
    required this.start,
    required this.end,
    this.description = '',
    this.location = '',
    this.isAllDay = false,
    this.categoryId = 'default',
    this.colorValue = 0xFF3F51B5,
    this.priority = EventPriority.medium,
    this.notes = '',
    this.recurrence = const RecurrenceRule(),
  });

  final String id;
  final String title;
  final DateTime start;
  final DateTime end;
  final String description;
  final String location;
  final bool isAllDay;
  final String categoryId;
  final int colorValue;
  final EventPriority priority;
  final String notes;
  final RecurrenceRule recurrence;

  CalendarEvent copyWith({
    String? id,
    String? title,
    DateTime? start,
    DateTime? end,
    String? description,
    String? location,
    bool? isAllDay,
    String? categoryId,
    int? colorValue,
    EventPriority? priority,
    String? notes,
    RecurrenceRule? recurrence,
  }) {
    return CalendarEvent(
      id: id ?? this.id,
      title: title ?? this.title,
      start: start ?? this.start,
      end: end ?? this.end,
      description: description ?? this.description,
      location: location ?? this.location,
      isAllDay: isAllDay ?? this.isAllDay,
      categoryId: categoryId ?? this.categoryId,
      colorValue: colorValue ?? this.colorValue,
      priority: priority ?? this.priority,
      notes: notes ?? this.notes,
      recurrence: recurrence ?? this.recurrence,
    );
  }
}
