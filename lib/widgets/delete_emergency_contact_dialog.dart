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
    // final double screenWidth = MediaQuery.of(context).size.width;
    return AlertDialog(
      title: Text(
        localizations.label_delete_contact,
        style: Theme.of(context).textTheme.titleMedium,
        textAlign: TextAlign.center,
        maxLines: null,
        overflow: TextOverflow.visible,
        softWrap: true,
      ),
      content: Text(
        localizations.label_delete_contact_message,
        style: Theme.of(context).textTheme.labelMedium,
        textAlign: TextAlign.center,
        maxLines: null,
        overflow: TextOverflow.visible,
        softWrap: true,
      ),
      actionsAlignment: MainAxisAlignment.center,
      actionsPadding: const EdgeInsets.only(bottom: 16.0),
      actions: [
        // Delete Button
        SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.onError,
                padding: EdgeInsets.all(8.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              onPressed: () async {
                await EmergencyContactsService().deleteContact(contact.uuid);
                Navigator.of(context).pop(); // Close the dialog
                onDeleteSuccess(); // Refresh list or notify parent
              },
              child: Text(
                localizations.label_delete,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Theme.of(context).colorScheme.surface,
                ),
                textAlign: TextAlign.center,
                maxLines: null,
                overflow: TextOverflow.visible,
                softWrap: true,
              ),
            ),
          ),
        ),

        // Cancel Button
        SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.onPrimaryFixedVariant,
                padding: EdgeInsets.all(8.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              onPressed: () {
                Navigator.of(context).pop(); // Dismiss dialog
              },
              child: Text(
                localizations.label_cancel,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Theme.of(context).colorScheme.surface,
                ),
                textAlign: TextAlign.center,
                maxLines: null,
                overflow: TextOverflow.visible,
                softWrap: true,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
