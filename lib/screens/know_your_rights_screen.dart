import 'package:flutter/material.dart';
import 'package:right_2_stay/models/data_display_model.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/utilities/constants.dart';
import 'package:right_2_stay/widgets/custom_app_bar_widget.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
import 'package:right_2_stay/widgets/custom_drawer_widget.dart';
import 'package:right_2_stay/widgets/url_view_widget.dart';
import 'package:right_2_stay/enums/app_screen.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';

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
    final double getToolBarHeight = screenHeight * Constants.kToolbarHeight;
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
        icon: Symbols.newspaper,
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
     backgroundColor: Theme.of(context).colorScheme.onTertiaryFixed,
      appBar: CustomAppBarWidget(
        title: localizations.drawer_know_your_rights,
        getToolBarHeight: getToolBarHeight,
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
