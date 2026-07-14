import 'package:flutter/material.dart';
import 'package:language_learning_app/category_data.dart';
import 'package:language_learning_app/flashcard_data.dart';
import 'package:language_learning_app/language_data.dart';
import 'category_card.dart';
import 'flashcard_screen.dart';
import 'language.dart';
import 'language_chip.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Language _selectedLanguage = languagesData.first;

  void _openCategory(String categoryId) {
    final key = '${_selectedLanguage.code}-$categoryId';
    final cards = flashcardsData[key] ?? [];

    if (cards.isEmpty) return;

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => FlashcardScreen(
          categoryId: categoryId,
          language: _selectedLanguage,
          cards: cards,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black26,
      appBar: AppBar(
        title: Center(child: const Text('Language Learning App',style: TextStyle(
          fontSize: 30
        ),)),
        backgroundColor: Colors.cyanAccent,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(24),
          child: Padding(
            padding: const EdgeInsets.only(left: 16, bottom: 10),
            child: Align(
              alignment: Alignment.center,
              child: Text(
                'A few words a day, one language at a time.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Choose a language',style: TextStyle(
                fontSize: 22
              ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 44,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: languagesData
                      .map((lang) => LanguageChip(
                    language: lang,
                    selected: lang.code == _selectedLanguage.code,
                    onTap: () => setState(() => _selectedLanguage = lang),
                  ))
                      .toList(),
                ),
              ),
              const SizedBox(height: 28),
              Text(
                'Pick a category',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              Expanded(
                child: GridView.builder(
                  itemCount: categoriesData.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.82,
                  ),
                  itemBuilder: (context, index) {
                    final category = categoriesData[index];
                    final key = '${_selectedLanguage.code}-${category.id}';
                    final count = flashcardsData[key]?.length ?? 0;

                    return CategoryCard(
                      category: category,
                      cardCount: count,
                      onTap: () => _openCategory(category.id),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}