// ignore_for_file: avoid_string_literals_inside_widget
import 'package:flutter/material.dart';
import 'package:right_2_stay/models/category_model.dart';
import 'package:right_2_stay/utilities/constants.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:right_2_stay/widgets/consulate_cat_list.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/widgets/custom_alert_dialog.dart';
import 'package:right_2_stay/widgets/custom_app_bar_widget.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
import 'package:right_2_stay/widgets/custom_drawer_widget.dart';
import 'package:right_2_stay/enums/app_screen.dart';

import '../utilities/url_launcher_helpers.dart';

class ConsulateScreen extends StatefulWidget {
  const ConsulateScreen({super.key});

  @override
  State<ConsulateScreen> createState() => _ConsulateScreenState();
}

class _ConsulateScreenState extends State<ConsulateScreen> {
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
    final List<CategoryModel> category = ConsulateCatList.getCategory(context);
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.onTertiaryFixed,
      appBar: CustomAppBarWidget(
        title: localizations.drawer_consulate,
        getToolBarHeight: getToolBarHeight,
      ),
      drawer: const CustomDrawerWidget(),
      body: SafeArea(
        child: ListView.builder(
          padding: EdgeInsets.fromLTRB(
            screenWidth * 0.02, // left
            screenHeight * 0.02, // top
            screenWidth * 0.02, // right
            MediaQuery.of(context).viewInsets.bottom +
                16.0, // dynamic bottom padding
          ),
          itemCount: category.length,
          itemBuilder: (context, index) {
            final item = category[index];
            return Card(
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
                    debugPrint('Tapped on ${item.title}');
                    if (item.urlString != null) {
                      UrlLauncherHelper.launchWebsite(item.urlString!, context);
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
