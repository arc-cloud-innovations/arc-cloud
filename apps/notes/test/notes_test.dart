import 'package:flutter_test/flutter_test.dart';
import 'package:notes/features/notes/note_model.dart';
import 'package:notes/core/database/notes_db.dart';
import 'dart:io';
import 'package:path/path.dart' as p;

void main() {
  group('Note Model', () {
    test('toMap/fromMap roundtrip', () {
      final note = Note(
        id: 1,
        title: 'Test',
        content: 'Content',
        createdAt: DateTime.parse('2023-01-01T12:00:00Z'),
        updatedAt: DateTime.parse('2023-01-02T12:00:00Z'),
      );
      final map = note.toMap();
      final fromMap = Note.fromMap(map);
      expect(fromMap.id, note.id);
      expect(fromMap.title, note.title);
      expect(fromMap.content, note.content);
      expect(fromMap.createdAt, note.createdAt);
      expect(fromMap.updatedAt, note.updatedAt);
    });

    test('JSON serialization', () {
      final note = Note(
        id: 2,
        title: 'JSON',
        content: 'Serialize',
      );
      final json = note.toJson();
      final fromJson = Note.fromJson(json);
      expect(fromJson.title, note.title);
      expect(fromJson.content, note.content);
    });
  });

  group('NotesDatabase', () {
    late NotesDatabase db;

    setUpAll(() async {
      // Use a temporary directory for the test DB.
      final tempDir = await Directory.systemTemp.createTemp();
      final path = p.join(tempDir.path, 'test_notes.db');
      // Override the getApplicationDocumentsDirectory to point to temp.
      // This is a simple hack for the test environment.
      // In real tests you might use a mock or dependency injection.
      // For brevity we directly set the private field.
      NotesDatabase._instance._database = await openDatabase(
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
      db = NotesDatabase._instance;
    });

    tearDownAll(() async {
      await NotesDatabase._instance._database?.close();
    });

    test('CRUD operations', () async {
      final note = Note(title: 'CRUD', content: 'Testing');
      final id = await db.insertNote(note);
      expect(id, isNonZero);

      var notes = await db.getAllNotes();
      expect(notes.length, 1);
      expect(notes.first.title, 'CRUD');

      final updated = notes.first.copyWith(title: 'Updated');
      await db.updateNote(updated);
      notes = await db.getAllNotes();
      expect(notes.first.title, 'Updated');

      await db.deleteNote(notes.first.id!);
      notes = await db.getAllNotes();
      expect(notes, isEmpty);
    });

    test('Export/Import JSON', () async {
      final note1 = Note(title: 'Export1', content: 'One');
      final note2 = Note(title: 'Export2', content: 'Two');
      await db.insertNote(note1);
      await db.insertNote(note2);

      final json = await db.exportToJson();
      expect(json, contains('Export1'));
      expect(json, contains('Export2'));

      // Clear and import
      await db.importFromJson('[]');
      var notes = await db.getAllNotes();
      expect(notes, isEmpty);

      await db.importFromJson(json);
      notes = await db.getAllNotes();
      expect(notes.length, 2);
    });
  });
}