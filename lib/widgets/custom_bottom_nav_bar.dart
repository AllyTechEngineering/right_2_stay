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

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key, required this.currentScreen});
  final AppScreen currentScreen;

  // Map an AppScreen value to an index for the BottomNavigationBar.
  int _mapScreenToIndex(AppScreen screen) {
    switch (screen) {
      case AppScreen.home:
        return 0;
      case AppScreen.contacts:
        return 1;
      case AppScreen.rights:
        return 2;
      case AppScreen.legal:
        return 3;
      case AppScreen.resources:
        return 4;
      case AppScreen.services:
        return 5;
      case AppScreen.jobs:
        return 6;
      case AppScreen.settings:
        return 7;
    }
  }

  // Map an index back to an AppScreen value.
  AppScreen _mapIndexToScreen(int index) {
    switch (index) {
      case 0:
        return AppScreen.home;
      case 1:
        return AppScreen.contacts;
      case 2:
        return AppScreen.rights;
      case 3:
        return AppScreen.legal;
      case 4:
        return AppScreen.resources;
      case 5:
        return AppScreen.services;
      case 6:
        return AppScreen.jobs;
      case 7:
        return AppScreen.settings;
      default:
        return AppScreen.home;
    }
  }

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

  // Map an AppScreen value to its corresponding named route.
  String _getRouteForScreen(AppScreen screen) {
    switch (screen) {
      case AppScreen.home:
        return '/home';
      case AppScreen.contacts:
        return '/contacts';
      case AppScreen.rights:
        return '/rights';
      case AppScreen.legal:
        return '/legal';
      case AppScreen.resources:
        return '/resources';
      case AppScreen.services:
        return '/services';
      case AppScreen.jobs:
        return '/jobs';
      case AppScreen.settings:
        return '/settings';
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    final int currentIndex = _mapScreenToIndex(currentScreen);

    final List<BottomNavigationBarItem> items = [
      BottomNavigationBarItem(
        icon: const Icon(Icons.home),
        label: _getLabelForScreen(context, AppScreen.home),
      ),
      BottomNavigationBarItem(
        icon: const Icon(Icons.contact_emergency),
        label: _getLabelForScreen(context, AppScreen.contacts),
      ),
      BottomNavigationBarItem(
        icon: const Icon(Icons.balance),
        label: _getLabelForScreen(context, AppScreen.rights),
      ),
      BottomNavigationBarItem(
        icon: const Icon(Icons.gavel),
        label: _getLabelForScreen(context, AppScreen.legal),
      ),
      BottomNavigationBarItem(
        icon: const Icon(Icons.book),
        label: _getLabelForScreen(context, AppScreen.resources),
      ),
      BottomNavigationBarItem(
        icon: const Icon(Icons.business_center),
        label: _getLabelForScreen(context, AppScreen.services),
      ),
      BottomNavigationBarItem(
        icon: const Icon(Icons.work),
        label: _getLabelForScreen(context, AppScreen.jobs),
      ),
    ];

    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: currentIndex,
      onTap: (index) {
        final selectedScreen = _mapIndexToScreen(index);
        final route = _getRouteForScreen(selectedScreen);
        // Navigator.pushNamed(context, route);
        Navigator.pushNamedAndRemoveUntil(
          context,
          route,
          (route) => route.isFirst,
        );
      },
      items: items,
    );
  }
}
