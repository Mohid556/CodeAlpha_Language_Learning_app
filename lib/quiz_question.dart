/// A single multiple-choice quiz question, built from a category's
/// flashcards: "What does X mean?" with one correct option and a
/// few distractors.
class QuizQuestion {
  final String categoryId;
  final String prompt;
  final List<String> options;
  final int correctIndex;

  const QuizQuestion({
    required this.categoryId,
    required this.prompt,
    required this.options,
    required this.correctIndex,
  });

  String get correctAnswer => options[correctIndex];
}