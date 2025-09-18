import 'package:shared_preferences/shared_preferences.dart';
class NotesService {
  static Future<String?> getNote(String lessonId) async {
    if (lessonId.isEmpty) return null;
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("note_$lessonId");
  }

  static Future<void> saveNote(String lessonId, String note) async {
    if (lessonId.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("note_$lessonId", note);
  }

  static Future<Map<String, String>> getAllNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final keys = prefs.getKeys().where((k) => k.startsWith("note_"));
    final Map<String, String> notes = {};
    for (var key in keys) {
      final value = prefs.getString(key);
      if (value != null && value.isNotEmpty) {
        notes[key.replaceFirst("note_", "")] = value;
      }
    }
    return notes;
  }

  static Future<void> deleteNote(String lessonId) async {
    if (lessonId.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("note_$lessonId");
  }
}
