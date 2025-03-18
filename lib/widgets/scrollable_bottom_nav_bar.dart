import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

/// Define an enum to represent the available screens.
enum AppScreen {
  home,
  contacts,
  rights,
  legal,
  resources,
  services,
  jobs,
  settings,
}

class ScrollableBottomNavBar extends StatelessWidget {
  final AppScreen currentScreen;
  final Function(AppScreen) onItemSelected;
  const ScrollableBottomNavBar({
    super.key,
    required this.currentScreen,
    required this.onItemSelected,
  });

  // Return the label for a given screen.
  String _getLabelForScreen(BuildContext context, AppScreen screen) {
    final localizations = AppLocalizations.of(context)!;
    switch (screen) {
      case AppScreen.home:
        return localizations.home_title;
      case AppScreen.contacts:
        return localizations.contacts_title;
      case AppScreen.rights:
        return localizations.your_rights_title;
      case AppScreen.legal:
        return localizations.legal_help_title;
      case AppScreen.resources:
        return localizations.resources_title;
      case AppScreen.services:
        return localizations.service_providers_title;
      case AppScreen.jobs:
        return localizations.find_jobs_title;
      case AppScreen.settings:
        return localizations.settings_title;
    }
  }

  @override
  Widget build(BuildContext context) {
    // List of items for the nav bar.
    final List<_NavBarItem> items = [
      _NavBarItem(icon: Icons.home, screen: AppScreen.home),
      _NavBarItem(icon: Icons.contacts, screen: AppScreen.contacts),
      _NavBarItem(icon: Icons.gavel, screen: AppScreen.rights),
      _NavBarItem(icon: Icons.balance, screen: AppScreen.legal),
      _NavBarItem(icon: Icons.book, screen: AppScreen.resources),
      _NavBarItem(icon: Icons.business_center, screen: AppScreen.services),
      _NavBarItem(icon: Icons.work, screen: AppScreen.jobs),
      _NavBarItem(icon: Icons.settings, screen: AppScreen.settings),
    ];

    return Container(
      height: 60, // Adjust height as needed.
      color: Theme.of(context).bottomNavigationBarTheme.backgroundColor ??
          Colors.blue, // fallback color
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: items.map((item) {
            final bool isActive = item.screen == currentScreen;
            return GestureDetector(
              onTap: () => onItemSelected(item.screen),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      item.icon,
                      color: isActive ? Colors.white : Colors.grey,
                      size: isActive ? 30 : 24,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _getLabelForScreen(context, item.screen),
                      style: TextStyle(
                        color: isActive ? Colors.white : Colors.grey,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}
class _NavBarItem {
  final IconData icon;
  final AppScreen screen;

  _NavBarItem({required this.icon, required this.screen});
}
