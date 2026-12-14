import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/repository.dart';
import '../../data/models/reminder.dart';
import 'package:uuid/uuid.dart';

class RemindersPage extends StatelessWidget {
  const RemindersPage({super.key});

  void _showAddReminderDialog(BuildContext context) {
    final _msgController = TextEditingController();
    final _dateController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Reminder'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _msgController,
              decoration: const InputDecoration(labelText: 'Message'),
            ),
            TextField(
              controller: _dateController,
              decoration: const InputDecoration(
                labelText: 'Date & Time (yyyy-MM-dd HH:mm)',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final msg = _msgController.text.trim();
              final dateStr = _dateController.text.trim();
              if (msg.isEmpty || dateStr.isEmpty) return;

              final parsed = DateTime.tryParse(dateStr);
              if (parsed == null) return;

              final newReminder = Reminder(
                id: const Uuid().v4(),
                message: msg,
                dateTime: parsed,
              );

              Provider.of<InMemoryRepository>(context, listen: false)
                  .addReminder(newReminder);
              Navigator.of(ctx).pop();
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final reminders = context.watch<InMemoryRepository>().reminders;

    return Scaffold(
      body: reminders.isEmpty
          ? const Center(child: Text('No reminders added yet.'))
          : ListView.builder(
              itemCount: reminders.length,
              itemBuilder: (ctx, idx) {
                final reminder = reminders[idx];
                return ListTile(
                  title: Text(reminder.message),
                  subtitle: Text(reminder.dateTime.toString()),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      Provider.of<InMemoryRepository>(context, listen: false)
                          .removeReminder(reminder.id);
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddReminderDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}