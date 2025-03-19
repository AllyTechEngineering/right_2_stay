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
    double screenWidth = MediaQuery.of(context).size.width;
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
          padding: EdgeInsets.all(screenWidth * 0.02),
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
                  localizations.mrts_home_screen_safe_title,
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
                      localizations.mrts_home_screen_content_1,
                      style: TextStyle(
                        color: const Color.fromARGB(255, 52, 10, 168),
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Open Sans',
                      ),
                    ),
                    SizedBox(height: 10.0),
                    Text.rich(
                      TextSpan(
                        style: TextStyle(
                          fontSize: 16.0,
                          color: Colors.black,
                        ), // Default style
                        children: [
                          TextSpan(
                            text: localizations.mrts_home_screen_content_2,
                            style: TextStyle(
                              color: Color.fromARGB(255, 52, 10, 168),
                              fontSize: 18.0,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Open Sans',
                            ),
                          ), // Normal text
                          TextSpan(
                            text:
                                localizations
                                    .mrts_home_screen_content_3, // Bold part
                            style: TextStyle(
                              color: Color.fromARGB(255, 56, 42, 245),
                              fontSize: 18.0,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Open Sans',
                            ),
                          ),
                          TextSpan(
                            text: localizations.mrts_home_screen_content_4,
                            style: TextStyle(
                              color: Color.fromARGB(255, 52, 10, 168),
                              fontSize: 18.0,
                              fontWeight: FontWeight.normal,
                              fontFamily: 'Open Sans',
                            ),
                          ), // Normal text
                        ],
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
                      localizations.mrts_home_screen_content_5,
                      style: TextStyle(
                        color: const Color.fromARGB(255, 52, 10, 168),
                        fontSize: 18.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10.0),
                    Text(
                      localizations.mrts_home_screen_content_6,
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
                width: double.infinity, // Full width
                padding: EdgeInsets.all(screenWidth * 0.05), // Adaptive padding
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color.fromARGB(255, 217, 241, 221),
                      Colors.white,
                      Color.fromARGB(255, 217, 241, 221),
                    ],
                    stops: [0.0, 0.5, 1.0],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(90), // Replaces withOpacity
                      offset: const Offset(4, 4),
                      blurRadius: 3,
                    ),
                  ],
                ), // BoxDecoration
                child: Column(
                  children: [
                    _legalHelpSection(context, screenWidth),
                    _emergencyContactsSection(context, screenWidth),
                    _knowYourRightsSection(context, screenWidth),
                    _communitySupportSection(context, screenWidth),
                    _findJobsSection(context, screenWidth),
                    _healthcareServicesSection(context, screenWidth),
                  ], // Column children
                ), // Column
              ), // Main Elevated Container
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

  // Section 1: Legal Help
  Widget _legalHelpSection(BuildContext context, double screenWidth) {
    return _styledContainer(
      screenWidth: screenWidth,
      icon: Icons.gavel,
      title: "Legal Help",
      description: "Get access to legal aid and immigration lawyers.",
      buttonText: "Find Legal Help",
      buttonColor: Colors.redAccent,
      onPressed: () => Navigator.pushNamed(context, "/legal"),
    ); // _styledContainer
  } // _legalHelpSection()

  // Section 2: Emergency Contacts
  Widget _emergencyContactsSection(BuildContext context, double screenWidth) {
    return _styledContainer(
      screenWidth: screenWidth,
      icon: Icons.phone,
      title: "Emergency Contacts",
      description: "Set up emergency contacts in case of an arrest.",
      buttonText: "Manage Contacts",
      buttonColor: Colors.deepPurpleAccent,
      onPressed: () => Navigator.pushNamed(context, "/contacts"),
    ); // _styledContainer
  } // _emergencyContactsSection()

  // Section 3: Know Your Rights
  Widget _knowYourRightsSection(BuildContext context, double screenWidth) {
    return _styledContainer(
      screenWidth: screenWidth,
      icon: Icons.info,
      title: "Know Your Rights",
      description: "Learn your rights when dealing with law enforcement.",
      buttonText: "Read More",
      buttonColor: Colors.blueAccent,
      onPressed: () => Navigator.pushNamed(context, "/rights"),
    ); // _styledContainer
  } // _knowYourRightsSection()

  // Section 4: Community Support
  Widget _communitySupportSection(BuildContext context, double screenWidth) {
    return _styledContainer(
      screenWidth: screenWidth,
      icon: Icons.people,
      title: "Community Support",
      description: "Find resources and organizations that can help.",
      buttonText: "Find Support",
      buttonColor: Colors.green,
      onPressed: () => Navigator.pushNamed(context, "/community"),
    ); // _styledContainer
  } // _communitySupportSection()

  // Section 5: Find Jobs
  Widget _findJobsSection(BuildContext context, double screenWidth) {
    return _styledContainer(
      screenWidth: screenWidth,
      icon: Icons.work,
      title: "Find Jobs",
      description: "Explore job opportunities and work permits.",
      buttonText: "Job Listings",
      buttonColor: Colors.orange,
      onPressed: () => Navigator.pushNamed(context, "/jobs"),
    ); // _styledContainer
  } // _findJobsSection()

  // Section 6: Healthcare Services
  Widget _healthcareServicesSection(BuildContext context, double screenWidth) {
    return _styledContainer(
      screenWidth: screenWidth,
      icon: Icons.local_hospital,
      title: "Healthcare Services",
      description: "Find medical assistance and healthcare providers.",
      buttonText: "View Services",
      buttonColor: Colors.teal,
      onPressed: () => Navigator.pushNamed(context, "/health"),
    ); // _styledContainer
  } // _healthcareServicesSection()

  // Helper Function: Styled Inner Containers with Responsive Design
  Widget _styledContainer({
    required double screenWidth,
    required IconData icon,
    required String title,
    required String description,
    required String buttonText,
    required Color buttonColor,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: double.infinity, // Makes the container responsive
      margin: EdgeInsets.symmetric(
        vertical: screenWidth * 0.02,
      ), // Responsive spacing
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.03, // Responsive left-right padding
        vertical: screenWidth * 0.02, // Responsive top-bottom padding
      ), // EdgeInsets
      decoration: BoxDecoration(
        color: Colors.grey[100], // Background color
        borderRadius: BorderRadius.circular(12.0), // Rounded corners
      ), // BoxDecoration
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 30, color: buttonColor), // Unique icon color
              SizedBox(width: screenWidth * 0.03), // Spacing
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ), // Text
              ), // Expanded
            ], // Row children
          ), // Row
          SizedBox(height: screenWidth * 0.02), // Spacing
          Padding(
            padding: EdgeInsets.only(
              left: screenWidth * 0.1,
            ), // Align description
            child: Text(
              description,
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ), // Text
          ), // Padding
          SizedBox(height: screenWidth * 0.04), // Spacing
          Center(
            child: ElevatedButton(
              onPressed: onPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: buttonColor, // Unique button color
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.05,
                  vertical: screenWidth * 0.03,
                ), // EdgeInsets
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0), // Rounded buttons
                ), // RoundedRectangleBorder
              ), // ElevatedButton.styleFrom
              child: Text(buttonText), // Button Text
            ), // ElevatedButton
          ), // Center
        ], // Column children
      ), // Column
    ); // Container
  } // _styledContainer()
}
