import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'flashcard.dart';

/// A flashcard that shows the term AND its translation + pronunciation
/// together, so the user doesn't need to flip it to see the answer.
class FlashcardWidget extends StatelessWidget {
  final Flashcard card;
  final Color accent;

  const FlashcardWidget({
    super.key,
    required this.card,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: accent,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Term (original word/phrase)
          Text(
            card.term,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),
          Container(
            height: 1,
            width: 80,
            color: Colors.white.withValues(alpha: 0.4),
          ),
          const SizedBox(height: 20),

          // Translation card (answer) - always visible, styled as a
          // lighter panel inside the same card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  card.translation,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: accent,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '/ ${card.pronunciation} /',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}