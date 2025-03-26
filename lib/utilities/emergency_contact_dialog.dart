import 'package:flutter/material.dart';
import 'package:right_2_stay/models/emergency_contacts_model.dart';

import 'package:url_launcher/url_launcher.dart';

class EmergencyContactDialog extends StatefulWidget {
  final List<EmergencyContactsModel> contacts;

  const EmergencyContactDialog({super.key, required this.contacts});

  @override
  State<EmergencyContactDialog> createState() => _EmergencyContactDialogState();
}

class _EmergencyContactDialogState extends State<EmergencyContactDialog> {
  final Set<String> sentTo = {};

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(
        "Send Emergency Messages",
        style: TextStyle(color: Colors.black, fontSize: 14.0),
      ),
      content: SizedBox(
        height: 400,
        width: double.maxFinite,
        child: ListView.builder(
          itemCount: widget.contacts.length,
          itemBuilder: (context, index) {
            final contact = widget.contacts[index];
            final wasSent = sentTo.contains(contact.mobilePhoneNumber);

            return ListTile(
              isThreeLine: true,
              title: Text(
                'Name: ${contact.firstName} ${contact.lastName}\nPhone: ${contact.mobilePhoneNumber}\nMessage: ${contact.emergencyMessage}',
                style: TextStyle(color: Colors.black, fontSize: 10.0),
                textAlign: TextAlign.left,
              ),
              subtitle: Text(
                wasSent ? "Message sent" : "Tap to send message",
                style: TextStyle(color: Colors.black, fontSize: 10.0),
                textAlign: TextAlign.left,
              ),
              trailing:
                  wasSent
                      ? const Icon(Icons.check_circle, color: Colors.green)
                      : const Icon(Icons.sms_outlined),
              tileColor: wasSent ? Colors.green.shade50 : null,
              onTap: () async {
                final message = Uri.encodeComponent(contact.emergencyMessage);
                final uri = Uri.parse(
                  'sms:${contact.mobilePhoneNumber}?body=$message',
                );

                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri);
                  setState(() => sentTo.add(contact.mobilePhoneNumber));
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Could not send to ${contact.mobilePhoneNumber}',
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                  );
                }
              },
            );
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Done"),
        ),
      ],
    );
  }
}
