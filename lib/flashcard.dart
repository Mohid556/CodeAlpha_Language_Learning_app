/// A single flashcard: a word or phrase in the target language,
/// its translation, and a simple phonetic pronunciation guide.
class Flashcard {
  final String categoryId;
  final String term;
  final String translation;
  final String pronunciation;

  const Flashcard({
    required this.categoryId,
    required this.term,
    required this.translation,
    required this.pronunciation,
  });
}