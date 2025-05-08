import 'package:flutter/material.dart';
import 'package:http/http.dart' as http show head;
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'custom_error.dart';

class UrlLauncherHelper {
  /// Executes an asynchronous launch action with error handling.
  // static Future<void> tryLaunchAction(
  //   Future<void> Function() action,
  //   BuildContext context,
  //   String errorMessage,
  // ) async {
  //   final messenger = ScaffoldMessenger.of(context);
  //   try {
  //     await action();
  //   } catch (e) {
  //     debugPrint(e.toString());
  //     messenger.showSnackBar(SnackBar(content: Text(errorMessage)));
  //   }
  // }

  /// Launches a website URL with graceful error handling.
  static Future<void> launchWebsite(String url, BuildContext context) async {
    final localizations = AppLocalizations.of(context)!;
    final Uri uri = Uri.parse(url);
    // debugPrint('Attempting to launch URL: $url');

    try {
      final response =
          Uri.base.scheme == 'https' || uri.scheme == 'https'
              ? await http.head(uri)
              : null;
      // if (response != null) {
      //   debugPrint('HEAD request response: ${response.statusCode}');
      // }
      if (response != null && response.statusCode != 200) {
        // debugPrint('HEAD request failed: ${response.statusCode}');
        CustomError.show(
          context,
          'HTTP ${response.statusCode}: $url',
          userMessage: localizations.error_website_unavailable,
        );
        return;
      }
    } catch (e) {
      debugPrint('HEAD request failed: $e');
      CustomError.show(
        context,
        e,
        userMessage: localizations.error_website_unavailable,
      );
      return;
    }

    if (await canLaunchUrl(uri)) {
      // debugPrint('Launching URL: $url');
      try {
        await launchUrl(uri);
      } catch (e) {
        CustomError.show(
          context,
          e,
          userMessage: localizations.error_website_unavailable,
        );
      }
    } else {
      CustomError.show(
        context,
        '${localizations.error_website_unavailable} $url',
        userMessage: localizations.error_website_unavailable,
      );
    }
  }

  /// Launches the default email client with a mailto link.
  static Future<void> launchEmail(String email, BuildContext context) async {
    final localizations = AppLocalizations.of(context)!;

    // Validate email format before attempting to launch
    if (!_isValidEmail(email)) {
      CustomError.show(
        context,
        '${localizations.error_email_invalid} $email',
        userMessage: localizations.error_email_invalid,
      );
      return;
    }

    final Uri emailUri = Uri(scheme: 'mailto', path: email);
    if (await canLaunchUrl(emailUri)) {
      try {
        await launchUrl(emailUri);
      } catch (e) {
        CustomError.show(
          context,
          e,
          userMessage: localizations.error_email_unavailable,
        );
      }
    } else {
      CustomError.show(
        context,
        '${localizations.error_email_invalid} $email',
        userMessage: localizations.error_email_unavailable,
      );
    }
  }

  /// Validates a basic email address format using RegExp.
  static bool _isValidEmail(String email) {
    try {
      final emailRegex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');
      return emailRegex.hasMatch(email);
    } catch (e) {
      debugPrint('Email validation error: $e');
      return false;
    }
  }

  /// Launches the phone dialer with the given phone number.
  static Future<void> launchPhone(
    String phoneNumber,
    BuildContext context,
  ) async {
    final localizations = AppLocalizations.of(context)!;
    debugPrint('(1) Unsanitized phone: $phoneNumber');
    final normalized = _sanitizeUsPhoneNumber(phoneNumber);
    debugPrint('(2) Sanitized phone: $normalized');
    if (normalized == null) {
      debugPrint('(3) in if statement: $normalized');
      CustomError.show(
        context,
        '${localizations.error_phone_number_invalid} $phoneNumber',
        userMessage: localizations.error_phone_number_invalid,
      );
      return;
    }

    final Uri telUri = Uri(scheme: 'tel', path: normalized);
    debugPrint('(4) Attempting to launch phone: $telUri');
    if (await canLaunchUrl(telUri)) {
      debugPrint('(5) Launching phone: $telUri');
      try {
        await launchUrl(telUri);
      } catch (e) {
        debugPrint('(6) Error launching phone: $e');
        CustomError.show(
          context,
          e,
          userMessage: localizations.error_phone_unavailable,
        );
      }
    } 
    else {
      CustomError.show(
        context,
        '${localizations.error_phone_number_invalid} $normalized',
        userMessage: localizations.error_phone_unavailable,
      );
    }
  }

  /// Normalizes and validates a U.S. phone number.
  static String? _sanitizeUsPhoneNumber(String phoneNumber) {
    try {
      // Strip out non-numeric characters
      final sanitized = phoneNumber.replaceAll(RegExp(r'[^\d+]'), '');
      // debugPrint('(1) in _sanitizeUsPhoneNumber: $sanitized');
      // Normalize
      String normalized = sanitized;
      if (sanitized.startsWith('1') && sanitized.length == 11) {
        normalized = '+$sanitized';
        // debugPrint(' (2) in if statement starts with 1 and len is 11: $normalized');
      } else if (sanitized.length == 10) {
        normalized = '+1$sanitized';
        // debugPrint(
        //   '(3) in else part of if statement starts with 1 and len is 11: $normalized',
        // );
      }

      // Validate
      final validUsNumberPattern = RegExp(r'^\+1\d{10}$');
      // debugPrint('(4) in validUsNumberPattern: $validUsNumberPattern');
      if (!validUsNumberPattern.hasMatch(normalized)) {
        // debugPrint(
        //   '(5) normalized: $normalized, validUsNumberPattern: $validUsNumberPattern',
        // );
        return null;
      }
      // debugPrint('(6) in _sanitizeUsPhoneNumber before return: $normalized');
      return normalized;
    } catch (e) {
      // debugPrint('(7) Phone number sanitization error: $e');
      return null;
    }
  }
}
