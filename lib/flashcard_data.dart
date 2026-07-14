import 'package:language_learning_app/flashcard.dart';

/// Flashcards keyed by "languageCode-categoryId", e.g. "es-vocabulary".
/// Add more entries here to expand content — screens don't need any
/// changes when new cards or languages are added.
final Map<String, List<Flashcard>> flashcardsData = {
  'es-vocabulary': const [
    Flashcard(categoryId: 'vocabulary', term: 'Casa', translation: 'House', pronunciation: 'KAH-sah'),
    Flashcard(categoryId: 'vocabulary', term: 'Agua', translation: 'Water', pronunciation: 'AH-gwah'),
    Flashcard(categoryId: 'vocabulary', term: 'Amigo', translation: 'Friend', pronunciation: 'ah-MEE-goh'),
    Flashcard(categoryId: 'vocabulary', term: 'Comida', translation: 'Food', pronunciation: 'koh-MEE-dah'),
    Flashcard(categoryId: 'vocabulary', term: 'Libro', translation: 'Book', pronunciation: 'LEE-broh'),
    Flashcard(categoryId: 'vocabulary', term: 'Tiempo', translation: 'Time / Weather', pronunciation: 'tee-EHM-poh'),
  ],
  'es-phrases': const [
    Flashcard(categoryId: 'phrases', term: '¿Cómo estás?', translation: 'How are you?', pronunciation: 'KOH-moh ehs-TAHS'),
    Flashcard(categoryId: 'phrases', term: 'Mucho gusto', translation: 'Nice to meet you', pronunciation: 'MOO-choh GOOS-toh'),
    Flashcard(categoryId: 'phrases', term: 'Por favor', translation: 'Please', pronunciation: 'pohr fah-VOHR'),
    Flashcard(categoryId: 'phrases', term: 'No entiendo', translation: "I don't understand", pronunciation: 'noh ehn-tee-EHN-doh'),
    Flashcard(categoryId: 'phrases', term: '¿Dónde está...?', translation: 'Where is...?', pronunciation: 'DOHN-deh ehs-TAH'),
  ],
  'es-grammar': const [
    Flashcard(categoryId: 'grammar', term: 'Ser vs Estar', translation: 'Permanent vs temporary "to be"', pronunciation: 'sehr / ehs-TAHR'),
    Flashcard(categoryId: 'grammar', term: 'El / La', translation: 'Masculine / feminine "the"', pronunciation: 'ehl / lah'),
    Flashcard(categoryId: 'grammar', term: '-ar verbs', translation: 'Regular first-conjugation verbs', pronunciation: 'ahr VEHR-bohs'),
    Flashcard(categoryId: 'grammar', term: 'Muy / Mucho', translation: '"Very" vs "a lot / much"', pronunciation: 'moo-EE / MOO-choh'),
  ],
  'fr-vocabulary': const [
    Flashcard(categoryId: 'vocabulary', term: 'Maison', translation: 'House', pronunciation: 'meh-ZOHN'),
    Flashcard(categoryId: 'vocabulary', term: 'Eau', translation: 'Water', pronunciation: 'oh'),
    Flashcard(categoryId: 'vocabulary', term: 'Ami', translation: 'Friend', pronunciation: 'ah-MEE'),
    Flashcard(categoryId: 'vocabulary', term: 'Nourriture', translation: 'Food', pronunciation: 'noo-ree-TEWR'),
    Flashcard(categoryId: 'vocabulary', term: 'Livre', translation: 'Book', pronunciation: 'LEEV-ruh'),
  ],
  'fr-phrases': const [
    Flashcard(categoryId: 'phrases', term: 'Comment ça va?', translation: 'How are you?', pronunciation: 'koh-mahn sah VAH'),
    Flashcard(categoryId: 'phrases', term: 'Enchanté', translation: 'Nice to meet you', pronunciation: 'ahn-shahn-TAY'),
    Flashcard(categoryId: 'phrases', term: "S'il vous plaît", translation: 'Please', pronunciation: 'seel voo PLEH'),
    Flashcard(categoryId: 'phrases', term: 'Je ne comprends pas', translation: "I don't understand", pronunciation: 'zhuh nuh kohm-prahn PAH'),
  ],
  'fr-grammar': const [
    Flashcard(categoryId: 'grammar', term: 'Le / La', translation: 'Masculine / feminine "the"', pronunciation: 'luh / lah'),
    Flashcard(categoryId: 'grammar', term: 'Être vs Avoir', translation: '"To be" vs "to have"', pronunciation: 'EH-truh / ah-VWAHR'),
    Flashcard(categoryId: 'grammar', term: '-er verbs', translation: 'Regular first-group verbs', pronunciation: 'ehr VEHRBS'),
  ],
};