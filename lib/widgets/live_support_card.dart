import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/utilities/url_launcher_helpers.dart';

class LiveSupportCard extends StatelessWidget {
  const LiveSupportCard({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.all(screenWidth * 0.005), // Outer padding
      child: Container(
        width: double.infinity,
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
                      style: Theme.of(context).textTheme.titleMedium,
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
                        TextSpan(
                          //Get 24/7 Live Support
                          text: localizations.live_support_content_1,
                          style: Theme.of(context).textTheme.titleMedium,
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
              //Connect with legal experts at CIAM for emergency immigration support.
              localizations.live_support_content_2,
              style: Theme.of(context).textTheme.bodySmall,
              softWrap: true, // Ensures text wraps properly
            ),
            SizedBox(height: 8), // Space before button
            // Full-Width Button
            SizedBox(
              width: double.infinity, // Full width
              //1-800-288-6763
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
                  //Could not launch phone
                  onPressed: () async {
                    UrlLauncherHelper.tryLaunchAction(
                      () => UrlLauncherHelper.launchPhone('+1-800-288-6763'),
                      context,
                      AppLocalizations.of(
                        context,
                      )!.label_could_not_launch_phone,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    textStyle: Theme.of(context).textTheme.labelSmall,
                    backgroundColor: Color(0xFF147107), // Button color
                    padding: EdgeInsets.symmetric(vertical: 14), // Padding
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        8.0,
                      ), // Rounded corners
                    ),
                  ),
                  child: Text(
                    //Call For Immediate Help
                    localizations.live_support_content_3,
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium?.copyWith(color: Colors.white),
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
