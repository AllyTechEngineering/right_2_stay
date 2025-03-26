import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class EmergencyLifeline extends StatelessWidget {
  const EmergencyLifeline({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.all(screenWidth * 0.005), // Outer padding
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white, // Background color
          borderRadius: BorderRadius.circular(12.0), // Rounded corners
          border: Border.all(color: Colors.grey.shade300), // Light border
        ),
        padding: EdgeInsets.all(8.0), // Inner padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title Row with Icon and Text
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.campaign,
                  size: 20,
                  color: Colors.grey.shade700,
                ), // Left Icon
                SizedBox(width: 4), // Space between icon and text
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      children: [
                        TextSpan(
                          text: localizations.emergency_lifeline_content_1,
                          style: Theme.of(
                            context,
                          ).textTheme.displayMedium?.copyWith(fontSize: 14.0),
                        ),
                        TextSpan(
                          text: localizations.emergency_lifeline_content_2,
                          style: Theme.of(
                            context,
                          ).textTheme.displayMedium?.copyWith(fontSize: 14.0),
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
              localizations.emergency_lifeline_content_3,
              style: Theme.of(
                context,
              ).textTheme.displaySmall?.copyWith(fontSize: 10.0),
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
                    backgroundColor: Color(0xFFE5F5E0), // Background color
                    color: Color(0xFF147107), // Progress color
                    minHeight: 8.0,
                  ),
                ),
                SizedBox(width: 8), // Space between progress bar and text
                Text(
                  "${localizations.emergency_lifeline_content_4} 30%", // 30% completion
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.black,
                    fontSize: 10.0,
                  ),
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
                  ).pushNamed('/contacts'); // Navigate to setup screen
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF147107), // Button color
                  padding: EdgeInsets.symmetric(vertical: 14), // Padding
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0), // Rounded corners
                  ),
                ),
                child: Text(
                  localizations.emergency_lifeline_content_5,
                  style: Theme.of(
                    context,
                  ).textTheme.displayLarge?.copyWith(fontSize: 14.0),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
