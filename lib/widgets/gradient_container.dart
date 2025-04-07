import 'package:flutter/material.dart';
import 'package:right_2_stay/screens_utilities.dart';

class AdaptiveGradientContainer extends StatelessWidget {
  final IconData icon;
  final String text;

  const AdaptiveGradientContainer({
    super.key,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    //final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    // Get the screen width using MediaQuery
    // Use 90% of the screen width for the container
    final containerWidth = screenWidth * 0.9;

    return Center(
      child: Container(
        width: containerWidth,
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.0),
          gradient: const LinearGradient(
            colors: [Colors.blue, Colors.purple],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          // Center children vertically and horizontally
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: Theme.of(context).colorScheme.surface,),
            const SizedBox(height: 8.0),
            Text(
              text,
              textAlign: TextAlign.center,
              style:  TextStyle(fontSize: 18.0, color: Theme.of(context).colorScheme.surface,),
            ),
          ],
        ),
      ),
    );
  }
}
