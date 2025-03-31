// lib/utilities/custom_error.dart
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CustomError {
  static void show(BuildContext context, Object error) {
    final localizations = AppLocalizations.of(context)!;

    final String message = '${localizations.error_generic}\n$error';

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );

    // Optional: Log or send error to remote logging service
    debugPrint('Error: $error');
  }
}
