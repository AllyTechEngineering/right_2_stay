import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/widgets/privacy_alert_dialog.dart';
// import 'package:right_2_stay/utilities/url_launcher_helpers.dart';

class PrivateSecureCard extends StatelessWidget {
  const PrivateSecureCard({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    final sizeBoxHeight = screenHeight * 0.01;
    final sizedBoxWidth = screenWidth * 0.01;
    double iconSize = screenWidth * 0.055;
    iconSize = iconSize.clamp(18.0, 26.0);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        screenWidth * 0.02, // left
        screenHeight * 0.02, // top
        screenWidth * 0.02, // right
        MediaQuery.of(context).viewInsets.bottom +
            16.0, // dynamic bottom padding
      ),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface, // Background color
          borderRadius: BorderRadius.circular(8.0), // Rounded corners
          border: Border.all(
            color: Theme.of(context).colorScheme.onSurface,
            width: 2.0,
          ), // Light border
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
                  Icons.lock_outline,
                  size: iconSize * 1.5,
                  color: Theme.of(context).colorScheme.onPrimaryFixedVariant,
                ),
                Icon(
                  Icons.lock,
                  size: iconSize,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                SizedBox(width: sizedBoxWidth), // Space between icons
                Flexible(
                  child: Text(
                    localizations.private_secure_content_1,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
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
            Text(
              //\u2023 No personal info required—completely anonymous.\n\u2023 No tracking, no data collection—your safety comes first.\n\u2023 No government ties—MyRightToStay is completely independent.
              localizations.private_secure_content_2,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
              softWrap: true, // Ensures text wraps properly
            ),
            SizedBox(height: sizeBoxHeight), // Space before button
            Center(
              child: GestureDetector(
                onTap: () {
                  showDialog<void>(
                    context: context,
                    builder: (context) => const PrivacyAlertDialog(),
                  );
                },
                child: Text(
                  //How We Protect Your Privacy
                  localizations.private_secure_content_3,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    decoration: TextDecoration.underline,
                    decorationColor: Theme.of(context).colorScheme.onSurface,
                    decorationThickness: 5.0,
                    color: Theme.of(context).colorScheme.onSurface,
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
}
