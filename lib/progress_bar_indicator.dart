import 'package:flutter/material.dart';

/// A slim rounded progress bar showing how far through the
/// current flashcard set or quiz the user is.
class ProgressBarIndicator extends StatelessWidget {
  final double progress; // 0.0 to 1.0
  final Color color;

  const ProgressBarIndicator({
    super.key,
    required this.progress,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(100),
      child: LinearProgressIndicator(
        value: progress.clamp(0.0, 1.0),
        minHeight: 6,
        backgroundColor: color.withValues(alpha: 0.15),
        valueColor: AlwaysStoppedAnimation<Color>(color),
      ),
    );
  }
}