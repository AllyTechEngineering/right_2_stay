import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/models/service_provider_contact_info.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';
import 'package:url_launcher/url_launcher.dart';

/// Helper method to execute an asynchronous launch action with error handling.
Future<void> tryLaunchAction(
  Future<void> Function() action,
  BuildContext context,
  String errorMessage,
) async {
  final messenger = ScaffoldMessenger.of(context);
  try {
    await action();
  } catch (e) {
    debugPrint(e.toString());
    messenger.showSnackBar(SnackBar(content: Text(errorMessage)));
  }
}

// Helper function to launch a website.
Future<void> launchWebsite(String url) async {
  final Uri uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri);
  } else {
    throw 'Could not launch $url';
  }
}

// Helper function to launch an email.
Future<void> launchEmail(String email) async {
  final Uri emailUri = Uri(scheme: 'mailto', path: email);
  if (await canLaunchUrl(emailUri)) {
    await launchUrl(emailUri);
  } else {
    throw 'Could not launch email: $email';
  }
}

// Helper function to launch a phone dialer.
Future<void> launchPhone(String phoneNumber) async {
  final Uri telUri = Uri(scheme: 'tel', path: phoneNumber);
  if (await canLaunchUrl(telUri)) {
    await launchUrl(telUri);
  } else {
    throw 'Could not launch phone: $phoneNumber';
  }
}

class ServiceProviderDetailScreen extends StatelessWidget {
  final ServiceProviderContactInfo provider;
  const ServiceProviderDetailScreen({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: const Color(0xFF27445D),
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Text(
          localizations.provider_detail_title,
        ),
        actions: const [LanguageToggleButton()],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Text(
              provider.companyName,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              '${localizations.label_type_of_business}: ${provider.typeOfBusiness},',
              style: TextStyle(
                fontFamily: 'Open Sans',
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 16.0,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${localizations.label_contact_name}: ${provider.contactName}',
              style: TextStyle(
                fontFamily: 'Open Sans',
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 16.0,
              ),
            ),
            const SizedBox(height: 8),
            // Website as clickable text.
            InkWell(
              onTap: () async {
                await tryLaunchAction(
                  () => launchWebsite(provider.websiteUrl),
                  context,
                  'Could not launch website',
                );
              },
              child: Text(
                '${localizations.label_website}: ${provider.websiteUrl}',
                style: TextStyle(
                  fontFamily: 'Open Sans',
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 16.0,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${localizations.label_address}: ${provider.streetAddress}, ${provider.city}, ${provider.state} ${provider.zipCode}',
              style: TextStyle(
                fontFamily: 'Open Sans',
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 16.0,
              ),
            ),
            const SizedBox(height: 8),
            // Mobile phone as clickable text.
            InkWell(
              onTap: () async {
                await tryLaunchAction(
                  () => launchPhone(provider.mobilePhoneNumber),
                  context,
                  'Could not launch phone dialer',
                );
              },
              child: Text(
                '${localizations.label_mobile_phone}: ${provider.mobilePhoneNumber}',
                style: TextStyle(
                  fontFamily: 'Open Sans',
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 16.0,
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Office phone as clickable text.
            InkWell(
              onTap: () async {
                await tryLaunchAction(
                  () => launchPhone(provider.officePhoneNumber),
                  context,
                  'Could not launch phone dialer',
                );
              },
              child: Text(
                '${localizations.label_office_phone}: ${provider.officePhoneNumber}',
                style: TextStyle(
                  fontFamily: 'Open Sans',
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 16.0,
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Email as clickable text.
            InkWell(
              onTap: () async {
                await tryLaunchAction(
                  () => launchEmail(provider.emailAddress),
                  context,
                  'Could not launch email client',
                );
              },
              child: Text(
                '${localizations.label_email}: ${provider.emailAddress}',
                style: TextStyle(
                  fontFamily: 'Open Sans',
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 16.0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
