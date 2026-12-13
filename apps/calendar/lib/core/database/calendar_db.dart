import 'dart:convert';

import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

class CalendarDatabase {
  Database? _db;

  Future<Database> open() async {
    if (_db != null) return _db!;
    final dbPath = p.join(await getDatabasesPath(), 'arc_cloud_calendar.db');
    _db = await openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE events (
            id TEXT PRIMARY KEY,
            title TEXT NOT NULL,
            start_iso TEXT NOT NULL,
            end_iso TEXT NOT NULL,
            description TEXT,
            location TEXT,
            is_all_day INTEGER NOT NULL DEFAULT 0,
            category_id TEXT NOT NULL DEFAULT 'default',
            color_value INTEGER NOT NULL,
            priority INTEGER NOT NULL DEFAULT 1,
            notes TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE tasks (
            id TEXT PRIMARY KEY,
            title TEXT NOT NULL,
            due_iso TEXT,
            is_completed INTEGER NOT NULL DEFAULT 0,
            priority INTEGER NOT NULL DEFAULT 1,
            category_id TEXT NOT NULL DEFAULT 'default'
          )
        ''');
      },
    );
    return _db!;
  }

  Future<String> exportJson() async {
    final db = await open();
    final events = await db.query('events');
    final tasks = await db.query('tasks');
    return jsonEncode({'version': 1, 'events': events, 'tasks': tasks});
  }

  Future<void> importJson(String rawJson) async {
    final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
    final db = await open();
    final batch = db.batch();
    for (final e in (decoded['events'] as List<dynamic>? ?? const [])) {
      batch.insert('events', Map<String, dynamic>.from(e as Map), conflictAlgorithm: ConflictAlgorithm.replace);
    }
    for (final t in (decoded['tasks'] as List<dynamic>? ?? const [])) {
      batch.insert('tasks', Map<String, dynamic>.from(t as Map), conflictAlgorithm: ConflictAlgorithm.replace);
    }
    await batch.commit(noResult: true);
  }
}
