import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:right_2_stay/bloc/language_cubit/language_cubit.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';
import 'package:right_2_stay/widgets/scrollable_bottom_nav_bar.dart';
import 'package:right_2_stay/enums/app_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  AppScreen currentScreen = AppScreen.settings;
  
  final List<Map<String, dynamic>> dummyData = const [
    {
      'title': 'Language',
      'subtitle': 'Switch the app language',
      'icon': Icons.language,
    },
    {
      'title': 'Notifications',
      'subtitle': 'Manage notification settings',
      'icon': Icons.notifications,
    },
    {
      'title': 'Privacy',
      'subtitle': 'Configure your privacy options',
      'icon': Icons.lock,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Color(0xffF8FAFC),
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Text(AppLocalizations.of(context)!.settings_title),
        actions: const [LanguageToggleButton()],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushNamed(context, '/home');
          },
        ),
      ),
      body: Stack(
        children: [
          // Background image fills the entire body.
          // Positioned.fill(
          //   child: Image.asset(
          //     'assets/images/statue_liberty.png',
          //     fit: BoxFit.cover,
          //   ),
          // ),
          ListView.builder(
            itemCount: dummyData.length,
            itemBuilder: (context, index) {
              final item = dummyData[index];
              // For the Language option, wrap it in a BlocBuilder to listen for locale changes.
              if (item['title'] == 'Language') {
                return BlocBuilder<LanguageCubit, LanguageState>(
                  builder: (context, languageState) {
                    // Display a friendly language label
                    final currentLanguage =
                        languageState.locale.languageCode == 'en'
                            ? 'English'
                            : 'Español';
                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Container(
                        decoration: CustomDecorations.gradientContainer(
                          isActive: true,
                        ),
                        child: ListTile(
                          leading: Icon(
                            item['icon'],
                            size: 40,
                            color: Colors.black,
                          ),
                          title: Text(
                            item['title'],
                            style: const TextStyle(
                              fontSize: 16.0,
                              color: Colors.black,
                              fontFamily: 'OpenSans',
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            currentLanguage,
                            style: const TextStyle(
                              fontSize: 16.0,
                              color: Colors.black,
                              fontFamily: 'OpenSans',
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          trailing: const Icon(
                            Icons.chevron_right,
                            color: Colors.black,
                          ),
                          onTap: () {
                            context.read<LanguageCubit>().toggleLanguage();
                          },
                        ),
                      ),
                    );
                  },
                );
              } else {
                // For other settings items, display them normally.
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: Container(
                    decoration: CustomDecorations.gradientContainer(
                      isActive: true,
                    ),
                    child: ListTile(
                      leading: Icon(
                        item['icon'],
                        size: 40,
                        color: Colors.black,
                      ),
                      title: Text(
                        item['title'],
                        style: const TextStyle(
                          fontSize: 16.0,
                          color: Colors.black,
                          fontFamily: 'OpenSans',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        item['subtitle'],
                        style: const TextStyle(
                          fontSize: 16.0,
                          color: Colors.black,
                          fontFamily: 'OpenSans',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      trailing: const Icon(
                        Icons.chevron_right,
                        color: Colors.black,
                      ),
                      onTap: () {
                        // Other settings actions here.
                      },
                    ),
                  ),
                );
              }
            },
          ),
        ],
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
