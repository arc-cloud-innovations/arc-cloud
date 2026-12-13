import 'package:flutter/material.dart';
import 'package:notes/features/notes/notes_screen.dart';
import 'package:provider/provider.dart';
import 'package:notes/core/database/notes_db.dart';

class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureProvider<NotesDatabase>(
      create: (_) async => await NotesDatabase.instance,
      initialData: null,
      child: MaterialApp(
        title: 'ARC CLOUD Notes',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
          brightness: Brightness.light,
        ),
        darkTheme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.indigo,
            brightness: Brightness.dark,
          ),
          brightness: Brightness.dark,
        ),
        themeMode: ThemeMode.system,
        home: const NotesScreen(),
      ),
    );
  }
}