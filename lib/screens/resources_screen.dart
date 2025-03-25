import 'package:flutter/material.dart';
import 'package:lorem_ipsum/lorem_ipsum.dart';
import 'package:right_2_stay/models/card_detail_model.dart';
import 'package:right_2_stay/screens/card_detail_screen.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';
import 'package:right_2_stay/widgets/scrollable_bottom_nav_bar.dart';
import 'package:right_2_stay/enums/app_screen.dart';

class ResourcesScreen extends StatefulWidget {
  const ResourcesScreen({super.key});
  static final String youHaveRights = loremIpsum(paragraphs: 3, words: 100);
  static final String whatToDoIfOne = loremIpsum(paragraphs: 3, words: 100);
  static final String whatToDoIfTwo = loremIpsum(paragraphs: 3, words: 100);
  static final String whatToDoThree = loremIpsum(paragraphs: 3, words: 100);
  static final String whatToDoFour = loremIpsum(paragraphs: 3, words: 100);

  @override
  State<ResourcesScreen> createState() => _ResourcesScreenState();
}

class _ResourcesScreenState extends State<ResourcesScreen> {
  AppScreen currentScreen = AppScreen.resources;
  final List<CardDetailModel> rights = [
    CardDetailModel(
      title: 'Current Immigration News',
      subtitle: 'Stay up to date with the latest news',
      icon: Icons.newspaper,
      content: ResourcesScreen.youHaveRights,
    ),
    CardDetailModel(
      title: 'How to Avoid Scams',
      subtitle: 'Ask to see their law license',
      icon: Icons.gavel_sharp,
      content: ResourcesScreen.whatToDoIfOne,
    ),
    CardDetailModel(
      title: 'Immigration Resources',
      subtitle: 'Resources in your state and local area',
      icon: Icons.map_outlined,
      content: ResourcesScreen.whatToDoIfTwo,
    ),
    CardDetailModel(
      title: 'Plan for an Emergency',
      subtitle: 'How to plan for an emergency',
      icon: Icons.emergency,
      content: ResourcesScreen.whatToDoThree,
    ),
    CardDetailModel(
      title: 'Emergency Medical Care',
      subtitle: 'How to access emergency medical care',
      icon: Icons.medical_information,
      content: ResourcesScreen.whatToDoFour,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Text(localizations.legal_help_title),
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
                    trailing: const Icon(Icons.chevron_right, color: Colors.black),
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
