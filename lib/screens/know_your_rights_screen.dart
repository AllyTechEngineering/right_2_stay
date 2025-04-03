import 'package:flutter/material.dart';
import 'package:right_2_stay/models/card_detail_model.dart';
import 'package:right_2_stay/models/data_display_model.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:right_2_stay/utilities/url_launcher_helpers.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
import 'package:right_2_stay/widgets/custom_drawer_widget.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';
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
    final double screenHeight = MediaQuery.of(context).size.height;
    // final double buttonSize = screenWidth * 0.30;
    double iconSize = screenWidth * 0.055;
    iconSize = iconSize.clamp(18.0, 26.0);

    final List<DataDisplayModel> rights = [
      DataDisplayModel(
        title: localizations.disclaimer_title,
        icon: Icons.info_outline,
        content: localizations.disclaimer_content,
        urlString: null,
      ),
      DataDisplayModel(
        title: localizations.kyr_news_title,
        content: '',
        urlString: localizations.kyr_new_url,
        icon: Icons.verified_user,
      ),
      DataDisplayModel(
        title: localizations.kyr_in_your_home_title,
        content: '',
        urlString: localizations.kyr_in_your_home_url,
        icon: Icons.verified_user,
      ),
      DataDisplayModel(
        title: localizations.kyr_outside_your_home_title,
        content: '',
        urlString: localizations.kyr_outside_your_home_url,
        icon: Icons.travel_explore,
      ),
      DataDisplayModel(
        title: localizations.detained_ice_text,
        content: '',
        urlString: localizations.detained_url_text,
        icon: Icons.gavel,
      ),
      DataDisplayModel(
        title: localizations.mass_deportation_text,
        content: '',
        urlString: localizations.mass_deportation_url_text,
        icon: Icons.warning,
      ),
      DataDisplayModel(
        title: localizations.ice_encounter_text,
        content: '',
        icon: Icons.policy,
        urlString: localizations.ice_encounter_url_text,
      ),
      DataDisplayModel(
        title: localizations.immigration_scams_text,
        content: '',
        icon: Icons.report,
        urlString: localizations.immigration_scams_url_text,
      ),
      DataDisplayModel(
        title: localizations.plan_deportation_text,
        content: '',
        icon: Icons.event_note,
        urlString: localizations.plan_deportation_url_text,
      ),
      DataDisplayModel(
        title: localizations.parole_in_place_text,
        content: '',
        icon: Icons.gavel_rounded,
        urlString: localizations.parole_in_place_url_text,
      ),
      DataDisplayModel(
        title: localizations.daca_faq_text,
        content: '',
        icon: Icons.question_answer,
        urlString: localizations.daca_faq_url_text,
      ),
      DataDisplayModel(
        title: localizations.asylum_tps_text,
        content: '',
        urlString: localizations.asylum_tps_url_text,
        icon: Icons.shield,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: screenHeight * 0.10,
        title: Text(
          localizations.drawer_know_your_rights,
          softWrap: true,
          textAlign: TextAlign.center,
          maxLines: null,
          overflow: TextOverflow.visible,
        ),
        actions: const [LanguageToggleButton()],
      ),
      drawer: const CustomDrawerWidget(),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(screenWidth * 0.02),
          child: UrlViewWidget(rights: rights),
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(
        currentScreen: AppScreen.rights,
      ),
    );
  }
}

class DetailListViewWidget extends StatelessWidget {
  const DetailListViewWidget({super.key, required this.rights});

  final List<CardDetailModel> rights;

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    // final double screenHeight = MediaQuery.of(context).size.height;
    // final double buttonSize = screenWidth * 0.30;
    double iconSize = screenWidth * 0.055;
    iconSize = iconSize.clamp(18.0, 26.0);
    return ListView.builder(
      itemCount: rights.length,
      itemBuilder: (context, index) {
        final item = rights[index];
        return Card(
          margin: EdgeInsets.all(screenWidth * 0.02),
          child: Container(
            decoration: CustomDecorations.gradientContainer(isActive: true),
            child: ListTile(
              leading: Icon(item.icon, size: iconSize, color: Colors.black),
              title: Text(
                item.title,
                style: Theme.of(context).textTheme.titleMedium,
                softWrap: true,
                maxLines: null,
                overflow: TextOverflow.visible,
                textAlign: TextAlign.left,
              ),
              subtitle: Text(
                item.subtitle,
                style: Theme.of(context).textTheme.titleMedium,
                softWrap: true,
                maxLines: null,
                overflow: TextOverflow.visible,
                textAlign: TextAlign.left,
              ),
              trailing: Icon(
                Icons.chevron_right,
                size: iconSize * 1.5,
                color: Colors.black,
              ),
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
