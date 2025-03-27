import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/models/drawer_item_model.dart';

class CustomDrawerWidget extends StatelessWidget {
  const CustomDrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    final List<DrawerItemModel> drawerItems = [
      DrawerItemModel(
        icon: Icons.home,
        title: localizations.drawer_home,
        route: '/home',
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
        icon: Icons.gavel,
        title: localizations.drawer_know_your_rights,
        route: '/rights',
      ),
      DrawerItemModel(
        icon: Icons.balance,
        title: localizations.drawer_legal_help,
        route: '/legal',
      ),
      DrawerItemModel(
        icon: Icons.menu_book,
        title: localizations.drawer_resources,
        route: '/resources',
      ),
      DrawerItemModel(
        icon: Icons.work,
        title: localizations.drawer_jobs,
        route: '/jobs',
      ),
      DrawerItemModel(
        icon: Icons.settings,
        title: localizations.drawer_settings,
        route: '/settings',
      ),
    ];

    return Drawer(
      child: SafeArea(
        child: ListView.builder(
          itemCount: drawerItems.length,
          itemBuilder: (context, index) {
            final item = drawerItems[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: ListTile(
                leading: Icon(item.icon),
                title: Text(item.title),
                onTap: () {
                  Navigator.pop(context); // close drawer
                  Navigator.pushNamed(context, item.route);
                },
              ),
            );
          },
        ),
      ),
    );
  }
}