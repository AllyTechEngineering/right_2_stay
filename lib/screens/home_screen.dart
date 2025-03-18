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
      backgroundColor: Colors.white,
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
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/nature.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: ListView(
            children: [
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
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
              ),
              // Use ListView.builder if you have many items, or simply spread the list.
              ...getDrawerItems(context).map((item) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    decoration: CustomDecorations.gradientContainer(
                      isActive: true,
                    ),
                    child: ListTile(
                      leading: Icon(
                        item.icon,
                        color: Theme.of(context).iconTheme.color,
                      ),
                      title: Text(
                        item.title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      onTap: item.onTap,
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
              onPressed: () {},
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
