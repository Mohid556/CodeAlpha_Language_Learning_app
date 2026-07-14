import 'package:flutter/material.dart';
import 'package:language_learning_app/category.dart';


const List<Category> categoriesData = [
  Category(
    id: 'vocabulary',
    title: 'Vocabulary',
    description: 'Everyday words to build your foundation',
    color: Colors.orange, // warm terracotta
  ),
  Category(
    id: 'phrases',
    title: 'Phrases',
    description: 'Common expressions for real conversations',
    color: Colors.lightGreen, // dusty violet
  ),
  Category(
    id: 'grammar',
    title: 'Grammar',
    description: 'Core patterns that hold sentences together',
    color: Colors.teal, // deep teal
  ),
];