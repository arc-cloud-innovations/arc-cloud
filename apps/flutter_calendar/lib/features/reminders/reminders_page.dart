import 'package:flutter/material.dart';
import '../../data/models/reminder.dart';
import '../../data/repositories/calendar_repository.dart';

class RemindersPage extends StatelessWidget {
  const RemindersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final CalendarRepository repo = CalendarRepository();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reminders'),
      ),
      body: ListView.builder(
        itemCount: repo.getAllReminders().length,
        itemBuilder: (context, index) {
          final Reminder reminder = repo.getAllReminders()[index];
          return ListTile(
            leading: const Icon(Icons.alarm),
            title: Text(reminder.message),
            subtitle: Text(reminder.dateTime.toLocal().toString()),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                repo.removeReminder(reminder.id);
                (context as Element).markNeedsBuild();
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final newReminder = Reminder(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            message: 'Reminder at ${DateTime.now().hour}:${DateTime.now().minute}',
            dateTime: DateTime.now(),
          );
          repo.addReminder(newReminder);
          (context as Element).markNeedsBuild();
        },
        child: const Icon(Icons.add),
        tooltip: 'Add Reminder',
      ),
    );
  }
}