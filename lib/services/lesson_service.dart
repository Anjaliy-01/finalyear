import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:learn_mate/models/lesson.dart';

class LessonService {
  static Database? _db;

  // ✅ Initialize DB
  static Future<Database> _getDb() async {
    if (_db != null) return _db!;

    Directory docsDir = await getApplicationDocumentsDirectory();
    String path = join(docsDir.path, "lessons.db");

    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE lessons (
            id TEXT PRIMARY KEY,
            title TEXT,
            description TEXT,
            fileType TEXT,
            filePath TEXT
          )
        ''');
      },
    );
    return _db!;
  }

  // ✅ Get all lessons
  static Future<List<Lesson>> getLessons() async {
    final db = await _getDb();
    final results = await db.query("lessons");

    return results.map((map) => Lesson.fromMap(map)).toList();
  }

  // ✅ Insert or Update lesson
  static Future<void> saveLesson(Lesson lesson) async {
    final db = await _getDb();
    await db.insert(
      "lessons",
      lesson.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // ✅ Delete lesson
  static Future<void> deleteLesson(String id) async {
    final db = await _getDb();
    await db.delete("lessons", where: "id = ?", whereArgs: [id]);
  }

  // ✅ Sync lessons (Mock Example)
  static Future<void> syncLessons() async {
    // ⚡ TODO: replace with Firebase / Server fetch
    final mockLessons = [
      Lesson(
        id: "1",
        title: "Introduction to Flutter",
        description: "Basics of Flutter framework",
        fileType: "pdf",
        filePath: "/storage/flutter_intro.pdf",
      ),
      Lesson(
        id: "2",
        title: "Dart Programming",
        description: "Learn Dart essentials",
        fileType: "video",
        filePath: "/storage/dart_video.mp4",
      ),
    ];

    for (var lesson in mockLessons) {
      await saveLesson(lesson);
    }
  }
}
