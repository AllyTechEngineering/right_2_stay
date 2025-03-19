import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/utilities/url_launcher_helpers.dart';

class CallToActionButtons extends StatelessWidget {
  const CallToActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    double screenWidth = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0), // Outer padding
      child: Column(
        children: [
          // Primary "Get Started Now" Button
          SizedBox(
            width: double.infinity, // Full width
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).pushNamed(''); // Navigate to Get Started
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue, // Button color
                padding: EdgeInsets.symmetric(vertical: 14), // Padding
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25.0), // Rounded corners
                ),
              ),
              child: Text(
                "Get Started Now",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
          ),
          SizedBox(height: 8), // Space between buttons

          // Secondary "Share This App" Button (Outlined)
          SizedBox(
            width: double.infinity, // Full width
            child: OutlinedButton.icon(
              onPressed: () {
                Navigator.of(context).pushNamed(''); // Navigate to Share App
              },
              icon: Icon(Icons.share, color: Colors.blue), // Left icon
              label: Text(
                "Help Someone Stay Safe - Share This App",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blue),
              ),
              style: OutlinedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 14), // Padding
                side: BorderSide(color: Colors.blue.shade300), // Border color
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25.0), // Rounded corners
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}