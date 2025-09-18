// lib/mock_quizzes.dart
import 'package:learn_mate/models/quiz.dart';
import 'package:learn_mate/models/quiz_question.dart';

final mockQuizzes = [
  Quiz(
    id: "quiz1",  // ✅ ID added
    title: "Science Basics",
    questions: [
      QuizQuestion(
        question: "What is the chemical symbol for water?",
        options: ["O2", "H2O", "CO2", "HO"],
        correctAnswerIndex: 1,
      ),
      QuizQuestion(
        question: "Which planet is known as the Red Planet?",
        options: ["Earth", "Mars", "Jupiter", "Venus"],
        correctAnswerIndex: 1,
      ),
    ],
  ),
  Quiz(
    id: "quiz2",  // ✅ ID added
    title: "Math Fundamentals",
    questions: [
      QuizQuestion(
        question: "What is 5 × 3?",
        options: ["8", "10", "15", "20"],
        correctAnswerIndex: 2,
      ),
      QuizQuestion(
        question: "What is the square root of 16?",
        options: ["2", "4", "8", "6"],
        correctAnswerIndex: 1,
      ),
    ],
  ),
];
