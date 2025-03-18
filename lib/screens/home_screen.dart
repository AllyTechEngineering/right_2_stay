import 'package:flutter/material.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:right_2_stay/widgets/scrollable_bottom_nav_bar.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/widgets/drawer_items_widget.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';
import 'package:right_2_stay/enums/app_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Hold the current screen in state.
  AppScreen currentScreen = AppScreen.home;
  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Color(0xffF8FAFC),
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Text(
          AppLocalizations.of(context)!.my_right_to_stay_title,
          // style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: const [LanguageToggleButton()],
      ),
      drawer: Drawer(
        child: Container(
          decoration: BoxDecoration(color: Color(0xffF8FAFC)),
          child: ListView(
            children: [
              // Header for the drawer.
              SizedBox(
                width: double.infinity,
                height: 100.0,
                child: DrawerHeader(
                  margin: const EdgeInsets.all(8.0),
                  decoration: CustomDecorations.gradientContainer(
                    isActive: true,
                  ),
                  child: Text(
                    localizations.menu_title,
                    style: TextStyle(
                      fontFamily: 'Open Sans',
                      fontSize: 30.0,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 25, 62, 99),
                    ),
                  ),
                ),
              ),
              // Build the drawer items by spreading the list.
              ...getDrawerItems(context).map((drawerItem) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    decoration: CustomDecorations.gradientContainer(
                      isActive: true,
                    ),
                    child: ListTile(
                      leading: Icon(
                        drawerItem.icon,
                        color: Color.fromARGB(255, 25, 62, 99),
                      ),
                      title: Text(
                        drawerItem.title,
                        style: TextStyle(
                          fontFamily: 'Open Sans',
                          fontSize: 16.0,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 25, 62, 99),
                        ),
                      ),
                      onTap: () {
                        Navigator.pushNamed(context, drawerItem.route);
                      },
                      enabled: true,
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/contacts');
              },
              style: ElevatedButton.styleFrom(
                fixedSize: Size(MediaQuery.of(context).size.width * .90, 100.0),
                elevation: 10.0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                  side: BorderSide(width: 1.0, style: BorderStyle.solid),
                ),
              ),
              child: Container(
                width: MediaQuery.of(context).size.width * .90,
                height: 100.0,
                decoration: CustomDecorations.gradientContainer(isActive: true),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(width: 10.0),
                    Icon(Icons.balance, size: 30.0, color: Colors.black),
                    SizedBox(width: 10.0),
                    Text(
                      'Know Your Rights.\nExplore Your Options.\nOne Tap, Instant Protection',
                      style: TextStyle(
                        fontFamily: 'Open Sans',
                        fontSize: 16.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      softWrap: true,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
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
