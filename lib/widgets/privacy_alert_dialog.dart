import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class PrivacyAlertDialog extends StatelessWidget {
  const PrivacyAlertDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    return AlertDialog(
      backgroundColor: Theme.of(context).colorScheme.tertiaryFixed,
      title: Text(
        localizations.privacy_statement_title,
        style: Theme.of(context).textTheme.titleLarge,
      ),
      content: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          screenWidth * 0.02, // left
          screenHeight * 0.02, // top
          screenWidth * 0.02, // right
          MediaQuery.of(context).viewInsets.bottom +
              16.0, // dynamic bottom padding
        ),
        child: Text(
          localizations.privacy_statement_content,
          style: Theme.of(context).textTheme.labelLarge,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            localizations.label_close_dialog,
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
      ],
    );
  }
}
