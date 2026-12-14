import 'package:flutter/material.dart';
import '../../data/models/event.dart';
import '../../data/repositories/calendar_repository.dart';

class EventsPage extends StatelessWidget {
  const EventsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final CalendarRepository repo = CalendarRepository();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Events'),
      ),
      body: ListView.builder(
        itemCount: repo.getAllEvents().length,
        itemBuilder: (context, index) {
          final Event event = repo.getAllEvents()[index];
          return ListTile(
            leading: const Icon(Icons.event),
            title: Text(event.title),
            subtitle: Text(event.dateTime.toLocal().toString()),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                repo.removeEvent(event.id);
                (context as Element).markNeedsBuild();
              },
            ),
          );
        },
      ),
    );
  }
}