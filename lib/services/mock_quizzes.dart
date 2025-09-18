// This file provides mock data for quizzes.

import '../models/quiz.dart';
import '../models/quiz_question.dart';

// A simple mock quiz.
final List<Quiz> mockQuizzes = [
  Quiz(
    id: 'quiz-biology',
    title: 'Biology Basics Quiz',
    questions: [
      QuizQuestion(
        question: 'What is the powerhouse of the cell?',
        options: ['Nucleus', 'Mitochondria', 'Ribosome', 'Cytoplasm'],
        correctAnswer: 'Mitochondria',
      ),
      QuizQuestion(
        question: 'Which organelle contains the cell\'s genetic material?',
        options: ['Mitochondria', 'Endoplasmic Reticulum', 'Nucleus', 'Lysosome'],
        correctAnswer: 'Nucleus',
      ),
    ],
  ),
  Quiz(
    id: 'quiz-solar-system',
    title: 'Solar System Quiz',
    questions: [
      QuizQuestion(
        question: 'What is the largest planet in our solar system?',
        options: ['Earth', 'Mars', 'Jupiter', 'Saturn'],
        correctAnswer: 'Jupiter',
      ),
      QuizQuestion(
        question: 'Which planet is known as the "Red Planet"?',
        options: ['Mars', 'Venus', 'Jupiter', 'Mercury'],
        correctAnswer: 'Mars',
      ),
    ],
  ),
];
