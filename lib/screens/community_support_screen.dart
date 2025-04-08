import 'package:flutter/material.dart';
import 'package:right_2_stay/models/category_model.dart';
import 'package:right_2_stay/utilities/constants.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:right_2_stay/widgets/community_cat_list.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/widgets/custom_alert_dialog.dart';
import 'package:right_2_stay/widgets/custom_app_bar_widget.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
import 'package:right_2_stay/widgets/custom_drawer_widget.dart';
import 'package:right_2_stay/enums/app_screen.dart';

import '../utilities/url_launcher_helpers.dart';

class CommunitySupportScreen extends StatefulWidget {
  const CommunitySupportScreen({super.key});

  @override
  State<CommunitySupportScreen> createState() => _CommunitySupportScreenState();
}

class _CommunitySupportScreenState extends State<CommunitySupportScreen> {
  AppScreen currentScreen = AppScreen.resources;
  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    // final double buttonSize = screenWidth * 0.30;
    double iconSize = screenWidth * 0.055;
    iconSize = iconSize.clamp(18.0, 26.0);
    final double getToolBarHeight = screenHeight * Constants.kToolbarHeight;
    final List<CategoryModel> category = CommunityCatList.getCategory(context);
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.onTertiaryFixed,
      appBar: CustomAppBarWidget(
        title: localizations.community_support_title,
        getToolBarHeight: getToolBarHeight,
      ),
      drawer: const CustomDrawerWidget(),
      body: SafeArea(
        child: ListView.builder(
          itemCount: category.length,
          itemBuilder: (context, index) {
            final item = category[index];
            return Padding(
              padding: EdgeInsets.symmetric(
                vertical: screenHeight * 0.01,
                horizontal: screenWidth * 0.02,
              ),
              child: Card(
                margin: const EdgeInsets.all(8.0),
                child: Container(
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
                  child: ListTile(
                    leading: Icon(item.icon, size: iconSize * 1.5),
                    title: Text(
                      item.title,
                      style: Theme.of(context).textTheme.titleMedium,
                      softWrap: true, // Ensures text wraps properly
                      maxLines: null,
                      overflow: TextOverflow.visible,
                      textAlign: TextAlign.left,
                    ),
                    trailing: Icon(Icons.chevron_right, size: iconSize * 1.5),
                    onTap: () {
                      if (item.urlString != null) {
                        UrlLauncherHelper.launchWebsite(
                          item.urlString!,
                          context,
                        );
                      } else {
                        showDialog<CustomAlertDialog>(
                          context: context,
                          builder:
                              (context) => CustomAlertDialog(
                                title: item.title,
                                content: item.content,
                                onOkPressed: () => Navigator.of(context).pop(),
                              ),
                        );
                      }
                    },
                  ),
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(
        currentScreen: AppScreen.jobs,
      ),
    );
  }
}
