import 'package:flutter/material.dart';
import 'app_theme.dart';

enum OptionState { idle, correct, incorrect }

/// One answer choice in a quiz question. Changes color to green/red
/// once an answer has been picked, so feedback is immediate.
class QuizOptionButton extends StatelessWidget {
  final String text;
  final OptionState state;
  final VoidCallback? onTap;

  const QuizOptionButton({
    super.key,
    required this.text,
    required this.state,
    required this.onTap,
  });

  Color get _borderColor {
    switch (state) {
      case OptionState.correct:
        return AppColors.success;
      case OptionState.incorrect:
        return AppColors.error;
      case OptionState.idle:
        return const Color(0xFFE7E1D8);
    }
  }

  Color get _backgroundColor {
    switch (state) {
      case OptionState.correct:
        return AppColors.success.withValues(alpha: 0.1);
      case OptionState.incorrect:
        return AppColors.error.withValues(alpha: 0.1);
      case OptionState.idle:
        return AppColors.surface;
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: _backgroundColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _borderColor, width: 1.5),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            child: Text(
              text,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontSize: 15,
              ),
            ),
          ),
        ),
      ),
    );
  }
}