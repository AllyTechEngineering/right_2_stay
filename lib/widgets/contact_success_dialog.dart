import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ContactSuccessDialog extends StatefulWidget {
  final String title;
  final String message;

  const ContactSuccessDialog({
    super.key,
    required this.title,
    required this.message,
  });

  @override
  State<ContactSuccessDialog> createState() => _ContactSuccessDialogState();
}

class _ContactSuccessDialogState extends State<ContactSuccessDialog> {
  @override
  Widget build(BuildContext context) {
    // ignore: unused_local_variable
    final localizations = AppLocalizations.of(context)!;
    // final double screenWidth = MediaQuery.of(context).size.width;
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
      contentPadding: const EdgeInsets.all(24.0),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle, color: Colors.green, size: 48.0),
          const SizedBox(height: 16.0),
          Text(
            widget.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 20.0,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 8.0),
          Text(
            widget.message,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 14.0, color: Colors.black87),
          ),
          const SizedBox(height: 24.0),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/contacts',
                (route) => route.isFirst,
              );
            },
            icon: const Icon(Icons.add),
            label: Text(localizations.add_emergency_contact_add_another),
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.all(8.0),
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
            ),
          ),
          const SizedBox(height: 12.0),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/viewContacts',
                (route) => route.isFirst,
              );
            },
            icon: const Icon(Icons.contact_page),
            label: Text(localizations.add_emergency_contact_review_contacts),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 48.0),
            ),
          ),
          const SizedBox(height: 12.0),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/',
                (route) => route.isFirst,
              );
            },
            icon: const Icon(Icons.home),
            label: Text(localizations.edit_emergency_contact_return_home),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(double.infinity, 48.0),
            ),
          ),
        ],
      ),
    );
  }
}
