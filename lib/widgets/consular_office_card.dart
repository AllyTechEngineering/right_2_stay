import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/utilities/url_launcher_helpers.dart';

class ConsularOfficeCard extends StatelessWidget {
  const ConsularOfficeCard({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    double iconSize = screenWidth * 0.055;
    iconSize = iconSize.clamp(18.0, 26.0);
    return Padding(
      padding: EdgeInsets.all(screenWidth * 0.005), // Outer padding
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xFFF0FDF4), // Background color
          borderRadius: BorderRadius.circular(8.0), // Rounded corners
          border: Border.all(color: Color(0xFFEDF2F4)), // Light border
        ),
        padding: EdgeInsets.all(8.0), // Inner padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row with Icon and Title
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.apartment,
                  size: iconSize * 1.5,
                  color: Color(0xFF147107),
                ), // Left Icon
                SizedBox(width: 10), // Spacing
                Expanded(
                  // Ensures text wraps inside Row
                  child: RichText(
                    text: TextSpan(
                      style: Theme.of(context).textTheme.titleMedium,
                      children: [
                        WidgetSpan(
                          child: Padding(
                            padding: EdgeInsets.only(right: 5),
                            child: Icon(
                              Icons.push_pin,
                              color: Colors.red,
                              size: iconSize,
                            ),
                          ),
                        ),
                        TextSpan(
                          text:
                              //Contact Your Consular Office - Why It's Important
                              localizations.mrts_home_screen_consular_1,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10), // Space between title and description
            // Description Text
            Text(
              //If detained, you have the right to contact your consular office. They can provide legal support, notify your family, and advocate for fair treatment. Your consulate may help prevent deportation, ensure proper legal procedures, and connect you with an attorney.
              localizations.mrts_home_screen_consular_2,
              style: Theme.of(context).textTheme.bodySmall,
              softWrap: true, // Ensures text wraps properly
            ),
            SizedBox(height: 10), // Space between text and button
            // Full-Width Button
            SizedBox(
              width: double.infinity, // Makes the button full width
              child: ElevatedButton(
                onPressed: () async {
                  await UrlLauncherHelper.tryLaunchAction(
                    () => UrlLauncherHelper.launchWebsite(
                      localizations.mrts_home_screen_consular_url,
                    ),
                    context,
                    localizations.label_could_not_launch_website,
                  ); // Navigate to EmergenciesScreen
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF147107), // Button color
                  padding: EdgeInsets.all(8.0), // Padding
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0), // Rounded corners
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment
                            .spaceBetween, // Spreads elements evenly
                    children: [
                      Icon(
                        Icons.location_on,
                        color: Colors.white,
                        size: iconSize,
                      ), // Left icon
                      Expanded(
                        child: Text(
                          //Find My Nearest Consulate
                          localizations.mrts_home_screen_consular_3,
                          style: Theme.of(
                            context,
                          ).textTheme.titleSmall?.copyWith(color: Colors.white),
                          softWrap: true, // Ensures text wraps properly
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Icon(
                        Icons.open_in_new,
                        color: Colors.white,
                        size: iconSize,
                      ),
                    ],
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
