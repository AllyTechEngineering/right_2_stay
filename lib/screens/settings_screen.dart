// ignore_for_file: avoid_string_literals_inside_widget
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/utilities/constants.dart';
import 'package:right_2_stay/widgets/custom_app_bar_widget.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
import 'package:right_2_stay/widgets/custom_drawer_widget.dart';
import 'package:right_2_stay/enums/app_screen.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:right_2_stay/widgets/privacy_alert_dialog.dart';
import 'package:right_2_stay/widgets/settings_card_item.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  AppScreen currentScreen = AppScreen.settings;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    // final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    final double getToolBarHeight = screenHeight * Constants.kToolbarHeight;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.onTertiaryFixed,
      appBar: CustomAppBarWidget(
        title: localizations.label_about_us,
        getToolBarHeight: getToolBarHeight,
      ),
      drawer: const CustomDrawerWidget(),
      body: SafeArea(
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.only(
            bottom:
                MediaQuery.of(context).viewInsets.bottom +
                12.0, // dynamic bottom padding
          ),
          children: [
            SettingsCardItem(
              icon: Icons.info_outline,
              title: localizations.about_us_title,
              subtitle: localizations.about_us_description,
            ),
            SettingsCardItem(
              icon: Icons.privacy_tip,
              title: localizations.label_about_privacy,
              subtitle: localizations.privacy_policy_prompt,
              onTap: () {
                showDialog<void>(
                  context: context,
                  builder: (context) => const PrivacyAlertDialog(),
                );
              },
            ),
            SettingsCardItem(
              icon: Icons.settings_applications,
              title: localizations.label_app_version,
              subtitleWidget: FutureBuilder<PackageInfo>(
                future: PackageInfo.fromPlatform(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return Text(localizations.label_app_loading);
                  }
                  final info = snapshot.data!;
                  return Text(
                    '${localizations.label_app_name} ${info.appName}\n'
                    '${localizations.label_app_version_number} ${info.version}\n'
                    '${localizations.lable_app_build_number} ${info.buildNumber}',
                  );
                },
              ),
            ),
            SettingsCardItem(
              icon: Icons.data_object_sharp,
              title: localizations.label_database_version,
              subtitle: 'Ver. 1.0.${Constants.kNewVersion}',
            ),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(
        currentScreen: AppScreen.settings,
      ),
    );
  }
}
