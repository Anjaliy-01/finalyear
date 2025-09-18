import 'package:shared_preferences/shared_preferences.dart';

class BookmarkService {
  static const String _key = "bookmarked_lessons";

  static Future<List<String>> getBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_key) ?? [];
  }

  static Future<void> toggleBookmark(String lessonId) async {
    final prefs = await SharedPreferences.getInstance();
    final bookmarks = prefs.getStringList(_key) ?? [];

    if (bookmarks.contains(lessonId)) {
      bookmarks.remove(lessonId);
    } else {
      bookmarks.add(lessonId);
    }

    await prefs.setStringList(_key, bookmarks);
  }

  static Future<bool> isBookmarked(String lessonId) async {
    final prefs = await SharedPreferences.getInstance();
    final bookmarks = prefs.getStringList(_key) ?? [];
    return bookmarks.contains(lessonId);
  }
}
