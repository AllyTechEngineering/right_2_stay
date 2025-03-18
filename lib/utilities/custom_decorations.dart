import 'package:flutter/material.dart';

class CustomDecorations {
  static BoxDecoration gradientContainer({required bool isActive}) {
    return BoxDecoration(
      gradient: LinearGradient(
        colors: [
          Color.fromARGB(255, 197, 212, 244),
          Colors.white,
          Color.fromARGB(255, 197, 212, 244),
        ],
        stops: [0.0, 0.5, 1.0],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ),
      borderRadius: BorderRadius.circular(12),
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
