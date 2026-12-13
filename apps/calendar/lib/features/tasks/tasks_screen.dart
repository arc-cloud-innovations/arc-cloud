import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'task_model.dart';

class TasksScreen extends ConsumerWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(taskProvider);
    if (tasks.isEmpty) {
      return const Center(child: Text('No tasks yet'));
    }
    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return CheckboxListTile(
          value: task.isCompleted,
          title: Text(task.title),
          onChanged: (_) => ref.read(taskProvider.notifier).toggleTask(task.id),
        );
      },
    );
  }
}
