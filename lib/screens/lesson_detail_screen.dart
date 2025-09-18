import 'package:flutter/material.dart';
import 'package:learn_mate/models/lesson.dart';
import 'package:learn_mate/services/bookmark_service.dart';
import 'package:learn_mate/services/notes_service.dart';

class LessonDetailScreen extends StatefulWidget {
  final Lesson lesson;

  const LessonDetailScreen({super.key, required this.lesson});

  @override
  State<LessonDetailScreen> createState() => _LessonDetailScreenState();
}

class _LessonDetailScreenState extends State<LessonDetailScreen> {
  bool _isBookmarked = false;
  final TextEditingController _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadBookmark();
    _loadNote();
  }

  Future<void> _loadBookmark() async {
    final isBookmarked = await BookmarkService.isBookmarked(widget.lesson.id);
    setState(() => _isBookmarked = isBookmarked);
  }

  Future<void> _toggleBookmark() async {
    await BookmarkService.toggleBookmark(widget.lesson.id);
    _loadBookmark();
  }

  Future<void> _loadNote() async {
    final note = await NotesService.getNote(widget.lesson.id);
    if (note != null) {
      _notesController.text = note;
    }
  }

  Future<void> _saveNote() async {
    await NotesService.saveNote(widget.lesson.id, _notesController.text);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Note saved")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lesson.title),
        actions: [
          IconButton(
            icon: Icon(_isBookmarked ? Icons.star : Icons.star_border),
            tooltip: "Bookmark",
            onPressed: _toggleBookmark,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text(
              widget.lesson.description ?? "No description available",
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 20),
            Text(
              "Your Notes",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _notesController,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: "Write your notes here...",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: _saveNote,
              icon: const Icon(Icons.save),
              label: const Text("Save Note"),
            ),
          ],
        ),
      ),
    );
  }
}
