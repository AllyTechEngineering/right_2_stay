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
          color: Color(0xFFDBF1F3), // Background color
          borderRadius: BorderRadius.circular(12.0), // Rounded corners
          border: Border.all(color: Colors.blue.shade100), // Light border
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
                  Icons.lock_outline,
                  size: 32,
                  color: Colors.blue,
                ), // Left Icon (Lock)
                SizedBox(width: 8), // Space between icon and text
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      // Title for card
                      style: Theme.of(context).textTheme.titleMedium,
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
                        TextSpan(
                          //Stay 100% Private & Secure
                          text: localizations.private_secure_content_1,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8), // Space between title and description
            // Description
            Text(
              //\u2023 No personal info required—completely anonymous.\n\u2023 No tracking, no data collection—your safety comes first.\n\u2023 No government ties—MyRightToStay is completely independent.
              localizations.private_secure_content_2,
              style: Theme.of(context).textTheme.bodySmall,
              softWrap: true, // Ensures text wraps properly
            ),
            SizedBox(height: 8), // Space before the link
            // Tappable Text Link
            Center(
              child: GestureDetector(
                onTap: () async {
                  await launchPrivacyWebsite(context);
                },
                child: Text(
                  //How We Protect Your Privacy
                  localizations.private_secure_content_3,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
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
    await UrlLauncherHelper.tryLaunchAction(
      () => UrlLauncherHelper.launchWebsite('https://allytechllc.com/privacy'),
      context,
      AppLocalizations.of(context)!.label_could_not_launch_phone,
    );
  }
}
