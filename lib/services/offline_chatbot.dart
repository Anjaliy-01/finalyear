// This file contains the logic for the simple offline chatbot.
// It will answer predefined questions based on keywords from a query.

import 'package:learn_mate/models/lesson.dart';
import 'package:learn_mate/services/local_db.dart';

class ChatbotService {
  final DatabaseHelper _dbHelper = DatabaseHelper();

  // A simple function to get a canned response based on a keyword.
  Future<String> getResponse(String query) async {
    // Normalize the query for easier matching.
    final normalizedQuery = query.toLowerCase().trim();

    // Fetch lessons from the database to use in responses.
    final lessons = await _dbHelper.getLessons();
    final lessonTitles = lessons.map((l) => l.title).toList().join(', ');

    // Check for specific keywords to provide an answer.
    if (normalizedQuery.contains('hello') || normalizedQuery.contains('hi')) {
      return 'Hello! How can I help you today?';
    } else if (normalizedQuery.contains('who are you') || normalizedQuery.contains('what is this')) {
      return 'I am LearnMate, your friendly offline chatbot. I can help you find information about your lessons.';
    } else if (normalizedQuery.contains('what lessons do i have') || normalizedQuery.contains('list lessons')) {
      if (lessons.isEmpty) {
        return 'You have no lessons synced yet. Please sync lessons from the main screen.';
      }
      return 'You have the following lessons synced: $lessonTitles';
    } else if (normalizedQuery.contains('sync')) {
      return 'You can sync new lessons from the main screen by tapping the "Sync Lessons" button.';
    } else if (normalizedQuery.contains('thank you') || normalizedQuery.contains('thanks')) {
      return 'You\'re welcome! Let me know if you need anything else.';
    } else {
      return 'Sorry, I don\'t understand that. I can help with general questions about the app and your synced lessons.';
    }
  }
}
