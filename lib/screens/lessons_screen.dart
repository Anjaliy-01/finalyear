import 'package:flutter/material.dart';
import 'package:learn_mate/models/lesson.dart';
import 'package:learn_mate/services/lesson_service.dart';
import 'package:learn_mate/screens/lesson_detail_screen.dart';
import 'package:learn_mate/screens/bookmarked_lessons_screen.dart';
import 'package:learn_mate/widgets/lesson_card.dart';

class LessonsScreen extends StatefulWidget {
  const LessonsScreen({super.key});

  @override
  State<LessonsScreen> createState() => _LessonsScreenState();
}

class _LessonsScreenState extends State<LessonsScreen> {
  List<Lesson> _lessons = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadLessons();
  }

  // ✅ Load lessons from DB
  Future<void> _loadLessons() async {
    try {
      setState(() => _loading = true);
      final lessons = await LessonService.getLessons();
      setState(() {
        _lessons = lessons;
        _loading = false;
      });
    } catch (e) {
      setState(() => _loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error loading lessons: $e")),
      );
    }
  }

  // ✅ Sync lessons (mock data for now)
  Future<void> _syncLessons() async {
    try {
      setState(() => _loading = true);
      await LessonService.syncLessons();
      await _loadLessons();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Lessons synced successfully")),
      );
    } catch (e) {
      setState(() => _loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Sync failed: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Lessons"),
        actions: [
          IconButton(
            icon: const Icon(Icons.star),
            tooltip: "Bookmarked Lessons",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const BookmarkedLessonsScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _lessons.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("No lessons available."),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: _syncLessons,
              icon: const Icon(Icons.sync),
              label: const Text("Sync Now"),
            ),
          ],
        ),
      )
          : RefreshIndicator(
        onRefresh: _loadLessons,
        child: ListView.builder(
          padding: const EdgeInsets.only(top: 12, bottom: 80),
          itemCount: _lessons.length,
          itemBuilder: (context, index) {
            final lesson = _lessons[index];
            return LessonCard(
              lesson: lesson,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        LessonDetailScreen(lesson: lesson),
                  ),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _syncLessons,
        icon: const Icon(Icons.sync),
        label: const Text("Sync"),
      ),
    );
  }
}
