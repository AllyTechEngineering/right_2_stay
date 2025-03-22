import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/utilities/url_launcher_helpers.dart';

class ConsularOfficeCard extends StatelessWidget {
  const ConsularOfficeCard({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.all(screenWidth * 0.005), // Outer padding
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white, // Background color
          borderRadius: BorderRadius.circular(12.0), // Rounded corners
          border: Border.all(color: Colors.blue.shade100), // Light border
        ),
        padding: EdgeInsets.all(12.0), // Inner padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row with Icon and Title
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.business, size: 40, color: Colors.blue), // Left Icon
                SizedBox(width: 10), // Spacing
                Expanded(
                  // Ensures text wraps inside Row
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
                              Icons.push_pin,
                              color: Colors.red,
                              size: 18,
                            ),
                          ),
                        ),
                        TextSpan(
                          text:
                              localizations
                                  .mrts_home_screen_consular_1, // Title text from ARB
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12), // Space between title and description
            // Description Text
            Text(
              localizations.mrts_home_screen_consular_2,
              style: TextStyle(fontSize: 16, color: Colors.black),
              softWrap: true, // Ensures text wraps properly
            ),
            SizedBox(height: 16), // Space between text and button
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
                    'Could not launch website',
                  ); // Navigate to EmergenciesScreen
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 9, 101, 175), // Button color
                  padding: EdgeInsets.symmetric(vertical: 7), // Padding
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
                      Icon(Icons.location_on, color: Colors.white), // Left icon
                      Flexible(
                        child: Text(
                          localizations.mrts_home_screen_consular_3,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                          softWrap: true, // Ensures text wraps properly
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Icon(
                        Icons.open_in_new,
                        color: Colors.white,
                      ), // Right icon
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
