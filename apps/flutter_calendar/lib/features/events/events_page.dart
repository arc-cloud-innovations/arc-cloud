import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/repository/calendar_repository.dart';
import '../../data/models/event.dart';
import '../../utils/uuid.dart';

class EventsPage extends StatelessWidget {
  const EventsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => _EventsNotifier(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Events'),
        ),
        body: const _EventsList(),
      ),
    );
  }
}

class _EventsList extends StatelessWidget {
  const _EventsList();

  @override
  Widget build(BuildContext context) {
    final events = context.watch<_EventsNotifier>().events;
    if (events.isEmpty) {
      return const Center(child: Text('No events found.'));
    }
    return ListView.builder(
      itemCount: events.length,
      itemBuilder: (ctx, idx) {
        final e = events[idx];
        return ListTile(
          title: Text(e.title),
          subtitle: Text(e.dateTime.toLocal().toString()),
        );
      },
    );
  }
}

class _EventsNotifier extends ChangeNotifier {
  final CalendarRepository _repo = CalendarRepository();

  List<Event> get events => _repo.getAllEvents();

  // In a real app you could add more CRUD operations here.
}