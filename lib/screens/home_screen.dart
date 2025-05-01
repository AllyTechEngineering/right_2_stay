import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:right_2_stay/utilities/constants.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:right_2_stay/utilities/emergency_contact_dialog.dart';
import 'package:right_2_stay/utilities/emergency_contacts_services.dart';
import 'package:right_2_stay/widgets/call_to_action_buttons.dart';
import 'package:right_2_stay/widgets/consular_office_card.dart';
import 'package:right_2_stay/widgets/custom_app_bar_widget.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
import 'package:right_2_stay/widgets/custom_drawer_widget.dart';
import 'package:right_2_stay/widgets/emergency_lifeline_card.dart';
import 'package:right_2_stay/widgets/know_your_rights_card.dart';
import 'package:right_2_stay/widgets/live_support_card.dart';
import 'package:right_2_stay/widgets/private_secure_card.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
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
    final double buttonSize = screenWidth * 0.30;
    double iconSize = screenWidth * 0.055;
    iconSize = iconSize.clamp(18.0, 26.0);
    final double getToolBarHeight = screenHeight * Constants.kToolbarHeight;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: CustomAppBarWidget(
        title: localizations.my_right_to_stay_title,
        getToolBarHeight: getToolBarHeight,
      ),
      drawer: const CustomDrawerWidget(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              screenWidth * 0.02, // left
              screenHeight * 0.02, // top
              screenWidth * 0.02, // right
              MediaQuery.of(context).viewInsets.bottom +
                  16.0, // dynamic bottom padding
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                KyrWidget(
                  screenWidth: screenWidth,
                  iconSize: iconSize,
                  localizations: localizations,
                ),
                SizedBox(height: 10.0),
                StaySafeWidget(
                  screenWidth: screenWidth,
                  localizations: localizations,
                ),
                // SizedBox(height: 10.0),
                MrtsWidget(
                  screenWidth: screenWidth,
                  localizations: localizations,
                ),
                DndmRoundButtonWidget(
                  buttonSize: buttonSize,
                  localizations: localizations,
                ),
                SizedBox(height: 10.0),
                YouAreAlreadyWidget(localizations: localizations),
                SizedBox(height: 10.0),
                MainContainerWidget(
                  screenWidth: screenWidth,
                  iconSize: iconSize,
                  localizations: localizations,
                ),
                // Main Elevated Container
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(
        currentScreen: AppScreen.home,
      ),
    );
  }
}

class MainContainerWidget extends StatelessWidget {
  const MainContainerWidget({
    super.key,
    required this.screenWidth,
    required this.iconSize,
    required this.localizations,
  });

  final double screenWidth;
  final double iconSize;
  final AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(4.0),
      decoration: CustomDecorations.customGradientContainer(
        context: context,
        color1: Theme.of(context).colorScheme.primary,
        color2: Theme.of(context).colorScheme.secondary,
        color3: Theme.of(context).colorScheme.primary,
        alpha1: 255 * 1.round(),
        alpha2: 255 * 0.5.round(),
        alpha3: 255 * 1.round(),
        stop1: 0.0,
        stop2: 0.5,
        stop3: 1.0,
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      child: Column(
        children: [
          HowItWorksWidget(
            screenWidth: screenWidth,
            iconSize: iconSize,
            localizations: localizations,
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
    );
  }
}

class DndmRoundButtonWidget extends StatelessWidget {
  const DndmRoundButtonWidget({
    super.key,
    required this.buttonSize,
    required this.localizations,
  });

  final double buttonSize;
  final AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        DndmWidget(buttonSize: buttonSize),
        DndmButtonWidget(localizations: localizations),
      ],
    );
  }
}

class HowItWorksWidget extends StatelessWidget {
  const HowItWorksWidget({
    super.key,
    required this.screenWidth,
    required this.iconSize,
    required this.localizations,
  });

  final double screenWidth;
  final double iconSize;
  final AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(vertical: screenWidth * 0.02),
      padding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.03,
        vertical: screenWidth * 0.02,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(
                Icons.shield_outlined,
                size: iconSize * 1.5,
                color: Theme.of(context).colorScheme.onTertiary,
              ),
              SizedBox(width: 5),
              Flexible(
                child: Text(
                  //How It Works - Stay Safe. Stay Informed. Stay in Control.
                  localizations.mrts_home_screen_content_5,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Theme.of(context).colorScheme.surface,
                  ),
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
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.surface,
            ),
          ),
        ],
      ),
    );
  }
}

class YouAreAlreadyWidget extends StatelessWidget {
  const YouAreAlreadyWidget({super.key, required this.localizations});

  final AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 20.0),
      decoration: CustomDecorations.customGradientContainer(
        color1: Theme.of(context).colorScheme.onPrimaryFixed,
        color2: Theme.of(context).colorScheme.onSecondaryContainer,
        color3: Theme.of(context).colorScheme.onPrimaryFixed,
        alpha1: 200,
        alpha2: 255,
        alpha3: 200,
        stop1: 0.0,
        stop2: 0.5,
        stop3: 1.0,
        context: context,
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ),
      child: Column(
        children: [
          Text(
            //You Are Already Started. No Signup, No Fees, No Information Tracking.
            localizations.mrts_home_screen_content_1,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
            softWrap: true, // Ensures text wraps properly
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 10.0),
          Text.rich(
            TextSpan(
              style: Theme.of(context).textTheme.labelLarge, // Default style
              children: [
                TextSpan(
                  // You
                  text: localizations.mrts_home_screen_content_2,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ), // Normal text
                TextSpan(
                  //don't need to create an account
                  text: localizations.mrts_home_screen_content_3, // Bold part
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Theme.of(context).colorScheme.onPrimaryFixedVariant,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextSpan(
                  //to start using MyRightToStay. Just choose where you want to go next:
                  text: localizations.mrts_home_screen_content_4,
                  style: Theme.of(context).textTheme.labelLarge,
                ), // Normal text
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DndmButtonWidget extends StatelessWidget {
  const DndmButtonWidget({super.key, required this.localizations});

  final AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () async {
        final service = EmergencyContactsService();
        final contacts = await service.getAllContacts();

        if (context.mounted) {
          showDialog<EmergencyContactDialog>(
            context: context,
            builder: (context) => EmergencyContactDialog(contacts: contacts),
          );
        }
      },
      style: ElevatedButton.styleFrom(
        shape: CircleBorder(),
        padding: EdgeInsets.all(8.0),
        backgroundColor: Colors.transparent, // Transparent to show gradient
        shadowColor: Colors.transparent, // Remove ElevatedButton shadow
      ),
      child: AutoSizeText(
        //DON'T\nDEPORT\nME
        localizations.do_not_deport_me_title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
          color: Theme.of(context).colorScheme.surface,
          height: 1.2,
        ),
        textAlign: TextAlign.center,
        maxLines: 3,
        minFontSize: 10,
        stepGranularity: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

class DndmWidget extends StatelessWidget {
  const DndmWidget({super.key, required this.buttonSize});

  final double buttonSize;

  @override
  Widget build(BuildContext context) {
    return Material(
      shape: CircleBorder(), // Keeps it circular
      elevation: 8.0, // Controls the shadow effect
      shadowColor: Theme.of(context).colorScheme.onSurface, // Shadow color
      child: Container(
        width: buttonSize,
        height: buttonSize,
        decoration: CustomDecorations.radialGradientContainer(context: context),
      ),
    );
  }
}

class MrtsWidget extends StatelessWidget {
  const MrtsWidget({
    super.key,
    required this.screenWidth,
    required this.localizations,
  });

  final double screenWidth;
  final AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: screenWidth * .95,
      padding: EdgeInsets.all(8.0), // Adds space inside the container
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.tertiaryFixed,
      ),
      child: AutoSizeText(
        //MyRightToStay is a vital resource for immigrants, providing instant access to legal resources, emergency contacts, and local support—all 100% private and secure.
        localizations.mrts_home_screen_title,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: Theme.of(context).colorScheme.onSurface,
        ),
        textAlign: TextAlign.center,
        maxLines: 3,
        minFontSize: 10,
        stepGranularity: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

class StaySafeWidget extends StatelessWidget {
  const StaySafeWidget({
    super.key,
    required this.screenWidth,
    required this.localizations,
  });

  final double screenWidth;
  final AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: screenWidth * .98,
      padding: EdgeInsets.all(4.0),
      // Adds space inside the container
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.tertiaryFixed,
      ),
      child: Text(
        //Stay Safe. Stay Informed. Get Help When You Need It.
        localizations.mrts_home_screen_safe_title,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: Theme.of(context).colorScheme.primary,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

class KyrWidget extends StatelessWidget {
  const KyrWidget({
    super.key,
    required this.screenWidth,
    required this.iconSize,
    required this.localizations,
  });

  final double screenWidth;
  final double iconSize;
  final AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: screenWidth * .98,
      // height: screenHeight * 0.10,
      decoration: CustomDecorations.customGradientContainer(
        color1: Theme.of(context).colorScheme.onPrimaryFixed,
        color2: Theme.of(context).colorScheme.onSecondaryContainer,
        color3: Theme.of(context).colorScheme.onPrimaryFixed,
        alpha1: 255,
        alpha2: 255,
        alpha3: 255,
        stop1: 0.0,
        stop2: 0.5,
        stop3: 1.0,
        context: context,
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SizedBox(width: 10.0),
            Icon(
              Icons.balance,
              size: iconSize * 1.5,
              color: Theme.of(context).colorScheme.onSurface,
            ),
            SizedBox(width: 10.0),
            Expanded(
              //Know your rights. Explore your options. One touch, instant protection.
              child: Text(
                localizations.kyr_home_screen_title,
                style: Theme.of(context).textTheme.titleMedium,
                softWrap: true,
                textAlign: TextAlign.center,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
