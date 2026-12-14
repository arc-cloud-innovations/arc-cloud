import 'package:flutter/material.dart';
import 'features/calendar/calendar_page.dart';
import 'features/events/events_page.dart';
import 'features/reminders/reminders_page.dart';
import 'features/settings/settings_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Calendar',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      home: const CalendarPage(),
      routes: {
        '/calendar': (_) => const CalendarPage(),
        '/events': (_) => const EventsPage(),
        '/reminders': (_) => const RemindersPage(),
        '/settings': (_) => const SettingsPage(),
      },
    );
  }
}