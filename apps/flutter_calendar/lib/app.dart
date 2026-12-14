import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/constants.dart';
import 'core/theme.dart';
import 'data/repositories/event_repository.dart';
import 'data/repositories/reminder_repository.dart';
import 'data/repositories/settings_repository.dart';
import 'features/calendar/view/calendar_page.dart';
import 'features/events/view/events_page.dart';
import 'features/reminders/view/reminders_page.dart';
import 'features/settings/view/settings_page.dart';
import 'features/calendar/viewmodel/calendar_viewmodel.dart';
import 'features/events/viewmodel/events_viewmodel.dart';
import 'features/reminders/viewmodel/reminders_viewmodel.dart';
import 'features/settings/viewmodel/settings_viewmodel.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => EventRepository()),
        ChangeNotifierProvider(create: (_) => ReminderRepository()),
        ChangeNotifierProvider(create: (_) => SettingsRepository()),
        ChangeNotifierProxyProvider<EventRepository, CalendarViewModel>(
          create: (_) => CalendarViewModel(),
          update: (_, repo, viewModel) => viewModel!..eventRepository = repo,
        ),
        ChangeNotifierProxyProvider<EventRepository, EventsViewModel>(
          create: (_) => EventsViewModel(),
          update: (_, repo, viewModel) => viewModel!..eventRepository = repo,
        ),
        ChangeNotifierProxyProvider<ReminderRepository, RemindersViewModel>(
          create: (_) => RemindersViewModel(),
          update: (_, repo, viewModel) => viewModel!..reminderRepository = repo,
        ),
        ChangeNotifierProxyProvider<SettingsRepository, SettingsViewModel>(
          create: (_) => SettingsViewModel(),
          update: (_, repo, viewModel) => viewModel!..settingsRepository = repo,
        ),
      ],
      child: MaterialApp(
        title: 'Flutter Calendar',
        theme: AppTheme.lightTheme,
        initialRoute: Routes.calendar,
        routes: {
          Routes.calendar: (_) => const CalendarPage(),
          Routes.events: (_) => const EventsPage(),
          Routes.reminders: (_) => const RemindersPage(),
          Routes.settings: (_) => const SettingsPage(),
        },
      ),
    );
  }
}