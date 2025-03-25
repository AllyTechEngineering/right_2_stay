import 'package:flutter/material.dart';
import 'package:right_2_stay/models/card_detail_model.dart';
import 'package:right_2_stay/models/data_display_model.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:right_2_stay/utilities/url_launcher_helpers.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';
import 'package:right_2_stay/widgets/scrollable_bottom_nav_bar.dart';
import 'package:right_2_stay/widgets/url_view_widget.dart';
import 'package:right_2_stay/enums/app_screen.dart';

class KnowYourRightsScreen extends StatefulWidget {
  const KnowYourRightsScreen({super.key});

  @override
  State<KnowYourRightsScreen> createState() => _KnowYourRightsScreenState();
}

class _KnowYourRightsScreenState extends State<KnowYourRightsScreen> {
  AppScreen currentScreen = AppScreen.rights;
  // static final String youHaveRights = loremIpsum(paragraphs: 2, words: 100);
  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    
    final List<DataDisplayModel> rights = [
      DataDisplayModel(
        title: localizations.detained_ice_text,
        urlString: localizations.detained_url_text,
        icon: Icons.gavel,
      ),
      DataDisplayModel(
        title: localizations.mass_deportation_text,
        urlString: localizations.mass_deportation_url_text,
        icon: Icons.warning,
      ),
      DataDisplayModel(
        title: localizations.ice_encounter_text,
        icon: Icons.policy,
        urlString: localizations.ice_encounter_url_text,
      ),
      DataDisplayModel(
        title: localizations.immigration_scams_text,
        icon: Icons.report,
        urlString: localizations.immigration_scams_url_text,
      ),
      DataDisplayModel(
        title: localizations.plan_deportation_text,
        icon: Icons.event_note,
        urlString: localizations.plan_deportation_url_text,
      ),
      DataDisplayModel(
        title: localizations.parole_in_place_text,
        icon: Icons.gavel_rounded,
        urlString: localizations.parole_in_place_url_text,
      ),
      DataDisplayModel(
        title: localizations.daca_faq_text,
        icon: Icons.question_answer,
        urlString: localizations.daca_faq_url_text,
      ),
      DataDisplayModel(
        title: localizations.asylum_tps_text,
        urlString: localizations.asylum_tps_url_text,
        icon: Icons.shield,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Text(localizations.your_rights_title),
        actions: const [LanguageToggleButton()],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushNamed(context, '/home');
          },
        ),
      ),
      body: Stack(
        children: [
          // Background image fills the entire body.
          // Positioned.fill(
          //   child: Image.asset(
          //     'assets/images/statue_liberty.png',
          //     fit: BoxFit.cover,
          //   ),
          // ),
          UrlViewWidget(rights: rights),
        ],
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
}

class DetailListViewWidget extends StatelessWidget {
  const DetailListViewWidget({super.key, required this.rights});

  final List<CardDetailModel> rights;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: rights.length,
      itemBuilder: (context, index) {
        final item = rights[index];
        return Card(
          margin: const EdgeInsets.all(8.0),
          child: Container(
            decoration: CustomDecorations.gradientContainer(isActive: true),
            child: ListTile(
              leading: Icon(item.icon, size: 40,color: Colors.black,),
              title: Text(
                item.title,
                style: const TextStyle(
                  fontSize: 16.0,
                  color: Colors.black,
                  fontFamily: 'OpenSans',
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                item.subtitle,
                style: const TextStyle(
                  fontSize: 16.0,
                  color: Colors.black,
                  fontFamily: 'OpenSans',
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: const Icon(Icons.chevron_right,color: Colors.black,),
              onTap: () async {
                await UrlLauncherHelper.tryLaunchAction(
                  () => UrlLauncherHelper.launchWebsite(item.content),
                  context,
                  'Could not launch website',
                );
              },
            ),
          ),
        );
      },
    );
  }
}
