import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class EmergencyLifeline extends StatelessWidget {
  const EmergencyLifeline({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16.0,
        vertical: 8.0,
      ), // Outer padding
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white, // Background color
          borderRadius: BorderRadius.circular(12.0), // Rounded corners
          border: Border.all(color: Colors.grey.shade300), // Light border
        ),
        padding: EdgeInsets.all(16.0), // Inner padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title Row with Icon and Text
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.campaign,
                  size: 28,
                  color: Colors.grey.shade700,
                ), // Left Icon
                SizedBox(width: 8), // Space between icon and text
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      children: [
                        TextSpan(text: "'Don't Deport Me' – "),
                        TextSpan(
                          text: "Your Emergency Lifeline",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12), // Space between title and description
            // Description
            Text(
              "One tap alerts your emergency contacts and consular office that you are in danger or being detained. Your location is included for immediate response.",
              style: TextStyle(fontSize: 16, color: Colors.black87),
              softWrap: true, // Ensures text wraps properly
            ),
            SizedBox(height: 16), // Space before progress indicator
            // Progress Indicator with Label
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: LinearProgressIndicator(
                    value: 0.3, // 30% completion
                    backgroundColor: Colors.grey.shade300,
                    color: Colors.blue, // Progress color
                    minHeight: 8.0,
                  ),
                ),
                SizedBox(width: 8), // Space between progress bar and text
                Text(
                  "Setup 30%",
                  style: TextStyle(fontSize: 14, color: Colors.black54),
                ),
              ],
            ),
            SizedBox(height: 16), // Space before button
            // Full-Width Button
            SizedBox(
              width: double.infinity, // Full width
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(
                    context,
                  ).pushNamed('/setup-emergency'); // Navigate to setup screen
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green, // Button color
                  padding: EdgeInsets.symmetric(vertical: 14), // Padding
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0), // Rounded corners
                  ),
                ),
                child: Text(
                  "Set Up Emergency Alerts",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
