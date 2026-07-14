import 'package:flutter/material.dart';
import 'package:language_learning_app/category_data.dart';
import 'package:language_learning_app/language.dart';

class ResultScreen extends StatelessWidget {
  final String categoryId;
  final Language language;
  final int score;
  final int total;

  const ResultScreen({
    super.key,
    required this.categoryId,
    required this.language,
    required this.score,
    required this.total,
  });

  String get _message {
    final ratio = total == 0 ? 0.0 : score / total;
    if (ratio == 1.0) return 'Perfect score — you nailed it!';
    if (ratio >= 0.7) return 'Great job, keep it up!';
    if (ratio >= 0.4) return 'Good start — a bit more practice will help.';
    return 'Keep going — every review makes it stick.';
  }

  @override
  Widget build(BuildContext context) {
    final category = categoriesData.firstWhere((c) => c.id == categoryId);

    return Scaffold(
      backgroundColor: Colors.black26,
      appBar: AppBar(
        backgroundColor: Colors.cyanAccent,
          title: Center(
          child: const Text('Results'))),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: category.color.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  '$score/$total',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: category.color,
                  ),
                ),
              ),
              const SizedBox(height: 28),
              Text(
                _message,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(
                '${category.title} · ${language.name}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: category.color,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
                child: const Text('Back to categories'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}