// ignore_for_file: avoid_string_literals_inside_widget
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:right_2_stay/utilities/constants.dart';
import 'package:right_2_stay/utilities/url_launcher_helpers.dart';
import 'package:right_2_stay/widgets/custom_app_bar_widget.dart';
import 'package:right_2_stay/widgets/custom_drawer_widget.dart';
import 'package:right_2_stay/enums/app_screen.dart';
import 'package:right_2_stay/models/get_started_model.dart';
import 'package:vision_gallery_saver/vision_gallery_saver.dart';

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
        onTap:
            (context) =>
                Navigator.pushReplacementNamed(context, '/addContacts'),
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
        onTap: (context) {
          Navigator.pushReplacementNamed(context, '/consulate');
          // UrlLauncherHelper.launchWebsite(
          //   localizations.mrts_home_screen_consular_url,
          //   context,
          // );
        },
      ),
      GetStartedModel(
        color: Colors.red,
        icon: Icons.phone,
        title: localizations.label_call_immediate_legal_help,
        subtitle: localizations.label_tap_find_consulate,
        onTap: (context) {
          UrlLauncherHelper.launchPhone('+1-800-288-6763', context);
        },
      ),
      GetStartedModel(
        color: Colors.blue.shade800,
        icon: Icons.privacy_tip,
        title: localizations.label_about_privacy,
        subtitle: localizations.label_tap_about_privacy,
        onTap: (context) {
          UrlLauncherHelper.launchWebsite(
            'https://allytechllc.com/privacy',
            context,
          );
        },
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    // final double buttonSize = screenWidth * 0.30;
    double iconSize = screenWidth * 0.055;
    iconSize = iconSize.clamp(18.0, 26.0);
    final options = _buildOptions(localizations);
    final double getToolBarHeight = screenHeight * Constants.kToolbarHeight;
    return Scaffold(
      appBar: CustomAppBarWidget(
        title: localizations.call_to_action_content_1,
        getToolBarHeight: getToolBarHeight,
      ),
      drawer: const CustomDrawerWidget(),
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/nature_background.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: options.length,
            itemBuilder: (context, index) {
              final option = options[index];
              return Padding(
                padding: EdgeInsets.fromLTRB(
                  screenWidth * 0.02, // left
                  screenHeight * 0.02, // top
                  screenWidth * 0.02, // right
                  MediaQuery.of(context).viewInsets.bottom +
                      16.0, // dynamic bottom padding
                ),
                child: Card(
                  elevation: 3,
                  shadowColor: Theme.of(context).colorScheme.onSurface,
                  color: option.color,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: BorderSide(
                      color: Theme.of(context).colorScheme.onSurface,
                      width: 1,
                    ),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(8.0),
                    leading: Icon(
                      option.icon,
                      color: Theme.of(context).colorScheme.surface,
                      size: iconSize * 1.5,
                    ),
                    title: Text(
                      option.title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: Theme.of(context).colorScheme.surface,
                      ),
                      softWrap: true,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                    ),
                    subtitle: Text(
                      option.subtitle,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: Theme.of(context).colorScheme.surface,
                      ),
                      softWrap: true,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                    ),
                    onTap: () => option.onTap(context),
                    trailing: Icon(
                      Icons.chevron_right,
                      color: Theme.of(context).colorScheme.surface,
                      size: iconSize * 1.5,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
      // bottomNavigationBar: BottomNavBarWithRouting(
      //   currentScreen: BottomNavScreen.home,
      // ),
    );
  }

  Future<void> launchConsularWebsite(BuildContext context) async {
    final localizations = AppLocalizations.of(context)!;

    () => UrlLauncherHelper.launchWebsite(
      localizations.mrts_home_screen_consular_url,
      context,
    );
  }

  Future<void> launchPrivacyWebsite(BuildContext context) async {
    () => UrlLauncherHelper.launchWebsite(
      'https://allytechllc.com/privacy',
      context,
    );
  }

  Future<void> saveImageToGallery(BuildContext context) async {
    final localizations = AppLocalizations.of(context)!;
    final status = await Permission.photos.request();
    // debugPrint('Permission status: $status');

    if (status.isGranted) {
      final ByteData imageData = await rootBundle.load(
        'assets/images/kyr_card.jpg',
      );
      final Uint8List bytes = imageData.buffer.asUint8List();

      final result = await VisionGallerySaver.saveImage(
        bytes,
        quality: 100,
        name: localizations.label_kyr_card,
      );

      if (result['isSuccess'] == true) {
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
