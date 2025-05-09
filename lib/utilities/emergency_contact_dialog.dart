// ignore_for_file: avoid_string_literals_inside_widget
import 'package:flutter/material.dart';
import 'package:right_2_stay/models/emergency_contacts_model.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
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
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    // final double buttonSize = screenWidth * 0.30;
    double iconSize = screenWidth * 0.055;
    iconSize = iconSize.clamp(18.0, 26.0);
    return AlertDialog(
      backgroundColor: Theme.of(context).colorScheme.onTertiary,
      title: Column(
        children: [
          Text(
            localizations.send_emergency_message_title,
            style: Theme.of(context).textTheme.displaySmall,
            softWrap: true,
            textAlign: TextAlign.center,
            maxLines: null,
            overflow: TextOverflow.visible,
          ),
          const SizedBox(height: 8),
          Text(
            localizations.send_emergency_message_subtitle,
            style: Theme.of(context).textTheme.labelLarge,
            softWrap: true,
            textAlign: TextAlign.center,
            maxLines: null,
            overflow: TextOverflow.visible,
          ),
        ],
      ),
      content: Container(
        width: screenWidth * 0.9,
        height: screenHeight * 0.75,
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          // boxShadow: [
          //   BoxShadow(
          //     color: Colors.black.withAlpha(90),
          //     offset: const Offset(4, 4),
          //     blurRadius: 3,
          //   ),
          // ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListView.builder(
            itemCount: widget.contacts.length,
            itemBuilder: (context, index) {
              final contact = widget.contacts[index];
              final wasSent = sentTo.contains(contact.mobilePhoneNumber);
              return Card(
                child: ListTile(
                  isThreeLine: true,
                  title: Text(
                    '${contact.firstName} ${contact.lastName}\n${contact.mobilePhoneNumber}\n\n${contact.emergencyMessage}\n',
                    style: Theme.of(context).textTheme.labelSmall,
                    softWrap: true,
                    maxLines: null,
                    overflow: TextOverflow.visible,
                    textAlign: TextAlign.left,
                  ),
                  subtitle: Text(
                    wasSent
                        ? localizations.send_emergency_message_sent
                        : localizations.send_emergency_message_tap,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color:
                          wasSent
                              ? Theme.of(
                                context,
                              ).colorScheme.onPrimaryFixedVariant
                              : null,
                      fontWeight: wasSent ? FontWeight.bold : FontWeight.bold,
                    ),
                    softWrap: true,
                    maxLines: null,
                    overflow: TextOverflow.visible,
                    textAlign: TextAlign.left,
                  ),
                  trailing:
                      wasSent
                          ? Icon(
                            Icons.check_circle,
                            color:
                                Theme.of(
                                  context,
                                ).colorScheme.onPrimaryFixedVariant,
                          )
                          : const Icon(Icons.sms_outlined),
                  tileColor: wasSent ? Colors.green.shade50 : null,
                  onTap: () async {
                    final message = Uri.encodeComponent(
                      contact.emergencyMessage,
                    );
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
                            '${localizations.send_emergency_message_error} ${contact.mobilePhoneNumber}',
                            style: Theme.of(context).textTheme.labelSmall,
                            softWrap: true,
                            maxLines: null,
                            overflow: TextOverflow.visible,
                            textAlign: TextAlign.left,
                          ),
                        ),
                      );
                    }
                  },
                ),
              );
            },
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            localizations.label_close_dialog,
            style: Theme.of(context).textTheme.displaySmall,
            softWrap: true,
            maxLines: null,
            overflow: TextOverflow.visible,
            textAlign: TextAlign.left,
          ),
        ),
      ],
    );
  }
}
