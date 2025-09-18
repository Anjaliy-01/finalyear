// This file defines the Quiz data model.

import 'quiz_question.dart';

class Quiz {
  final String id;
  final String title;
  final List<QuizQuestion> questions;

  Quiz({
    required this.id,
    required this.title,
    required this.questions,
  });

  // A factory constructor to create a Quiz from a map (for database use).
  factory Quiz.fromMap(Map<String, dynamic> map) {
    // You would parse questions here, but for now, we'll keep it simple.
    // This method will be expanded later if quizzes are stored in the database.
    return Quiz(
      id: map['id'] as String,
      title: map['title'] as String,
      questions: [],
    );
  }

  // Method to convert a Quiz object to a map (for database use).
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
    };
  }
}
