import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'language.dart';

/// A pill-shaped chip for picking the language being studied.
class LanguageChip extends StatelessWidget {
  final Language language;
  final bool selected;
  final VoidCallback onTap;

  const LanguageChip({
    super.key,
    required this.language,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        margin: const EdgeInsets.only(right: 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.ink : AppColors.surface,
          borderRadius: BorderRadius.circular(100),
          border: Border.all(
            color: selected ? AppColors.ink : const Color(0xFFE7E1D8),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(language.flagEmoji, style: const TextStyle(fontSize: 16)),
            const SizedBox(width: 8),
            Text(
              language.name,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: selected ? Colors.white : AppColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}