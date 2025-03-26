import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
// import 'package:right_2_stay/utilities/url_launcher_helpers.dart';

class CallToActionButtons extends StatelessWidget {
  const CallToActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.all(screenWidth * 0.005), // Outer padding
      child: Column(
        children: [
          // Primary "Get Started Now" Button
          SizedBox(
            width: double.infinity, // Full width
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).pushNamed('/getStarted'); // Navigate to Get Started
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(
                  255,
                  29,
                  122,
                  199,
                ), // Button color
                padding: EdgeInsets.symmetric(vertical: 7), // Padding
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.0), // Rounded corners
                ),
              ),
              child: Text(
                localizations.call_to_action_content_1,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontFamily: 'Open Sans', // Custom font
                ),
              ),
            ),
          ),
          SizedBox(height: 8), // Space between buttons
          // Secondary "Share This App" Button (Outlined)
          SizedBox(
            width: double.infinity, // Full width
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.of(context).pushNamed('/home'); // Navigate to Share App
              },
              icon: Icon(
                Icons.share,
                color: const Color.fromARGB(255, 6, 89, 156),
              ), // Left icon
              label: Text(
                localizations.call_to_action_content_2,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 29, 122, 199),
                ),
                textAlign: TextAlign.center,
              ),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 7), // Padding
                side: BorderSide(color: Colors.blue.shade300), // Border color
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.0), // Rounded corners
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
