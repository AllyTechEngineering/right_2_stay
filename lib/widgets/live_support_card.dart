import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/utilities/url_launcher_helpers.dart';

class LiveSupportCard extends StatelessWidget {
  const LiveSupportCard({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    double screenWidth = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.all(screenWidth * 0.005),  // Outer padding
      child: Container(
        width:double.infinity,
        decoration: BoxDecoration(
          color: Colors.green.shade50, // Light green background
          borderRadius: BorderRadius.circular(12.0), // Rounded corners
          border: Border.all(
            color: Colors.green.shade200,
          ), // Light green border
        ),
        padding: EdgeInsets.all(12.0), // Inner padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title Row with Icon and Text
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.headset_mic,
                  size: 32,
                  color: Colors.green,
                ), // Left Icon (Headset)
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
                        WidgetSpan(
                          child: Padding(
                            padding: EdgeInsets.only(right: 5),
                            child: Icon(
                              Icons.call,
                              size: 18,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                        TextSpan(text: "Get 24/7 Live Support"),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12), // Space between title and description
            // Description
            Text(
              "Connect with legal experts at CIAM for emergency immigration support.",
              style: TextStyle(fontSize: 16, color: Colors.black87),
              softWrap: true, // Ensures text wraps properly
            ),
            SizedBox(height: 16), // Space before button
            // Full-Width Button
            SizedBox(
              width: double.infinity, // Full width
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(
                    context,
                  ).pushNamed('/call-support'); // Navigate to call screen
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green, // Button color
                  padding: EdgeInsets.symmetric(vertical: 14), // Padding
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0), // Rounded corners
                  ),
                ),
                child: Text(
                  "Call for Immediate Help",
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
