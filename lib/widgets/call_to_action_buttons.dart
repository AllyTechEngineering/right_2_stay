import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:share_plus/share_plus.dart';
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
                Navigator.of(
                  context,
                ).pushNamed('/getStarted'); // Navigate to Get Started
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(
                  255,
                  29,
                  122,
                  199,
                ), // Button color
                padding: EdgeInsets.all(8.0), // Padding
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0), // Rounded corners
                ),
              ),
              child: Text(
                //Get Started Now
                localizations.call_to_action_content_1,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.white, // Text color
                ),
              ),
            ),
          ),
          SizedBox(height: 8), // Space between buttons
          // Secondary "Share This App" Button (Outlined)
          SizedBox(
            width: double.infinity, // Full width
            //https://apps.apple.com/us/app/sailboat-racing-signals/id6474488492
            child: ElevatedButton.icon(
              onPressed: () {
                Share.share(
                  'Check out the MyRightToStay app. It helps you stay safe and informed. Download it here: https://apps.apple.com/us/app/sailboat-racing-signals/id6474488492', // Replace with real link
                  subject: 'Stay safe with the MyRightToStay app',
                );
              },
              icon: Icon(
                Icons.share,
                color: const Color.fromARGB(255, 6, 89, 156),
              ), // Left icon
              label: Text(
                //Help Someone Stay Safe - Share this App
                localizations.call_to_action_content_2,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Color(0xFF1D7AC7), // Text color
                ),
                textAlign: TextAlign.center,
              ),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(vertical: 7), // Padding
                side: BorderSide(color: Colors.blue.shade300), // Border color
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0), // Rounded corners
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
