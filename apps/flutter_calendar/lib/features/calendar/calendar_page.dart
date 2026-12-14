import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/repository/calendar_repository.dart';
import '../../data/models/event.dart';
import '../../utils/uuid.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => _CalendarNotifier(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Calendar'),
          actions: [
            IconButton(
              icon: const Icon(Icons.event),
              tooltip: 'Events',
              onPressed: () => Navigator.pushNamed(context, '/events'),
            ),
            IconButton(
              icon: const Icon(Icons.alarm),
              tooltip: 'Reminders',
              onPressed: () => Navigator.pushNamed(context, '/reminders'),
            ),
            IconButton(
              icon: const Icon(Icons.settings),
              tooltip: 'Settings',
              onPressed: () => Navigator.pushNamed(context, '/settings'),
            ),
          ],
        ),
        body: const _EventList(),
        floatingActionButton: FloatingActionButton(
          onPressed: () => _showAddEventDialog(context),
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  void _showAddEventDialog(BuildContext context) {
    final titleController = TextEditingController();
    final dateController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Event'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            TextField(
              controller: dateController,
              decoration: const InputDecoration(
                labelText: 'Date (YYYY-MM-DD)',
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
              final title = titleController.text.trim();
              final dateStr = dateController.text.trim();
              if (title.isNotEmpty && dateStr.isNotEmpty) {
                final date = DateTime.tryParse(dateStr);
                if (date != null) {
                  Provider.of<_CalendarNotifier>(context, listen: false)
                      .addEvent(title, date);
                  Navigator.pop(ctx);
                }
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}

class _EventList extends StatelessWidget {
  const _EventList();

  @override
  Widget build(BuildContext context) {
    final events = context.watch<_CalendarNotifier>().events;
    if (events.isEmpty) {
      return const Center(child: Text('No events yet.'));
    }
    return ListView.builder(
      itemCount: events.length,
      itemBuilder: (ctx, idx) {
        final event = events[idx];
        return ListTile(
          title: Text(event.title),
          subtitle: Text(event.dateTime.toLocal().toString()),
          trailing: IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () =>
                context.read<_CalendarNotifier>().removeEvent(event.id),
          ),
        );
      },
    );
  }
}

class _CalendarNotifier extends ChangeNotifier {
  final CalendarRepository _repo = CalendarRepository();

  List<Event> get events => _repo.getAllEvents();

  void addEvent(String title, DateTime dateTime) {
    final event = Event(
      id: generateUuid(),
      title: title,
      dateTime: dateTime,
    );
    _repo.addEvent(event);
    notifyListeners();
  }

  void removeEvent(String id) {
    _repo.removeEvent(id);
    notifyListeners();
  }
}