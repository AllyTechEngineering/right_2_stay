import 'package:flutter/material.dart';
import 'package:right_2_stay/models/emergency_contacts_model.dart';
import 'package:right_2_stay/screens_utilities.dart';
import 'package:right_2_stay/utilities/emergency_contacts_services.dart';

class DeleteEmergencyContactDialog extends StatelessWidget {
  final EmergencyContactsModel contact;
  final VoidCallback onDeleteSuccess;

  const DeleteEmergencyContactDialog({
    super.key,
    required this.contact,
    required this.onDeleteSuccess,
  });

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    return AlertDialog(
      title: const Text(
        'Delete Contact',
        style: TextStyle(
          fontFamily: 'Open Sans',
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
        textAlign: TextAlign.center,
      ),
      content: const Text(
        'Are you sure you want to remove this contact? This action cannot be undone.',
        style: TextStyle(
          fontFamily: 'Open Sans',
          fontSize: 14,
          color: Colors.black54,
        ),
        textAlign: TextAlign.center,
      ),
      actionsAlignment: MainAxisAlignment.center,
      actionsPadding: const EdgeInsets.only(bottom: 16.0),
      actions: [
        // Delete Button
        SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () async {
                await EmergencyContactsService().deleteContact(contact.uuid);
                Navigator.of(context).pop(); // Close the dialog
                onDeleteSuccess(); // Refresh list or notify parent
              },
              child: const Text(
                'Delete',
                style: TextStyle(
                  fontFamily: 'Open Sans',
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),

        // Cancel Button
        SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                Navigator.of(context).pop(); // Dismiss dialog
              },
              child: const Text(
                'Cancel',
                style: TextStyle(
                  fontFamily: 'Open Sans',
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
