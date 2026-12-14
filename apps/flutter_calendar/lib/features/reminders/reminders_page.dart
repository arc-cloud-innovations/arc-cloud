import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/repository/calendar_repository.dart';
import '../../data/models/reminder.dart';
import '../../utils/uuid.dart';

class RemindersPage extends StatelessWidget {
  const RemindersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => _RemindersNotifier(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Reminders'),
        ),
        body: const _RemindersList(),
        floatingActionButton: FloatingActionButton(
          onPressed: () => _showAddReminderDialog(context),
          child: const Icon(Icons.add_alarm),
        ),
      ),
    );
  }

  void _showAddReminderDialog(BuildContext context) {
    final eventIdController = TextEditingController();
    final remindAtController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Reminder'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: eventIdController,
              decoration: const InputDecoration(labelText: 'Event ID'),
            ),
            TextField(
              controller: remindAtController,
              decoration: const InputDecoration(
                labelText: 'Remind At (YYYY-MM-DD HH:MM)',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final eventId = eventIdController.text.trim();
              final remindStr = remindAtController.text.trim();
              final remindAt = DateTime.tryParse(remindStr);
              if (eventId.isNotEmpty && remindAt != null) {
                Provider.of<_RemindersNotifier>(context, listen: false)
                    .addReminder(eventId, remindAt);
                Navigator.pop(ctx);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}

class _RemindersList extends StatelessWidget {
  const _RemindersList();

  @override
  Widget build(BuildContext context) {
    final reminders = context.watch<_RemindersNotifier>().reminders;
    if (reminders.isEmpty) {
      return const Center(child: Text('No reminders yet.'));
    }
    return ListView.builder(
      itemCount: reminders.length,
      itemBuilder: (ctx, idx) {
        final r = reminders[idx];
        return ListTile(
          title: Text('Event ID: ${r.eventId}'),
          subtitle: Text('At: ${r.remindAt.toLocal()}'),
          trailing: IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () =>
                context.read<_RemindersNotifier>().removeReminder(r.id),
          ),
        );
      },
    );
  }
}

class _RemindersNotifier extends ChangeNotifier {
  final CalendarRepository _repo = CalendarRepository();

  List<Reminder> get reminders => _repo.getAllReminders();

  void addReminder(String eventId, DateTime remindAt) {
    final reminder = Reminder(
      id: generateUuid(),
      eventId: eventId,
      remindAt: remindAt,
    );
    _repo.addReminder(reminder);
    notifyListeners();
  }

  void removeReminder(String id) {
    _repo.removeReminder(id);
    notifyListeners();
  }
}