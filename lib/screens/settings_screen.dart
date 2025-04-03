import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/utilities/constants.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
import 'package:right_2_stay/widgets/custom_drawer_widget.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';
import 'package:right_2_stay/enums/app_screen.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:right_2_stay/widgets/settings_card_item.dart';
import 'package:url_launcher/url_launcher.dart';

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
    return Scaffold(
      backgroundColor: Color(0xffF8FAFC),
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Text(
          localizations.settings_title,
          softWrap: true,
          textAlign: TextAlign.center,
          maxLines: null,
          overflow: TextOverflow.visible,
        ),
        actions: const [LanguageToggleButton()],
      ),
      drawer: const CustomDrawerWidget(),
      body: SafeArea(
        child: ListView(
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
              onTap: () async {
                const url = 'https://allytechllc.com/privacy';
                if (await canLaunchUrl(Uri.parse(url))) {
                  await launchUrl(Uri.parse(url));
                }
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
              title: 'Current Database',
              subtitle: 'Version 1.0.${Constants.kNewVersion}',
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
