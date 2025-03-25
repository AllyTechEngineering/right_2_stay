import 'package:flutter/material.dart';
import 'package:lorem_ipsum/lorem_ipsum.dart';
import 'package:right_2_stay/models/card_detail_model.dart';
import 'package:right_2_stay/screens/card_detail_screen.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';
import 'package:right_2_stay/widgets/scrollable_bottom_nav_bar.dart';
import 'package:right_2_stay/enums/app_screen.dart';

class EducationScreen extends StatefulWidget {
  const EducationScreen({super.key});

  static final String youHaveRights = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoIfOne = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoIfTwo = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoThree = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoFour = loremIpsum(paragraphs: 2, words: 100);

  @override
  State<EducationScreen> createState() => _EducationScreenState();
}

class _EducationScreenState extends State<EducationScreen> {
  AppScreen currentScreen = AppScreen.resources;
  final List<CardDetailModel> rights = [
    CardDetailModel(
      title: 'You Have Rights',
      subtitle: 'No Matter Your Status You Have Rights',
      icon: Icons.gavel,
      content: EducationScreen.youHaveRights,
    ),
    CardDetailModel(
      title: 'What To Do If',
      subtitle: 'Immigration Police at Your Door',
      icon: Icons.home,
      content: EducationScreen.whatToDoIfOne,
    ),
    CardDetailModel(
      title: 'What To Do If',
      subtitle: 'Stopped By Immigration or\nPolice While Driving',
      icon: Icons.directions_car,
      content: EducationScreen.whatToDoIfTwo,
    ),
    CardDetailModel(
      title: 'What To Do If',
      subtitle: 'Stopped By Immigration or\nPolice While Outdoors',
      icon: Icons.park_outlined,
      content: EducationScreen.whatToDoThree,
    ),
    CardDetailModel(
      title: 'What To Do If',
      subtitle: 'Immigration or Police Come\nto Your Workplace',
      icon: Icons.handyman_rounded,
      content: EducationScreen.whatToDoFour,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Text(localizations.education_title),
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
                    leading: Icon(item.icon, size: 40, color: Colors.black),
                    title: Text(
                      item.title,
                      style: const TextStyle(
                        fontSize: 16.0,
                        color: Colors.black,
                        fontFamily: 'OpenSans',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(
                      item.subtitle,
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
                      Navigator.push(
                        context,
                        MaterialPageRoute<CardDetailScreen>(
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
