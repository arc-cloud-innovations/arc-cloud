import 'package:flutter/material.dart';
import '../../data/models/event.dart';
import '../../data/repositories/calendar_repository.dart';
import '../events/events_page.dart';
import '../reminders/reminders_page.dart';
import '../settings/settings_page.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final CalendarRepository repo = CalendarRepository();

    return Scaffold(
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
      body: ListView.builder(
        itemCount: repo.getAllEvents().length,
        itemBuilder: (context, index) {
          final Event event = repo.getAllEvents()[index];
          return ListTile(
            leading: const Icon(Icons.event_note),
            title: Text(event.title),
            subtitle: Text(event.dateTime.toLocal().toString()),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newEvent = Event(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            title: 'New Event ${DateTime.now().hour}:${DateTime.now().minute}',
            dateTime: DateTime.now(),
          );
          repo.addEvent(newEvent);
          // Force rebuild
          (context as Element).markNeedsBuild();
        },
        child: const Icon(Icons.add),
        tooltip: 'Add Event',
      ),
    );
  }
}