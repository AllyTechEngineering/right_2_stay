import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:permission_handler/permission_handler.dart';

class KnowYourRightsCard extends StatelessWidget {
  const KnowYourRightsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    double iconSize = screenWidth * 0.055;
    iconSize = iconSize.clamp(18.0, 26.0);
    return Padding(
      padding: EdgeInsets.all(screenWidth * 0.005), // Outer padding
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xFFF4ECF8), // Background color
          borderRadius: BorderRadius.circular(8.0), // Rounded corners
          border: Border.all(color: Color(0xFFF4ECF8)), // Light purple border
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
                  Icons.balance,
                  size: iconSize * 1.5,
                  color: Colors.purple,
                ), // Left Icon (Scales of Justice)
                SizedBox(width: 8), // Space between icon and text
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: Theme.of(context).textTheme.titleMedium,
                      children: [
                        //Know Your Rights
                        TextSpan(text: localizations.kyr_card_content_1),
                        //- Even Without Internet
                        TextSpan(
                          text: localizations.kyr_card_content_1a,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: screenHeight * 0.01,
            ), // Space between title and description
            // Description
            Text(
              //Access clear legal information anytime so you know exactly what to do if questioned by authorities.
              localizations.kyr_card_content_2,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
              softWrap: true,
              maxLines: 4,
              overflow: TextOverflow.ellipsis, // Ensures text wraps properly
            ),
            SizedBox(height: screenHeight * 0.01), // Space before button
            // Full-Width Button
            SizedBox(
              width: double.infinity, // Full width
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton.icon(
                  onPressed: () {
                    showDialog<AlertDialog>(
                      context: context,
                      builder:
                          (context) => AlertDialog(
                            //Know Your Rights Card
                            title: Text(
                              localizations.label_kyr_card,
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                            content: Image.asset(
                              'assets/images/kyr_card.jpg',
                              fit: BoxFit.contain,
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text(
                                  //Close
                                  localizations.label_close_dialog,
                                  style: Theme.of(context).textTheme.titleSmall,
                                ),
                              ),
                              TextButton(
                                onPressed: () => saveImageToGallery(context),
                                child: Text(
                                  //Save to Photo Gallery
                                  localizations.label_save_gallery,
                                  style: Theme.of(context).textTheme.titleSmall,
                                ),
                              ),
                            ],
                          ),
                    );
                  },
                  icon: Icon(
                    Icons.file_download,
                    color: Colors.white,
                    size: iconSize,
                  ), // Left icon
                  label: Text(
                    //Download a Printable Rights Card
                    localizations.kyr_card_content_3,
                    style: Theme.of(
                      context,
                    ).textTheme.titleSmall?.copyWith(color: Colors.white),
                    softWrap: true,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple, // Button color
                    padding: EdgeInsets.all(8.0), // Padding
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        8.0,
                      ), // Rounded corners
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

  Future<void> saveImageToGallery(BuildContext context) async {
    final localizations = AppLocalizations.of(context)!;
    final status = await Permission.photos.request();
    final double screenWidth = MediaQuery.of(context).size.width;
    double iconSize = screenWidth * 0.055;
    iconSize = iconSize.clamp(18.0, 26.0);

    if (status.isGranted) {
      final ByteData imageData = await rootBundle.load(
        'assets/images/kyr_card.jpg',
      );
      final Uint8List bytes = imageData.buffer.asUint8List();

      final result = await ImageGallerySaver.saveImage(
        bytes,
        quality: 100,
        name: localizations.label_kyr_card, //Know Your Rights Card
      );

      if (result is Map && result['isSuccess'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              localizations.label_save_gallery,
              style: Theme.of(
                context,
              ).textTheme.titleSmall?.copyWith(color: Colors.white),
            ),
          ), //Save to Photo Gallery
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              localizations.label_image_not_saved,
              style: Theme.of(
                context,
              ).textTheme.titleSmall?.copyWith(color: Colors.white),
            ),
          ), //Failed to save image
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            localizations.label_permission_denied,
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(color: Colors.white),
          ),
        ), //Permission denied to access gallery.
      );
    }
  }
}
