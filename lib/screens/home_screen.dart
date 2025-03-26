import 'package:flutter/material.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:right_2_stay/utilities/emergency_contact_dialog.dart';
import 'package:right_2_stay/utilities/emergency_contacts_services.dart';
import 'package:right_2_stay/widgets/call_to_action_buttons.dart';
import 'package:right_2_stay/widgets/consular_office_card.dart';
import 'package:right_2_stay/widgets/emergency_lifeline_card.dart';
import 'package:right_2_stay/widgets/know_your_rights_card.dart';
import 'package:right_2_stay/widgets/live_support_card.dart';
import 'package:right_2_stay/widgets/private_secure_card.dart';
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
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: screenHeight * 0.10,
        title: Text(localizations.my_right_to_stay_title),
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
                    style: Theme.of(context).textTheme.displayLarge,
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
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      onTap: () {
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          drawerItem.route,
                          (route) => route.isFirst,
                        );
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
                width: screenWidth * .98,
                // height: screenHeight * 0.10,
                decoration: CustomDecorations.gradientContainer(isActive: true),
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SizedBox(width: 10.0),
                      Icon(Icons.balance, size: 30.0, color: Colors.black),
                      SizedBox(width: 10.0),
                      Flexible(
                        //Know your rights. Explore your options. One touch, instant protection.
                        child: Text(
                          localizations.kyr_home_screen_title,
                          style: Theme.of(context).textTheme.titleMedium,
                          softWrap: true,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10.0),
              Container(
                width: screenWidth * .98,
                padding: EdgeInsets.all(4.0),
                // Adds space inside the container
                decoration: BoxDecoration(color: Color(0xffF8FAFC)),
                child: Text(
                  //Stay Safe. Stay Informed. Get Help When You Need It.
                  localizations.mrts_home_screen_safe_title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Color(0xFF2C9A3B),
                    fontSize: 13.0,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              // SizedBox(height: 10.0),
              Container(
                width: screenWidth * .95,
                padding: EdgeInsets.all(8.0), // Adds space inside the container
                decoration: BoxDecoration(color: Color(0xffF8FAFC)),
                child: Text(
                  //MyRightToStay is a vital resource for immigrants, providing instant access to legal resources, emergency contacts, and local support—all 100% private and secure.
                  localizations.mrts_home_screen_title,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Color(0xFF000000),
                    fontSize: 12.0,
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
                      width: 120.0,
                      height: 120.0,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            const Color.fromARGB(255, 234, 144, 144),
                            const Color.fromARGB(255, 176, 3, 3),
                          ], // Adjust gradient colors
                          center: Alignment.center,
                          radius: 0.4, // Adjust spread of gradient
                        ),
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      final service = EmergencyContactsService();
                      final contacts = await service.getAllContacts();

                      if (context.mounted) {
                        showDialog<EmergencyContactDialog>(
                          context: context,
                          builder:
                              (context) =>
                                  EmergencyContactDialog(contacts: contacts),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      shape: CircleBorder(),
                      padding: EdgeInsets.all(8.0),
                      backgroundColor:
                          Colors.transparent, // Transparent to show gradient
                      shadowColor:
                          Colors.transparent, // Remove ElevatedButton shadow
                    ),
                    child: Text(
                      //DON'T\nDEPORT\nME
                      localizations.do_not_deport_me_title,
                      textAlign: TextAlign.center,
                      maxLines: 3,
                      softWrap: true,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: Colors.white,
                        height: 1.2,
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
                      //You Are Already Started. No Signup, No Fees, No Information Tracking.
                      localizations.mrts_home_screen_content_1,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Color(0xFF2C9A3B),
                      ),
                      softWrap: true, // Ensures text wraps properly
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.left,
                    ),
                    SizedBox(height: 10.0),
                    Text.rich(
                      TextSpan(
                        style:
                            Theme.of(
                              context,
                            ).textTheme.bodyMedium, // Default style
                        children: [
                          TextSpan(
                            // You
                            text: localizations.mrts_home_screen_content_2,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: Color(0xFF000000)),
                          ), // Normal text
                          TextSpan(
                            //don't need to create an account
                            text:
                                localizations
                                    .mrts_home_screen_content_3, // Bold part
                            style: Theme.of(
                              context,
                            ).textTheme.bodySmall?.copyWith(
                              color: Color(0xFF058507),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            //to start using MyRightToStay. Just choose where you want to go next:
                            text: localizations.mrts_home_screen_content_4,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(color: Color(0xFF000000)),
                          ), // Normal text
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10.0),

              /// Main Elevated Container
              Container(
                width: double.infinity, // Full width
                padding: EdgeInsets.all(4.0), // Adaptive padding
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFFEAF6EC),
                      Colors.white,
                      Color(0xFFEAF6EC),
                    ],
                    stops: [0.0, 0.5, 1.0],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(8),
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
                    Container(
                      width: double.infinity, // Makes the container responsive
                      margin: EdgeInsets.symmetric(
                        vertical: screenWidth * 0.02,
                      ), // Responsive spacing
                      padding: EdgeInsets.symmetric(
                        horizontal:
                            screenWidth * 0.03, // Responsive left-right padding
                        vertical:
                            screenWidth * 0.02, // Responsive top-bottom padding
                      ), // EdgeInsets
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Icon(
                                Icons.shield_outlined,
                                size: 20,
                                color: Colors.blue,
                              ),
                              SizedBox(width: 5),
                              Flexible(
                                child: Text(
                                  //How It Works - Stay Safe. Stay Informed. Stay in Control.
                                  localizations.mrts_home_screen_content_5,
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                  softWrap: true, // Ensures text wraps properly
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.left,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10.0),
                          Text(
                            //MyRightToStay gives you instant access to emergency alerts, legal resources, and consular support—without tracking, fees, or sign-ups. Here's how you can use it to protect yourself.
                            localizations.mrts_home_screen_content_6,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    EmergencyLifeline(),
                    SizedBox(height: 10.0),
                    ConsularOfficeCard(),
                    SizedBox(height: 10.0),
                    KnowYourRightsCard(),
                    SizedBox(height: 10.0),
                    LiveSupportCard(),
                    SizedBox(height: 10.0),
                    PrivateSecureCard(),
                    SizedBox(height: 10.0),
                    CallToActionButtons(),
                  ], // Column children
                ), // Column
              ),
              // Main Elevated Container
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
          switch (selectedScreen) {
            case AppScreen.resources:
              Navigator.pushNamed(
                context,
                '/resources',
                arguments:
                    'legal', // You can change 'legal' dynamically as needed
              );
              break;
            default:
              final route =
                  {
                    AppScreen.home: '/home',
                    AppScreen.addContacts: '/contacts',
                    AppScreen.rights: '/rights',
                    AppScreen.legal: '/legal',
                    AppScreen.services: '/services',
                    AppScreen.jobs: '/jobs',
                    AppScreen.settings: '/settings',
                  }[selectedScreen];
              if (route != null) {
                Navigator.pushNamed(context, route);
              }
          }
        },
      ),
    );
  }

  Container customContainerDualText(
    BuildContext context,
    AppLocalizations localizations,
  ) {
    return Container(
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
    );
  }
}
