import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'package:learn_mate/models/quiz.dart';
import 'package:learn_mate/services/gamification_service.dart';

class QuizScreen extends StatefulWidget {
  final Quiz quiz;

  const QuizScreen({super.key, required this.quiz});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentQuestion = 0;
  int _score = 0;
  int? _selectedOption;
  bool _answered = false;
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 2));
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  void _nextQuestion() async {
    if (_selectedOption == null) return;

    final correctAnswer =
        widget.quiz.questions[_currentQuestion].correctAnswerIndex;

    if (_selectedOption == correctAnswer) {
      _score++;
      await GamificationService.addPoints(10);
    }

    if (_currentQuestion < widget.quiz.questions.length - 1) {
      setState(() {
        _currentQuestion++;
        _selectedOption = null;
        _answered = false;
      });
    } else {
      _confettiController.play();
      _showResultDialog();
    }
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Stack(
        children: [
          AlertDialog(
            title: const Text("Quiz Completed 🎉"),
            content: Text(
              "Your score: $_score / ${widget.quiz.questions.length}\n"
                  "You earned ${_score * 10} points!",
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: const Text("Close"),
              )
            ],
          ),
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              colors: const [Colors.green, Colors.blue, Colors.pink, Colors.orange],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final question = widget.quiz.questions[_currentQuestion];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.quiz.title),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Progress bar
            LinearProgressIndicator(
              value: (_currentQuestion + 1) / widget.quiz.questions.length,
              backgroundColor: Colors.grey.shade300,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 24),

            // Question
            Text(
              "Q${_currentQuestion + 1}: ${question.question}",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 20),

            // Options
            Expanded(
              child: ListView.builder(
                itemCount: question.options.length,
                itemBuilder: (context, index) {
                  final isSelected = _selectedOption == index;
                  final isCorrect = question.correctAnswerIndex == index;

                  Color? color;
                  if (_answered) {
                    if (isSelected && isCorrect) {
                      color = Colors.green;
                    } else if (isSelected && !isCorrect) {
                      color = Colors.red;
                    } else if (isCorrect) {
                      color = Colors.green.withOpacity(0.7);
                    }
                  }

                  return Card(
                    color: color,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      title: Text(question.options[index]),
                      leading: Radio<int>(
                        value: index,
                        groupValue: _selectedOption,
                        onChanged: (value) {
                          if (!_answered) {
                            setState(() {
                              _selectedOption = value;
                              _answered = true;
                            });
                          }
                        },
                      ),
                    ),
                  );
                },
              ),
            ),

            // Next button
            ElevatedButton.icon(
              onPressed: _selectedOption != null ? _nextQuestion : null,
              icon: const Icon(Icons.arrow_forward),
              label: Text(
                _currentQuestion == widget.quiz.questions.length - 1
                    ? "Finish"
                    : "Next",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
