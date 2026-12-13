import 'package:flutter/material.dart';

import '../features/calendar/calendar_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/tasks/tasks_screen.dart';

class ArcCloudCalendarApp extends StatelessWidget {
  const ArcCloudCalendarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ARC CLOUD Calendar',
      themeMode: ThemeMode.system,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const _CalendarShell(),
    );
  }
}

class _CalendarShell extends StatefulWidget {
  const _CalendarShell();

  @override
  State<_CalendarShell> createState() => _CalendarShellState();
}

class _CalendarShellState extends State<_CalendarShell> {
  int _index = 0;

  static const _titles = ['Calendar', 'Agenda', 'Tasks', 'Settings'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_index])),
      body: switch (_index) {
        0 => const CalendarScreen(initialMode: CalendarViewMode.month),
        1 => const CalendarScreen(initialMode: CalendarViewMode.agenda),
        2 => const TasksScreen(),
        _ => const SettingsScreen(),
      },
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        tooltip: 'Create Event',
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.calendar_month), label: 'Calendar'),
          NavigationDestination(icon: Icon(Icons.view_agenda), label: 'Agenda'),
          NavigationDestination(icon: Icon(Icons.check_circle_outline), label: 'Tasks'),
          NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}
