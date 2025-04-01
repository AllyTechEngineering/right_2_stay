import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/models/drawer_item_model.dart';
// import 'package:right_2_stay/contants/service_provider_categories.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';

class CustomDrawerWidget extends StatelessWidget {
  const CustomDrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    // Manually defined items that do NOT use arguments
    final List<DrawerItemModel> staticDrawerItems = [
      DrawerItemModel(
        icon: Icons.home,
        title: localizations.drawer_home,
        route: '/home',
      ),
      DrawerItemModel(
        icon: Icons.balance,
        title: localizations.drawer_legal_help,
        route: '/viewResources',
        argument: 'legal',
      ),
      DrawerItemModel(
        icon: Icons.contacts,
        title: localizations.drawer_add_contacts,
        route: '/addContacts',
      ),
      DrawerItemModel(
        icon: Icons.visibility,
        title: localizations.drawer_view_contacts,
        route: '/viewContacts',
      ),
      DrawerItemModel(
        icon: Icons.favorite_outline,
        title: localizations.healthcare_title,
        route: '/healthcare',
      ),
      DrawerItemModel(
        icon: Icons.language,
        title: localizations.drawer_consulate,
        route: '/consulate',
      ),
      DrawerItemModel(
        icon: Icons.people,
        title: localizations.community_support_title,
        route: '/community',
      ),
      DrawerItemModel(
        icon: Icons.settings,
        title: localizations.drawer_settings,
        route: '/settings',
      ),
    ];

    // Service provider category items built from constants list
    // final List<DrawerItemModel> categoryDrawerItems =
    //     kServiceProviderCategories.map((category) {
    //       final localizedTitle = _getLocalizedTitle(localizations, category);
    //       final icon = _getCategoryIcon(category);

    //       return DrawerItemModel(
    //         icon: icon,
    //         title: localizedTitle,
    //         route: '/viewResources',
    //         argument: category,
    //       );
    //     }).toList();

    // final allDrawerItems = [...staticDrawerItems, ...categoryDrawerItems];

    return Drawer(
      child: SafeArea(
        child: ListView.builder(
          itemCount: staticDrawerItems.length,
          itemBuilder: (context, index) {
            final item = staticDrawerItems[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: Container(
                decoration: CustomDecorations.gradientContainer(isActive: true),
                child: ListTile(
                  leading: Icon(item.icon),
                  title: Text(
                    item.title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  onTap: () {
                    Navigator.pop(context);

                    final currentRoute = ModalRoute.of(context)?.settings.name;
                    if (currentRoute == item.route) return;

                    if (item.argument != null) {
                      Navigator.pushReplacementNamed(
                        context,
                        item.route,
                        arguments: item.argument,
                      );
                    } else {
                      Navigator.pushReplacementNamed(context, item.route);
                    }
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  /// Maps category strings to localized titles
  // String _getLocalizedTitle(AppLocalizations localizations, String category) {
  //   switch (category) {
  //     case 'legal':
  //       return localizations.drawer_legal_help;
  //     case 'consulate':
  //       return localizations.drawer_consulate;
  //     case 'benefits':
  //       return localizations.drawer_benefits;
  //     case 'travel':
  //       return localizations.drawer_travel;
  //     case 'housing':
  //       return localizations.drawer_housing;
  //     case 'jobs':
  //       return localizations.drawer_jobs;
  //     case 'immigration':
  //       return localizations.drawer_immigration;
  //     case 'education':
  //       return localizations.drawer_education;
  //     case 'transportation':
  //       return localizations.drawer_transportation;
  //     default:
  //       return category;
  //   }
  // }

  /// Maps category strings to icons
  // IconData _getCategoryIcon(String category) {
  //   switch (category) {
  //     case 'legal':
  //       return Icons.gavel;
  //     case 'food':
  //       return Icons.restaurant;
  //     case 'consulate':
  //       return Icons.flag;
  //     case 'benefits':
  //       return Icons.balance;
  //     case 'travel':
  //       return Icons.flight_takeoff;
  //     case 'housing':
  //       return Icons.home_work;
  //     case 'jobs':
  //       return Icons.work;
  //     case 'immigration':
  //       return Icons.person_search;
  //     case 'healthcare':
  //       return Icons.health_and_safety;
  //     case 'education':
  //       return Icons.school;
  //     case 'transportation':
  //       return Icons.emoji_transportation;
  //     default:
  //       return Icons.help;
  //   }
  // }
}
