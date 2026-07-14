import 'package:flutter/material.dart';
import 'package:language_learning_app/category_data.dart';
import 'package:language_learning_app/flashcard.dart';
import 'package:language_learning_app/progress_bar_indicator.dart';
import 'package:language_learning_app/quiz_genraator.dart';
import 'package:language_learning_app/quiz_option_button.dart';
import 'package:language_learning_app/quiz_question.dart';
import 'language.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  final String categoryId;
  final Language language;
  final List<Flashcard> cards;

  const QuizScreen({
    super.key,
    required this.categoryId,
    required this.language,
    required this.cards,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late final List<QuizQuestion> _questions;
  int _index = 0;
  int _score = 0;
  int? _selectedOption;
  bool _answered = false;

  Color get _accent =>
      categoriesData.firstWhere((c) => c.id == widget.categoryId).color;

  @override
  void initState() {
    super.initState();
    _questions = generateQuiz(widget.cards);
  }

  void _selectOption(int optionIndex) {
    if (_answered) return;

    setState(() {
      _selectedOption = optionIndex;
      _answered = true;
      if (optionIndex == _questions[_index].correctIndex) {
        _score += 1;
      }
    });
  }

  void _nextQuestion() {
    if (_index < _questions.length - 1) {
      setState(() {
        _index += 1;
        _selectedOption = null;
        _answered = false;
      });
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => ResultScreen(
            categoryId: widget.categoryId,
            language: widget.language,
            score: _score,
            total: _questions.length,
          ),
        ),
      );
    }
  }

  OptionState _stateFor(int optionIndex) {
    if (!_answered) return OptionState.idle;
    final question = _questions[_index];
    if (optionIndex == question.correctIndex) return OptionState.correct;
    if (optionIndex == _selectedOption) return OptionState.incorrect;
    return OptionState.idle;
  }

  @override
  Widget build(BuildContext context) {
    final category = categoriesData.firstWhere((c) => c.id == widget.categoryId);
    final question = _questions[_index];
    final isLast = _index == _questions.length - 1;

    return Scaffold(
      backgroundColor: Colors.black26,
      appBar: AppBar(
        backgroundColor: Colors.cyanAccent,
        title: Center(child: Text('${category.title} quiz')),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ProgressBarIndicator(
                progress: (_index + 1) / _questions.length,
                color: _accent,
              ),
              const SizedBox(height: 8),
              Text(
                'Question ${_index + 1} of ${_questions.length}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 32),
              Text(
                'What does this mean?',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 8),
              Text(
                question.prompt,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: _accent,
                ),
              ),
              const SizedBox(height: 32),
              ...List.generate(question.options.length, (i) {
                return QuizOptionButton(
                  text: question.options[i],
                  state: _stateFor(i),
                  onTap: () => _selectOption(i),
                );
              }),
              const Spacer(),
              if (_answered)
                ElevatedButton(
                  onPressed: _nextQuestion,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _accent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                  child: Text(isLast ? 'See results' : 'Next question'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}