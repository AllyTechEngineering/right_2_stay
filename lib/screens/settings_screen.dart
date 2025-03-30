import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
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
  String _appVersion = '';

  @override
  void initState() {
    super.initState();
    _loadAppVersion();
  }
  /*
      _appName = ;
      _buildNumber = packageInfo.buildNumber;
      _packageName = packageInfo.packageName;
  */

  Future<void> _loadAppVersion() async {
    final packageInfo = await PackageInfo.fromPlatform();
    setState(() {
      _appVersion =
          '''Name: ${packageInfo.appName}\nVersion: ${packageInfo.version}\nBuild Number: ${packageInfo.buildNumber}''';
    });
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    // final double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Color(0xffF8FAFC),
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Text(AppLocalizations.of(context)!.settings_title),
        actions: const [LanguageToggleButton()],
      ),
      drawer: const CustomDrawerWidget(),
      body: ListView(
        children: [
          SettingsCardItem(
            icon: Icons.info_outline,
            title: localizations.about_us_title,
            subtitle:
                localizations.about_us_description,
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
          //_appVersion.isNotEmpty ? _appVersion : 'Loading...',
          SettingsCardItem(
            icon: Icons.settings_applications,
            title: 'App Version',
            subtitle: _appVersion.isNotEmpty ? _appVersion : 'Loading...',
          ),
        ],
      ),
    );
  }
}
