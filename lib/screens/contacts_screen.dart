import 'package:flutter/material.dart';
import 'package:lorem_ipsum/lorem_ipsum.dart';
import 'package:right_2_stay/models/card_detail_model.dart';
import 'package:right_2_stay/screens/card_detail_screen.dart';
// import 'package:right_2_stay/screens/home_screen_two.dart';
// import 'package:right_2_stay/screens/legal_help_screen.dart';
// import 'package:right_2_stay/screens/service_providers_screen.dart';
// import 'package:right_2_stay/screens/settings_screen.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';
import 'package:right_2_stay/widgets/scrollable_bottom_nav_bar.dart';
import 'package:right_2_stay/enums/app_screen.dart';

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});

  static final String youHaveRights = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoIfOne = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoIfTwo = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoIfThree = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoFour = loremIpsum(paragraphs: 2, words: 100);

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  // Hold the current screen in state.
  AppScreen currentScreen = AppScreen.contacts;

  final List<CardDetailModel> rights = [
    CardDetailModel(
      title: 'You Have Rights',
      subtitle: 'No Matter Your Status You Have Rights',
      icon: Icons.gavel,
      content: ContactsScreen.youHaveRights,
    ),
    CardDetailModel(
      title: 'What To Do If',
      subtitle: 'Immigration Police at Your Door',
      icon: Icons.home,
      content: ContactsScreen.whatToDoIfOne,
    ),
    CardDetailModel(
      title: 'What To Do If',
      subtitle: 'Stopped By Immigration or\nPolice While Driving',
      icon: Icons.directions_car,
      content: ContactsScreen.whatToDoIfTwo,
    ),
    CardDetailModel(
      title: 'What To Do If',
      subtitle: 'Stopped By Immigration or\nPolice While Outdoors',
      icon: Icons.park_outlined,
      content: ContactsScreen.whatToDoIfThree,
    ),
    CardDetailModel(
      title: 'What To Do If',
      subtitle: 'Immigration or Police Come\nto Your Workplace',
      icon: Icons.handyman_rounded,
      content: ContactsScreen.whatToDoFour,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(backgroundColor: Color(0xffF8FAFC),
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Text(localizations.contacts_title),
        actions: const [LanguageToggleButton()],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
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
            itemCount: rights.length,
            itemBuilder: (context, index) {
              final item = rights[index];
              return Card(
                margin: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: CustomDecorations.gradientContainer(
                    isActive: true,
                  ),
                  child: ListTile(
                    leading: Icon(item.icon, size: 40),
                    title: Text(
                      item.title,
                      style: const TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(item.subtitle),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => CardDetailScreen(
                                title: item.title,
                                subtitle: item.subtitle,
                                content: item.content,
                              ),
                        ),
                      );
                    },
                  ),
                ),
              );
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
                AppScreen.contacts: '/contacts',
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
