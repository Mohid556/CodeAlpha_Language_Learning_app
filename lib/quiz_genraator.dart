import 'dart:math';
import 'package:language_learning_app/quiz_question.dart';
import 'flashcard.dart';

/// Builds a small multiple-choice quiz out of a set of flashcards:
/// each question asks for the translation of one term, with three
/// wrong answers pulled from the other cards in the same set.
List<QuizQuestion> generateQuiz(List<Flashcard> cards, {int questionCount = 5}) {
  if (cards.length < 4) {
    // Not enough cards to build proper distractors — quiz every card once.
    return cards
        .map((c) => QuizQuestion(
      categoryId: c.categoryId,
      prompt: c.term,
      options: [c.translation],
      correctIndex: 0,
    ))
        .toList();
  }

  final random = Random();
  final shuffled = List<Flashcard>.from(cards)..shuffle(random);
  final selected = shuffled.take(min(questionCount, cards.length)).toList();

  return selected.map((card) {
    final distractors = cards
        .where((c) => c.translation != card.translation)
        .toList()
      ..shuffle(random);

    final options = <String>[
      card.translation,
      ...distractors.take(3).map((c) => c.translation),
    ]..shuffle(random);

    return QuizQuestion(
      categoryId: card.categoryId,
      prompt: card.term,
      options: options,
      correctIndex: options.indexOf(card.translation),
    );
  }).toList();
}