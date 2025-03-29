import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
class UrlLauncherHelper {
  /// Executes an asynchronous launch action with error handling.
  static Future<void> tryLaunchAction(
    Future<void> Function() action,
    BuildContext context,
    String errorMessage,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await action();
    } catch (e) {
      debugPrint(e.toString());
      messenger.showSnackBar(
        SnackBar(content: Text(errorMessage)),
      );
    }
  }

  /// Launches a website URL.
  static Future<void> launchWebsite(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw 'Could not launch $url';
    }
  }

  /// Launches the default email client with a mailto link.
  static Future<void> launchEmail(String email) async {
    debugPrint('Launching email: $email');
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: email,
    );
    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    } else {
      throw 'Could not launch email: $email';
    }
  }

  /// Launches the phone dialer with the given phone number.
  static Future<void> launchPhone(String phoneNumber) async {
    debugPrint('Launching phone: $phoneNumber');
    final Uri telUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    if (await canLaunchUrl(telUri)) {
      await launchUrl(telUri);
    } else {
      throw 'Could not launch phone: $phoneNumber';
    }
  }
}
