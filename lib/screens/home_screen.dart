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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8.0, 2.0, 8.0, 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: MediaQuery.of(context).size.width * .95,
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
                      localizations.kyr_home_screen_title,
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
              SizedBox(height: 10.0),
              Container(
                width: MediaQuery.of(context).size.width * .95,
                padding: EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 4.0,
                ), // Adds space inside the container
                decoration: BoxDecoration(color: Color(0xffF8FAFC)),
                child: Text(
                  'Stay Safe. Stay Informed. Get Help When You Need It.',
                  style: TextStyle(
                    fontFamily: 'Open Sans',
                    fontSize: 16.0,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 9, 62, 114),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 10.0),
              Container(
                width: MediaQuery.of(context).size.width * .95,
                padding: EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 4.0,
                ), // Adds space inside the container
                decoration: BoxDecoration(color: Color(0xffF8FAFC)),
                child: Text(
                  localizations.mrts_home_screen_title,
                  style: TextStyle(
                    fontFamily: 'Open Sans',
                    fontSize: 16.0,
                    fontWeight: FontWeight.normal,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              Stack(
                alignment: Alignment.center,
                children: [
                  Material(
                    shape: CircleBorder(), // Keeps it circular
                    elevation: 8.0, // Controls the shadow effect
                    shadowColor: Colors.black, // Shadow color
                    child: Container(
                      width: 150.0,
                      height: 150.0,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            const Color.fromARGB(255, 234, 144, 144),
                            Colors.redAccent,
                          ], // Adjust gradient colors
                          center: Alignment.center,
                          radius: 0.4, // Adjust spread of gradient
                        ),
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/contacts');
                    },
                    style: ElevatedButton.styleFrom(
                      shape: CircleBorder(),
                      padding: EdgeInsets.all(20),
                      backgroundColor:
                          Colors.transparent, // Transparent to show gradient
                      shadowColor:
                          Colors.transparent, // Remove ElevatedButton shadow
                    ),
                    child: Text(
                      localizations.do_not_deport_me_title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16.0,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Open Sans',
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10.0),
              Container(
                width: MediaQuery.of(context).size.width * .95,
                padding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 20.0),
                decoration: CustomDecorations.gradientContainer(isActive: true),
                child: Column(
                  children: [
                    Text(
                      "You Are Already Started. No Signup, No Fees, No Information Tracking.",
                      style: TextStyle(
                        color: const Color.fromARGB(255, 52, 10, 168),
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10.0),
                    Text(
                      "You don't need to create an account to start using MyRightToStay. Just choose where you want to go next:",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14.0,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10.0),
              Container(
                width: MediaQuery.of(context).size.width * .95,
                padding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 20.0),
                decoration: CustomDecorations.gradientContainer(isActive: true),
                child: Column(
                  children: [
                    Text(
                      "How It Works - Stay Safe. Stay Informed. Stay in Control.",
                      style: TextStyle(
                        color: const Color.fromARGB(255, 52, 10, 168),
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10.0),
                    Text(
                      "MyRightToStay gives you instant access to emergency alerts, legal resources, and consular support—without tracking, fees, or sign-ups. Here's how you can use it to protect yourself.",
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 14.0,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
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
