import 'package:flutter/material.dart';
import 'package:notes/core/database/notes_db.dart';
import 'package:notes/features/notes/note_model.dart';
import 'package:provider/provider.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  List<Note> _notes = [];
  List<Note> _filteredNotes = [];
  final TextEditingController _searchController = TextEditingController();

  Future<void> _loadNotes() async {
    final db = Provider.of<NotesDatabase?>(context, listen: false);
    if (db == null) return;
    final notes = await db.getAllNotes();
    setState(() {
      _notes = notes;
      _applySearch(_searchController.text);
    });
  }

  void _applySearch(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredNotes = List.from(_notes);
      } else {
        _filteredNotes = _notes
            .where((note) =>
                note.title.toLowerCase().contains(query.toLowerCase()) ||
                note.content.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  Future<void> _showNoteDialog({Note? note}) async {
    final isNew = note == null;
    final titleController = TextEditingController(text: note?.title ?? '');
    final contentController = TextEditingController(text: note?.content ?? '');

    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(isNew ? 'New Note' : 'Edit Note'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: contentController,
              decoration: const InputDecoration(labelText: 'Content'),
              maxLines: 5,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              final db = Provider.of<NotesDatabase?>(context, listen: false);
              if (db == null) return;
              final now = DateTime.now();
              final newNote = Note(
                id: note?.id,
                title: titleController.text,
                content: contentController.text,
                createdAt: note?.createdAt ?? now,
                updatedAt: now,
              );
              if (isNew) {
                await db.insertNote(newNote);
              } else {
                await db.updateNote(newNote);
              }
              await _loadNotes();
              if (mounted) Navigator.of(context).pop();
            },
            child: Text(isNew ? 'Create' : 'Save'),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteNote(Note note) async {
    final db = Provider.of<NotesDatabase?>(context, listen: false);
    if (db == null) return;
    await db.deleteNote(note.id!);
    await _loadNotes();
  }

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      _applySearch(_searchController.text);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadNotes());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Widget _buildNoteTile(Note note) {
    return ListTile(
      title: Text(note.title),
      subtitle: Text(
        note.content,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: IconButton(
        icon: const Icon(Icons.delete, color: Colors.red),
        onPressed: () => _deleteNote(note),
      ),
      onTap: () => _showNoteDialog(note: note),
    );
  }

  @override
  Widget build(BuildContext context) {
    final db = Provider.of<NotesDatabase?>(context);
    if (db == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('ARC CLOUD Notes'),
        actions: [
          IconButton(
            icon: const Icon(Icons.upload_file),
            tooltip: 'Export to JSON',
            onPressed: () async {
              final json = await db.exportToJson();
              // For simplicity, just show a dialog with JSON length.
              await showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Exported JSON'),
                  content: Text('Exported ${json.length} characters.'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('OK'),
                    ),
                  ],
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.download),
            tooltip: 'Import from JSON',
            onPressed: () async {
              // In a real app you would pick a file. Here we just import empty list.
              await db.importFromJson('[]');
              await _loadNotes();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
            child: TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Search notes...',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: _filteredNotes.isEmpty
                ? const Center(child: Text('No notes found.'))
                : ListView.builder(
                    itemCount: _filteredNotes.length,
                    itemBuilder: (_, index) =>
                        _buildNoteTile(_filteredNotes[index]),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showNoteDialog(),
        child: const Icon(Icons.add),
      ),
    );
  }
}