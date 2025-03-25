import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';
import 'package:right_2_stay/widgets/scrollable_bottom_nav_bar.dart';
import 'package:right_2_stay/enums/app_screen.dart';

class SrvProvMenuScreen extends StatefulWidget {
  const SrvProvMenuScreen({super.key});
  @override
  State<SrvProvMenuScreen> createState() => _SrvProvMenuScreenState();
}

class _SrvProvMenuScreenState extends State<SrvProvMenuScreen> {
  AppScreen currentScreen = AppScreen.services;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Text(localizations.service_providers_title),
        actions: const [LanguageToggleButton()],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushNamed(context, '/home');
          },
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          'legal',
          'food',
          'consulate',
          'benefits',
          'travel',
          'housing',
          'jobs',
          'immigration',
          'healthcare',
          'education',
          'transportation',
        ].map((type) {
          return Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 6),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: ListTile(
              title: Text(
                type[0].toUpperCase() + type.substring(1),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.pushNamed(
                  context,
                  '/resources',
                  arguments: type,
                );
              },
            ),
          );
        }).toList(),
      ),
      bottomNavigationBar: ScrollableBottomNavBar(
        currentScreen: currentScreen,
        onItemSelected: (selectedScreen) {
          setState(() {
            currentScreen = selectedScreen;
          });
          final route =
              {
                AppScreen.home: '/home',
                AppScreen.addContacts: '/contacts',
                AppScreen.rights: '/rights',
                AppScreen.legal: '/legal',
                AppScreen.resources: '/resources',
                AppScreen.services: '/services',
                AppScreen.jobs: '/jobs',
                AppScreen.settings: '/settings',
              }[selectedScreen];
          if (route != null) {
            Navigator.pushNamed(context, route);
          }
        },
      ),
    );
  }
}
