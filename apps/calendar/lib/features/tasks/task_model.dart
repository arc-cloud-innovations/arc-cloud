import 'package:flutter_riverpod/flutter_riverpod.dart';

class CalendarTask {
  const CalendarTask({
    required this.id,
    required this.title,
    this.dueDate,
    this.isCompleted = false,
    this.priority = 1,
    this.categoryId = 'default',
  });

  final String id;
  final String title;
  final DateTime? dueDate;
  final bool isCompleted;
  final int priority;
  final String categoryId;

  CalendarTask copyWith({bool? isCompleted, String? title}) {
    return CalendarTask(
      id: id,
      title: title ?? this.title,
      dueDate: dueDate,
      isCompleted: isCompleted ?? this.isCompleted,
      priority: priority,
      categoryId: categoryId,
    );
  }
}

class TaskNotifier extends Notifier<List<CalendarTask>> {
  @override
  List<CalendarTask> build() => const [];

  void addTask(CalendarTask task) => state = [...state, task];

  void toggleTask(String id) {
    state = [
      for (final t in state)
        if (t.id == id) t.copyWith(isCompleted: !t.isCompleted) else t,
    ];
  }

  void deleteTask(String id) => state = state.where((t) => t.id != id).toList();
}

final taskProvider = NotifierProvider<TaskNotifier, List<CalendarTask>>(TaskNotifier.new);
