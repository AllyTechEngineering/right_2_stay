// ignore_for_file: avoid_string_literals_inside_widget
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/utilities/url_launcher_helpers.dart';

class LiveSupportCard extends StatelessWidget {
  const LiveSupportCard({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    double iconSize = screenWidth * 0.055;
    iconSize = iconSize.clamp(18.0, 26.0);
    final sizeBoxHeight = screenHeight * 0.01;
    final sizedBoxWidth = screenWidth * 0.01;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        screenWidth * 0.02, // left
        screenHeight * 0.02, // top
        screenWidth * 0.02, // right
        MediaQuery.of(context).viewInsets.bottom +
            16.0, // dynamic bottom padding
      ), // Outer padding
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color:
              Theme.of(context).colorScheme.surface, // Light green background
          borderRadius: BorderRadius.circular(8.0), // Rounded corners
          border: Border.all(
            color: Theme.of(context).colorScheme.onSurface,
            width: 1.0,
          ), // Light green border
        ),
        padding: EdgeInsets.all(8.0), // Inner padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Title Row with Icon and Text
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Icon(
                  Icons.headset_mic,
                  size: iconSize * 1.5,
                  color: Theme.of(context).colorScheme.onPrimaryFixedVariant,
                ), // Left Icon (Headset)
                Icon(
                  Icons.call,
                  size: iconSize,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                SizedBox(width: sizedBoxWidth), // Space between icons
                Flexible(
                  child: Text(
                    localizations.live_support_content_1,
                    style: Theme.of(context).textTheme.titleMedium,
                    softWrap: true, // Ensures text wraps properly
                    maxLines: 3, // Limit to 2 lines
                    overflow: TextOverflow.ellipsis, // Ellipsis for overflow
                    textAlign: TextAlign.start,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: sizeBoxHeight,
            ), // Space between title and description
            // Description
            Text(
              //Connect with legal experts at CIAM for emergency immigration support.
              localizations.live_support_content_2,
              style: Theme.of(context).textTheme.bodySmall,
              softWrap: true, // Ensures text wraps properly
              maxLines: 3, // Limit to 2 lines
              overflow: TextOverflow.ellipsis, // Ellipsis for overflow
              textAlign: TextAlign.center, // Ensures text wraps properly
            ),
            SizedBox(height: sizeBoxHeight), // Space before button
            // Full-Width Button
            SizedBox(
              width: double.infinity, // Full width
              //1-800-288-6763
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
                  //Could not launch phone
                  onPressed: () async {
                    UrlLauncherHelper.launchPhone('+1-800-288-6763', context);
                  },
                  style: ElevatedButton.styleFrom(
                    textStyle: Theme.of(context).textTheme.labelSmall,
                    backgroundColor:
                        Theme.of(
                          context,
                        ).colorScheme.onPrimaryFixedVariant, // Button color
                    padding: EdgeInsets.all(8.0), // Padding
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        8.0,
                      ), // Rounded corners
                    ),
                  ),
                  child: Text(
                    //Call For Immediate Help
                    localizations.live_support_content_3,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Theme.of(context).colorScheme.surface,
                    ),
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
