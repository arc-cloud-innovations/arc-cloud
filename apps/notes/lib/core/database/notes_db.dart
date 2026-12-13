import 'dart:convert';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:notes/features/notes/note_model.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class NotesDatabase {
  static final NotesDatabase _instance = NotesDatabase._internal();
  static Database? _database;

  NotesDatabase._internal();

  static Future<NotesDatabase> get instance async {
    await _instance._init();
    return _instance;
  }

  Future<void> _init() async {
    if (_database != null) return;
    final documentsDirectory = await getApplicationDocumentsDirectory();
    final path = join(documentsDirectory.path, 'notes.db');
    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE notes (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            content TEXT NOT NULL,
            createdAt TEXT NOT NULL,
            updatedAt TEXT NOT NULL
          )
        ''');
      },
    );
  }

  Future<int> insertNote(Note note) async {
    final db = _database!;
    return await db.insert('notes', note.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<int> updateNote(Note note) async {
    final db = _database!;
    return await db.update('notes', note.toMap(),
        where: 'id = ?', whereArgs: [note.id]);
  }

  Future<int> deleteNote(int id) async {
    final db = _database!;
    return await db.delete('notes', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Note>> getAllNotes() async {
    final db = _database!;
    final maps = await db.query('notes', orderBy: 'updatedAt DESC');
    return List.generate(maps.length, (i) => Note.fromMap(maps[i]));
  }

  Future<String> exportToJson() async {
    final notes = await getAllNotes();
    final list = notes.map((n) => n.toMap()).toList();
    return json.encode(list);
  }

  Future<void> importFromJson(String jsonString) async {
    final List<dynamic> decoded = json.decode(jsonString);
    final db = _database!;
    await db.transaction((txn) async {
      await txn.delete('notes');
      for (var item in decoded) {
        final note = Note.fromMap(item as Map<String, dynamic>);
        await txn.insert('notes', note.toMap());
      }
    });
  }
}