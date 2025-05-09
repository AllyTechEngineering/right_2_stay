// ignore_for_file: avoid_string_literals_inside_widget
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:vision_gallery_saver/vision_gallery_saver.dart';

class DocumentCaptureWidget extends StatefulWidget {
  final void Function(File?) onFileSelected;

  const DocumentCaptureWidget({super.key, required this.onFileSelected});

  @override
  State<DocumentCaptureWidget> createState() => _DocumentCaptureStateWidget();
}

class _DocumentCaptureStateWidget extends State<DocumentCaptureWidget> {
  File? _selectedFile;

  /// Request permission to save images to Photos/Gallery
  Future<void> _requestPermissions() async {
    await Permission.storage.request();
    await Permission.photos.request();
  }

  /// Takes a picture using the camera and saves it as JPG
  Future<void> _captureImage(BuildContext context) async {
    final localizations = AppLocalizations.of(context)!;
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.camera,
      preferredCameraDevice: CameraDevice.rear,
      imageQuality: 90, // Reduce size but keep quality
    );

    if (pickedFile == null) return;

    final File imageFile = File(pickedFile.path);
    final Uint8List bytes = await imageFile.readAsBytes();

    // Save to gallery
    final Map<String, dynamic> result = await VisionGallerySaver.saveImage(
      bytes,
      quality: 90,
      name: "document_${DateTime.now().millisecondsSinceEpoch}.jpg",
    );

    if (!mounted) return; // ✅ Guard against async context access

    if (result['isSuccess']) {
      setState(() {
        _selectedFile = imageFile;
      });
      widget.onFileSelected(imageFile); //localizations.label_saved_gallery
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              localizations.label_saved_gallery,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Theme.of(context).colorScheme.surface,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        );
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              localizations.label_saved_gallery_error,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: Theme.of(context).colorScheme.surface,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _requestPermissions(); // Request necessary permissions
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    //final double screenWidth = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: () => _captureImage(context),
      child: Container(
        width: double.infinity,
        height: 100,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey, width: 1.5),
          borderRadius: BorderRadius.circular(8.0),
          color: Colors.white,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.camera_alt, size: 35, color: Colors.blue.shade400),
            SizedBox(height: 8),
            Text(
              _selectedFile == null
                  ? localizations.add_emergency_contact_upload
                  : "Saved: ${_selectedFile!.path.split('/').last}",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
            ),
            SizedBox(height: 4),
            // Text(
            //   "Only JPG/PNG (Saved to Photos)",
            //   style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
            // ),
          ],
        ),
      ),
    );
  }
}

/*
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(color: Colors.blue, width: 2.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(color: Colors.blueAccent, width: 2.5),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(color: Colors.grey, width: 1.5),
            ),
*/
