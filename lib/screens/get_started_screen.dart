import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:right_2_stay/utilities/url_launcher_helpers.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';
import 'package:right_2_stay/widgets/scrollable_bottom_nav_bar.dart';
import 'package:right_2_stay/enums/app_screen.dart';
import 'package:right_2_stay/models/get_started_model.dart';

class GetStartedScreen extends StatefulWidget {
  const GetStartedScreen({super.key});

  @override
  State<GetStartedScreen> createState() => _GetStartedScreenState();
}

class _GetStartedScreenState extends State<GetStartedScreen> {
  AppScreen currentScreen = AppScreen.resources;
  List<GetStartedModel> _buildOptions(AppLocalizations localizations) {
    return [
      GetStartedModel(
        color: Colors.blue,
        icon: Icons.person_add_alt_1,
        title: localizations.add_emergency_contacts_label,
        subtitle: localizations.add_emergency_contacts_tap_to_add,
        onTap: (context) => Navigator.pushNamed(context, '/contacts'),
      ),
      GetStartedModel(
        color: Colors.green,
        icon: Icons.download,
        title: localizations.kyr_view_your_rights_label,
        subtitle: localizations.kyr_tap_to_access,
        onTap:
            (context) => showDialog<AlertDialog>(
              context: context,
              builder:
                  (context) => AlertDialog(
                    title: Text(localizations.label_kyr_card),
                    content: Image.asset(
                      'assets/images/kyr_card.jpg',
                      fit: BoxFit.contain,
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text(localizations.label_close_dialog),
                      ),
                      TextButton(
                        onPressed: () => saveImageToGallery(context),
                        child: Text(localizations.label_save_gallery),
                      ),
                    ],
                  ),
            ),
      ),
      GetStartedModel(
        color: Colors.purple,
        icon: Icons.location_on,
        title: localizations.label_find_consulate,
        subtitle: localizations.label_tap_find_consulate,
        onTap: (context) async {
          await launchConsularWebsite(context);
        },
      ),
      GetStartedModel(
        color: Colors.red,
        icon: Icons.phone,
        title: localizations.label_call_immediate_legal_help,
        subtitle: localizations.label_tap_find_consulate,
        onTap: (context) async {
          UrlLauncherHelper.tryLaunchAction(
            () => UrlLauncherHelper.launchPhone('+1-800-288-6763'),
            context,
            AppLocalizations.of(context)!.label_could_not_launch_phone,
          );
        },
      ),
      GetStartedModel(
        color: Colors.blue.shade800,
        icon: Icons.privacy_tip,
        title: localizations.label_about_privacy,
        subtitle: localizations.label_tap_about_privacy,
        onTap: (context) async {
          await launchPrivacyWebsite(context);
        },
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    // final double screenWidth = MediaQuery.of(context).size.width;
    final options = _buildOptions(localizations);

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Text(
          localizations.call_to_action_content_1,
          style: TextStyle(color: Colors.black),
        ),
        actions: const [LanguageToggleButton()],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushNamed(context, '/home');
          },
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: options.length,
        itemBuilder: (context, index) {
          final option = options[index];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Card(
              color: option.color,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 20,
                ),
                leading: Icon(option.icon, color: Colors.white),
                title: Text(
                  option.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                subtitle: Text(
                  option.subtitle,
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
                onTap: () => option.onTap(context),
              ),
            ),
          );
        },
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

  Future<void> launchConsularWebsite(BuildContext context) async {
    final localizations = AppLocalizations.of(context)!;

    await UrlLauncherHelper.tryLaunchAction(
      () => UrlLauncherHelper.launchWebsite(
        localizations.mrts_home_screen_consular_url,
      ),
      context,
      AppLocalizations.of(context)!.label_could_not_launch_website,
    );
  }

  Future<void> launchPrivacyWebsite(BuildContext context) async {
   

    await UrlLauncherHelper.tryLaunchAction(
      () => UrlLauncherHelper.launchWebsite('https://allytechllc.com/privacy'),
      context,
      AppLocalizations.of(context)!.label_could_not_launch_website,
    );
  }

  Future<void> saveImageToGallery(BuildContext context) async {
    final localizations = AppLocalizations.of(context)!;
    final status = await Permission.photos.request();
    debugPrint('Permission status: $status');

    if (status.isGranted) {
      final ByteData imageData = await rootBundle.load(
        'assets/images/kyr_card.jpg',
      );
      final Uint8List bytes = imageData.buffer.asUint8List();

      final result = await ImageGallerySaver.saveImage(
        bytes,
        quality: 100,
        name: localizations.label_kyr_card,
      );

      if (result is Map && result['isSuccess'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(localizations.label_imaged_saved)),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(localizations.label_image_not_saved)),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(localizations.label_permission_denied)),
      );
    }
  }
}
