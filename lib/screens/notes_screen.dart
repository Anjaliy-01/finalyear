import 'package:flutter/material.dart';
import 'package:learn_mate/services/notes_service.dart';
import 'package:learn_mate/models/lesson.dart';
import 'package:learn_mate/services/lesson_service.dart';
import 'package:learn_mate/screens/lesson_detail_screen.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  Map<String, String> _notes = {};
  Map<String, Lesson> _lessonsById = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  Future<void> _loadNotes() async {
    final notes = await NotesService.getAllNotes();
    final lessons = await LessonService.getLessons();

    setState(() {
      _notes = notes;
      _lessonsById = {for (var l in lessons) l.id: l};
      _loading = false;
    });
  }

  Future<void> _deleteNote(String lessonId) async {
    await NotesService.deleteNote(lessonId);
    _loadNotes();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Note deleted")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Notes")),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _notes.isEmpty
          ? const Center(child: Text("No notes added yet"))
          : ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _notes.length,
        itemBuilder: (context, index) {
          final lessonId = _notes.keys.elementAt(index);
          final noteText = _notes[lessonId]!;
          final lessonTitle =
              _lessonsById[lessonId]?.title ?? "Lesson $lessonId";

          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 3,
            child: ListTile(
              title: Text(
                lessonTitle,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Text(
                noteText,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => _deleteNote(lessonId),
              ),
              onTap: () {
                final lesson = _lessonsById[lessonId];
                if (lesson != null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          LessonDetailScreen(lesson: lesson),
                    ),
                  );
                }
              },
            ),
          );
        },
      ),
    );
  }
}
