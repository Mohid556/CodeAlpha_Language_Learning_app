import 'package:flutter/material.dart';
import 'package:language_learning_app/flashcard.dart';
import 'package:language_learning_app/progress_bar_indicator.dart';
import 'category_data.dart';
import 'flashcard_widget.dart';
import 'language.dart';
import 'quiz_screen.dart';

class FlashcardScreen extends StatefulWidget {
  final String categoryId;
  final Language language;
  final List<Flashcard> cards;

  const FlashcardScreen({
    super.key,
    required this.categoryId,
    required this.language,
    required this.cards,
  });

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {
  int _index = 0;

  Color get _accent =>
      categoriesData.firstWhere((c) => c.id == widget.categoryId).color;

  void _next() {
    if (_index < widget.cards.length - 1) {
      setState(() => _index += 1);
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => QuizScreen(
            categoryId: widget.categoryId,
            language: widget.language,
            cards: widget.cards,
          ),
        ),
      );
    }
  }

  void _previous() {
    if (_index > 0) setState(() => _index -= 1);
  }

  @override
  Widget build(BuildContext context) {
    final category = categoriesData.firstWhere((c) => c.id == widget.categoryId);
    final card = widget.cards[_index];
    final isLast = _index == widget.cards.length - 1;

    return Scaffold(
      backgroundColor: Colors.black26,
      appBar: AppBar(
        backgroundColor: Colors.cyanAccent,
        title: Center(
            child: Text('${category.title} · ${widget.language.name}')),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ProgressBarIndicator(
                progress: (_index + 1) / widget.cards.length,
                color: _accent,
              ),
              const SizedBox(height: 8),
              Text(
                'Card ${_index + 1} of ${widget.cards.length}',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),
              Expanded(
                child: Center(
                  child: FlashcardWidget(
                    key: ValueKey(card.term),
                    card: card,
                    accent: _accent,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Tap the card to flip it',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  if (_index > 0)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _previous,
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ),
                        child: const Text('Back'),
                      ),
                    ),
                  if (_index > 0) const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: _next,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _accent,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(100),
                        ),
                      ),
                      child: Text(isLast ? 'Start quiz' : 'Next card'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}