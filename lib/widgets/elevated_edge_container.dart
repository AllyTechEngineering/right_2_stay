import 'package:flutter/material.dart';

class ElevatedEdgeContainer extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color backgroundColor;
  final double borderRadius;

  const ElevatedEdgeContainer({
    super.key,
    required this.icon,
    required this.text,
    this.backgroundColor = Colors.white,
    this.borderRadius = 12.0,
  });

  @override
  Widget build(BuildContext context) {
    // Get the screen width and set the container width to 90% of it.
    final double screenWidth = MediaQuery.of(context).size.width;
    final double containerWidth = screenWidth * 0.9;

    return Center(
      child: Container(
        width: containerWidth,
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius),
          boxShadow: [
            // Darker shadow for the left edge.
            BoxShadow(
              color: Theme.of(context).colorScheme.onSurface,
              offset: const Offset(-4, 0), // Shift left.
              blurRadius: 6,
            ),
            // Lighter shadows for the top edge.
            BoxShadow(
              color: Theme.of(context).colorScheme.onSurface,
              offset: const Offset(0, -2),
              blurRadius: 4,
            ),
            // Lighter shadows for the bottom edge.
            BoxShadow(
              color: Theme.of(context).colorScheme.onSurface,
              offset: const Offset(0, 2),
              blurRadius: 4,
            ),
            // Lighter shadow for the right edge.
            BoxShadow(
              color: Colors.blue,
              offset: const Offset(2, 0),
              blurRadius: 4,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: Colors.black),
            const SizedBox(width: 12),
            Flexible(
              child: Text(
                text,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18.0, color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
