// ignore_for_file: avoid_string_literals_inside_widget
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:vision_gallery_saver/vision_gallery_saver.dart';

class KnowYourRightsCard extends StatelessWidget {
  const KnowYourRightsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    final sizeBoxHeight = screenHeight * 0.01;
    double iconSize = screenWidth * 0.055;
    iconSize = iconSize.clamp(18.0, 26.0);
    return Padding(
      padding: EdgeInsets.all(screenWidth * 0.005), // Outer padding
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color:  Theme.of(context).colorScheme.primaryContainer, // Background color
          borderRadius: BorderRadius.circular(8.0), // Rounded corners
          border: Border.all(
            color: Theme.of(context).colorScheme.onSurface,
            width: 1.0,
          ), // Light purple border
        ),
        padding: EdgeInsets.all(8.0), // Inner padding
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Title Row with Icon and Text
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Icon(
                  Icons.balance,
                  size: iconSize * 1.5,
                  color: Colors.purple,
                ), // Left Icon (Scales of Justice)
                SizedBox(width: 8), // Space between icon and text
                Flexible(
                  child: Text(
                    '${localizations.kyr_card_content_1} ${localizations.kyr_card_content_1a}',
                    style: Theme.of(context).textTheme.titleMedium,
                    textAlign: TextAlign.start,
                    maxLines: 3,
                    softWrap: true,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: sizeBoxHeight,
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
            SizedBox(height: sizeBoxHeight), // Space before button
            // Full-Width Button
            SizedBox(
              width: double.infinity, // Full width
              child: ElevatedButton.icon(
                onPressed: () {
                  showDialog<AlertDialog>(
                    context: context,
                    builder:
                        (context) => AlertDialog(
                          //Know Your Rights Card
                          alignment: Alignment.center,
                          title: Center(
                            child: Text(
                              localizations.label_kyr_card,
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                          ),
                          content: Image.asset(
                            'assets/images/kyr_card.jpg',
                            fit: BoxFit.contain,
                          ),
                          actions: [
                            Center(
                              child: TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text(
                                  //Close
                                  localizations.label_close_dialog,
                                  style: Theme.of(context).textTheme.titleSmall,
                                ),
                              ),
                            ),
                            Center(
                              child: TextButton(
                                onPressed: () => saveImageToGallery(context),
                                child: Text(
                                  //Save to Photo Gallery
                                  localizations.label_save_gallery,
                                  style: Theme.of(context).textTheme.titleSmall,
                                ),
                              ),
                            ),
                          ],
                        ),
                  );
                },
                icon: Icon(
                  Icons.file_download,
                  color: Theme.of(context).colorScheme.surface,
                  size: iconSize,
                ), // Left icon
                label: Text(
                  //Download a Printable Rights Card
                  localizations.kyr_card_content_3,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Theme.of(context).colorScheme.surface,
                  ),
                  softWrap: true,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                ),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.all(8.0), // Padding
                  backgroundColor: Colors.purple, // Button color
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0), // Rounded corners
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

      final result = await VisionGallerySaver.saveImage(
        bytes,
        quality: 100,
        name: localizations.label_kyr_card, //Know Your Rights Card
      );

      if (result['isSuccess'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              localizations.label_saved_gallery,
              style: Theme.of(
                context,
              ).textTheme.titleSmall?.copyWith(color: Theme.of(context).colorScheme.surface,),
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
              ).textTheme.titleSmall?.copyWith(color: Theme.of(context).colorScheme.surface,),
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
            ).textTheme.titleSmall?.copyWith(color: Theme.of(context).colorScheme.surface,),
          ),
        ), //Permission denied to access gallery.
      );
    }
  }
}
