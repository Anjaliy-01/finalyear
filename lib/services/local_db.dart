// This file handles all local database operations using SQLite.
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:learn_mate/models/lesson.dart';

// The database helper class to manage all database-related operations.
class DatabaseHelper {
  // A static instance of the database to ensure we only have one.
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  // Getter for the database, creating it if it doesn't exist.
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  // Method to initialize the database.
  Future<Database> _initDatabase() async {
    // Get the default database location for the platform.
    String documentsDirectory = await getDatabasesPath();
    String path = join(documentsDirectory, 'learnmate.db');


    // Open the database, creating the 'lessons' table if it doesn't exist.
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE lessons(
            id TEXT PRIMARY KEY,
            title TEXT,
            fileType TEXT,
            filePath TEXT
          )
        ''');
      },
      // You can add a method to handle database upgrades here if needed.
    );
  }

  // Method to insert a new lesson into the database.
  Future<void> insertLesson(Lesson lesson) async {
    final db = await database;
    await db.insert(
      'lessons',
      lesson.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Method to retrieve all lessons from the database.
  Future<List<Lesson>> getLessons() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('lessons');

    // Convert the list of maps into a list of Lesson objects.
    return List.generate(maps.length, (i) {
      return Lesson.fromMap(maps[i]);
    });
  }

  // Method to clear all data from the lessons table.
  Future<void> clearLessons() async {
    final db = await database;
    await db.delete('lessons');
  }
}
