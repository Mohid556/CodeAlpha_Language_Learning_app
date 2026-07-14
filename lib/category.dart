import 'package:flutter/material.dart';

/// A learning category — e.g. Vocabulary, Phrases, Grammar.
/// Each has its own color so the app reads as colorful and organized
/// rather than uniform.
class Category {
  final String id;
  final String title;
  final String description;
  final Color color;

  const Category({
    required this.id,
    required this.title,
    required this.description,
    required this.color,
  });
}