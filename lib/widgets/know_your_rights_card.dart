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
    return Padding(
      padding: EdgeInsets.all(screenWidth * 0.005), // Outer padding
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xFFF4ECF8), // Background color
          borderRadius: BorderRadius.circular(12.0), // Rounded corners
          border: Border.all(color: Color(0xFFF4ECF8)), // Light purple border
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
                  Icons.balance,
                  size: 32,
                  color: Colors.purple,
                ), // Left Icon (Scales of Justice)
                SizedBox(width: 8), // Space between icon and text
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: Theme.of(context).textTheme.displayMedium,
                      children: [
                        TextSpan(text: localizations.kyr_card_content_1),
                        TextSpan(
                          text: localizations.kyr_card_content_1a,
                          style: Theme.of(context).textTheme.displayMedium,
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
              localizations.kyr_card_content_2,
              style: Theme.of(context).textTheme.displaySmall,
              softWrap: true, // Ensures text wraps properly
            ),
            SizedBox(height: 16), // Space before button
            // Full-Width Button
            SizedBox(
              width: double.infinity, // Full width
              child: ElevatedButton.icon(
                onPressed: () {
                  showDialog<AlertDialog>(
                    context: context,
                    builder:
                        (context) => AlertDialog(
                          title:  Text(localizations.label_kyr_card),
                          content: Image.asset(
                            'assets/images/kyr_card.jpg',
                            fit: BoxFit.contain,
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child:  Text(localizations.label_close_dialog),
                            ),
                            TextButton(
                              onPressed: () => saveImageToGallery(context),
                              child:  Text(localizations.label_save_gallery),
                            ),
                          ],
                        ),
                  );
                },
                icon: Icon(
                  Icons.file_download,
                  color: Colors.white,
                ), // Left icon
                label: Text(
                  localizations.kyr_card_content_3,
                  style: Theme.of(context).textTheme.labelSmall,
                  softWrap: true,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple, // Button color
                  padding: EdgeInsets.symmetric(vertical: 7), // Padding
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
    debugPrint('Permission status: $status');

    if (status.isGranted) {
      final ByteData imageData = await rootBundle.load(
        'assets/images/kyr_card.jpg',
      );
      final Uint8List bytes = imageData.buffer.asUint8List();

      final result = await ImageGallerySaver.saveImage(
        bytes,
        quality: 100,
        name: localizations.label_kyr_card,
      );

      if (result is Map && result['isSuccess'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
           SnackBar(content: Text(localizations.label_save_gallery)),
        );
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar( SnackBar(content: Text(localizations.label_image_not_saved)));
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
         SnackBar(content: Text(localizations.label_permission_denied)),
      );
    }
  }
}
