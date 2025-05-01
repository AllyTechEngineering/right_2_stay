import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/utilities/constants.dart';
import 'package:share_plus/share_plus.dart';
import 'dart:io' show Platform;

class CallToActionButtons extends StatelessWidget {
  const CallToActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final storeUrl =
        Platform.isAndroid
            ? Constants.kPlayStoreUrlEn
            : Constants.kAppStoreUrlEn;
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    final sizeBoxHeight = screenHeight * 0.01;
    // final sizedBoxWidth = screenWidth * 0.01;
    double iconSize = screenWidth * 0.055;
    iconSize = iconSize.clamp(18.0, 26.0);
    return Padding(
      padding: EdgeInsets.all(screenWidth * 0.005), // Outer padding
      child: Column(
        children: [
          // Primary "Get Started Now" Button
          SizedBox(
            width: double.infinity, // Full width
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).pushReplacementNamed(
                  '/getStarted',
                ); // Navigate to Get Started
              },
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    Theme.of(
                      context,
                    ).colorScheme.onPrimaryFixedVariant, // Button color
                padding: EdgeInsets.all(8.0), // Padding
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  side: BorderSide(
                    color: Theme.of(context).colorScheme.surface,
                    width: 2.0,
                  ), // Light border
                  // Rounded corners
                ),
              ),
              child: Text(
                //Get Started Now
                localizations.call_to_action_content_1,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Theme.of(context).colorScheme.surface,
                ),
                textAlign: TextAlign.center,
                maxLines: 3,
                softWrap: true,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          SizedBox(height: sizeBoxHeight * 1.5), // Space between buttons
          // Secondary "Share This App" Button (Outlined)
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                SharePlus.instance.share(
                  ShareParams(
                    text: localizations.share_app_msg(storeUrl),
                    subject: localizations.share_app_title,
                  ),
                );
              },
              icon: Icon(
                Icons.share,
                color: Theme.of(context).colorScheme.primary,
                size: iconSize,
              ), // Left icon
              label: Text(
                //Help Someone Stay Safe - Share this App
                localizations.call_to_action_content_2,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: Theme.of(context).colorScheme.primary, // Text color
                ),
                textAlign: TextAlign.center,
                maxLines: 3,
                softWrap: true,
                overflow: TextOverflow.ellipsis,
              ),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.all(8.0), // Padding
                side: BorderSide(
                  color: Theme.of(context).colorScheme.onSurface,
                  width: 1.0,
                ), // Border color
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
