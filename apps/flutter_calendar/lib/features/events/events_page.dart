import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/repository.dart';
import '../../data/models/event.dart';
import 'package:uuid/uuid.dart';

class EventsPage extends StatelessWidget {
  const EventsPage({super.key});

  void _showAddEventDialog(BuildContext context) {
    final _titleController = TextEditingController();
    final _dateController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Event'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'Title'),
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
              final title = _titleController.text.trim();
              final dateStr = _dateController.text.trim();
              if (title.isEmpty || dateStr.isEmpty) return;

              final parsed = DateTime.tryParse(dateStr);
              if (parsed == null) return;

              final newEvent = Event(
                id: const Uuid().v4(),
                title: title,
                dateTime: parsed,
              );

              Provider.of<InMemoryRepository>(context, listen: false)
                  .addEvent(newEvent);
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
    final events = context.watch<InMemoryRepository>().events;

    return Scaffold(
      body: events.isEmpty
          ? const Center(child: Text('No events added yet.'))
          : ListView.builder(
              itemCount: events.length,
              itemBuilder: (ctx, idx) {
                final event = events[idx];
                return ListTile(
                  title: Text(event.title),
                  subtitle: Text(event.dateTime.toString()),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      Provider.of<InMemoryRepository>(context, listen: false)
                          .removeEvent(event.id);
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddEventDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}