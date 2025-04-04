import 'package:flutter/material.dart';

class CustomDecorations {
  static BoxDecoration gradientContainer({required BuildContext context}) {
    return BoxDecoration(
      gradient: LinearGradient(
        colors: [
          Theme.of(context).colorScheme.secondary.withAlpha(255 * 0.9.round()),
          Theme.of(context).colorScheme.onTertiary.withAlpha(255 * 0.7.round()),
          Theme.of(context).colorScheme.onTertiary.withAlpha(255 * 1.0.round()),
        ],
        stops: [0.0, 0.8, 1.0],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ),
      borderRadius: BorderRadius.circular(8),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withAlpha(90), // Replaces withOpacity
          offset: const Offset(4, 4),
          blurRadius: 3,
        ),
      ],
    );
  }
}
