// ignore_for_file: avoid_string_literals_inside_widget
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
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    // final double buttonSize = screenWidth * 0.30;
    double iconSize = screenWidth * 0.055;
    iconSize = iconSize.clamp(18.0, 26.0);
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
      contentPadding: const EdgeInsets.all(24.0),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.check_circle,
            color: Theme.of(context).colorScheme.onPrimaryFixedVariant,
            size: iconSize * 1.5,
          ),
          SizedBox(height: screenHeight * 0.02),
          Text(
            widget.title,
            style: Theme.of(context).textTheme.titleLarge,
            softWrap: true,
            textAlign: TextAlign.center,
            maxLines: null,
            overflow: TextOverflow.visible,
          ),
          SizedBox(height: screenHeight * 0.01),
          Text(
            widget.message,
            style: Theme.of(context).textTheme.labelLarge,
            softWrap: true,
            textAlign: TextAlign.center,
            maxLines: null,
            overflow: TextOverflow.visible,
          ),
          SizedBox(height: screenHeight * 0.02),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/addContacts',
                  (route) => route.isFirst,
                );
              },
              icon: Icon(
                Icons.add,
                size: iconSize * 1.5,
                color: Theme.of(context).colorScheme.surface,
              ),
              label: Text(
                localizations.add_emergency_contact_add_another,
                softWrap: true,
                textAlign: TextAlign.center,
                maxLines: null,
                overflow: TextOverflow.visible,
              ),
              style: ElevatedButton.styleFrom(
                iconAlignment: IconAlignment.start,
                iconSize: iconSize * 1.5,
                iconColor: Theme.of(context).colorScheme.surface,
                textStyle: Theme.of(context).textTheme.titleMedium,
                // minimumSize: const Size(double.infinity, 48.0),
                padding: EdgeInsets.all(8.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
                backgroundColor:
                    Theme.of(context).colorScheme.onPrimaryFixedVariant,
                foregroundColor: Theme.of(context).colorScheme.surface,
              ),
            ),
          ),
          const SizedBox(height: 12.0),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/viewContacts',
                  (route) => route.isFirst,
                );
              },
              icon: Icon(
                Icons.contact_page,
                size: iconSize * 1.5,
                color: Theme.of(context).colorScheme.surface,
              ),
              label: Text(
                localizations.add_emergency_contact_review_contacts,
                softWrap: true,
                textAlign: TextAlign.center,
                maxLines: null,
                overflow: TextOverflow.visible,
              ),
              style: ElevatedButton.styleFrom(
                iconAlignment: IconAlignment.start,
                iconSize: iconSize * 1.5,
                iconColor: Theme.of(context).colorScheme.surface,
                textStyle: Theme.of(context).textTheme.titleMedium,
                // minimumSize: const Size(double.infinity, 48.0),
                backgroundColor:
                    Theme.of(context).colorScheme.onPrimaryFixedVariant,
                foregroundColor: Theme.of(context).colorScheme.surface,
                padding: EdgeInsets.all(8.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12.0),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/',
                  (route) => route.isFirst,
                );
              },
              icon: Icon(
                Icons.home,
                size: iconSize * 1.5,
                color: Theme.of(context).colorScheme.surface,
              ),
              label: Text(
                localizations.edit_emergency_contact_return_home,
                softWrap: true,
                textAlign: TextAlign.center,
                maxLines: null,
                overflow: TextOverflow.visible,
              ),
              style: ElevatedButton.styleFrom(
                iconAlignment: IconAlignment.start,
                iconSize: iconSize * 1.5,
                iconColor: Theme.of(context).colorScheme.surface,
                textStyle: Theme.of(context).textTheme.titleMedium,
                // minimumSize: const Size(double.infinity, 48.0),
                backgroundColor:
                    Theme.of(context).colorScheme.onPrimaryFixedVariant,
                foregroundColor: Theme.of(context).colorScheme.surface,
                padding: EdgeInsets.all(8.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
