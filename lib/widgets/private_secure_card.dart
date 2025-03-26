import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/utilities/url_launcher_helpers.dart';
// import 'package:right_2_stay/utilities/url_launcher_helpers.dart';

class PrivateSecureCard extends StatelessWidget {
  const PrivateSecureCard({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.all(screenWidth * 0.005), // Outer padding
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color.fromARGB(255, 219, 241, 243), // Background color
          borderRadius: BorderRadius.circular(12.0), // Rounded corners
          border: Border.all(color: Colors.blue.shade100), // Light border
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
                  Icons.lock_outline,
                  size: 32,
                  color: Colors.blue,
                ), // Left Icon (Lock)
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
                              Icons.lock,
                              size: 18,
                              color: Colors.black87,
                            ), // Small lock emoji
                          ),
                        ),
                        TextSpan(text: localizations.private_secure_content_1),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12), // Space between title and description
            // Description
            Text(
              localizations.private_secure_content_2,
              style: TextStyle(fontSize: 16, color: Colors.black87),
              softWrap: true, // Ensures text wraps properly
            ),
            SizedBox(height: 16), // Space before the link
            // Tappable Text Link
            Center(
              child: GestureDetector(
                onTap: () async {
                  await launchPrivacyWebsite(context);
                },
                child: Text(
                  localizations.private_secure_content_3,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
            // Space before button
          ],
        ),
      ),
    );
  }

  Future<void> launchPrivacyWebsite(BuildContext context) async {
    final localizations = AppLocalizations.of(context)!;

    await UrlLauncherHelper.tryLaunchAction(
      () => UrlLauncherHelper.launchWebsite('https://allytechllc.com/privacy'),
      context,
      localizations.label_could_not_launch_website,
    );
  }
}
