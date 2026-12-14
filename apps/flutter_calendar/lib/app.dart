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
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const CalendarPage(),
        '/events': (context) => const EventsPage(),
        '/reminders': (context) => const RemindersPage(),
        '/settings': (context) => const SettingsPage(),
      },
    );
  }
}