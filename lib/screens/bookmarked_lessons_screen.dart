import 'package:flutter/material.dart';
import 'package:learn_mate/models/lesson.dart';
import 'package:learn_mate/services/bookmark_service.dart';
import 'package:learn_mate/services/lesson_service.dart';
import 'package:learn_mate/screens/lesson_detail_screen.dart';

class BookmarkedLessonsScreen extends StatefulWidget {
  const BookmarkedLessonsScreen({super.key});

  @override
  State<BookmarkedLessonsScreen> createState() => _BookmarkedLessonsScreenState();
}

class _BookmarkedLessonsScreenState extends State<BookmarkedLessonsScreen> {
  List<Lesson> _bookmarkedLessons = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadBookmarks();
  }

  Future<void> _loadBookmarks() async {
    final ids = await BookmarkService.getBookmarks();
    final allLessons = await LessonService.getLessons();
    setState(() {
      _bookmarkedLessons = allLessons.where((l) => ids.contains(l.id)).toList();
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Bookmarked Lessons")),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _bookmarkedLessons.isEmpty
          ? const Center(child: Text("No bookmarks yet."))
          : ListView.builder(
        itemCount: _bookmarkedLessons.length,
        itemBuilder: (context, index) {
          final lesson = _bookmarkedLessons[index];
          return ListTile(
            title: Text(lesson.title),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => LessonDetailScreen(lesson: lesson),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
