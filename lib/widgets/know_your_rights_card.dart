import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class KnowYourRightsCard extends StatelessWidget {
  const KnowYourRightsCard({super.key});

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
          border: Border.all(
            color: Colors.purple.shade100,
          ), // Light purple border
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
                  Icons.balance,
                  size: 32,
                  color: Colors.purple,
                ), // Left Icon (Scales of Justice)
                SizedBox(width: 8), // Space between icon and text
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        fontFamily: 'OpenSans',
                      ),
                      children: [
                        TextSpan(text: localizations.kyr_card_content_1),
                        TextSpan(
                          text: localizations.kyr_card_content_1a,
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
              localizations.kyr_card_content_2,
              style: TextStyle(fontSize: 16, color: Colors.black87),
              softWrap: true, // Ensures text wraps properly
            ),
            SizedBox(height: 16), // Space before button
            // Full-Width Button
            SizedBox(
              width: double.infinity, // Full width
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(context).pushNamed(
                    '/download-rights-card',
                  ); // Navigate to download screen
                },
                icon: Icon(
                  Icons.file_download,
                  color: Colors.white,
                ), // Left icon
                label: Text(
                  localizations.kyr_card_content_3,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontFamily: 'OpenSans',
                    wordSpacing: -1.0,
                  ),
                  softWrap: true,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple, // Button color
                  padding: EdgeInsets.symmetric(vertical: 7), // Padding
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0), // Rounded corners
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
