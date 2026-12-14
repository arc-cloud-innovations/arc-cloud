import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/repository.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Placeholder for settings; currently only shows repository size.
    final repo = Provider.of<InMemoryRepository>(context);
    final eventCount = repo.events.length;
    final reminderCount = repo.reminders.length;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Settings',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          Text('Total events stored: $eventCount'),
          Text('Total reminders stored: $reminderCount'),
          const SizedBox(height: 24),
          const Text(
            'Future enhancements: theme selection, notification toggles, etc.',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}