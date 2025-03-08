import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:right_2_stay/bloc/navigator_cubit/navigator_app_cubit.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key, required this.currentScreen});

  /// The current active screen
  final AppScreen currentScreen;

  @override
  Widget build(BuildContext context) {
    // Build a different list of items depending on whether we're on Home.
    final List<BottomNavigationBarItem> items =
        currentScreen == AppScreen.home
            ? _buildHomeItems(context)
            : _buildNonHomeItems(context);

    return BottomNavigationBar(
      backgroundColor: Theme.of(context).primaryColor,
      type: BottomNavigationBarType.fixed,
      currentIndex: _getActiveIndex(items),
      onTap: (index) {
        // Handle tap based on which list is used.
        if (currentScreen == AppScreen.home) {
          // Items: Contacts, Know Your Rights, Legal Help, Resources.
          switch (index) {
            case 0:
              context.read<NavigatorAppCubit>().navigateTo(AppScreen.contacts);
              break;
            case 1:
              context.read<NavigatorAppCubit>().navigateTo(
                AppScreen.knowYourRights,
              );
              break;
            case 2:
              context.read<NavigatorAppCubit>().navigateTo(AppScreen.services);
              break;
            case 3:
              context.read<NavigatorAppCubit>().navigateTo(AppScreen.resources);
              break;
          }
        } else {
          // Items: Home, Contacts, Know Your Rights, Legal Help, Resources.
          switch (index) {
            case 0:
              context.read<NavigatorAppCubit>().navigateTo(AppScreen.home);
              break;
            case 1:
              context.read<NavigatorAppCubit>().navigateTo(AppScreen.contacts);
              break;
            case 2:
              context.read<NavigatorAppCubit>().navigateTo(
                AppScreen.knowYourRights,
              );
              break;
            case 3:
              context.read<NavigatorAppCubit>().navigateTo(AppScreen.services);
              break;
            case 4:
              context.read<NavigatorAppCubit>().navigateTo(AppScreen.resources);
              break;
          }
        }
      },
      items: items,
    );
  }

  // Helper method to get the translated label for a given screen.
  String _getLabelForScreen(BuildContext context, AppScreen screen) {
    final localizations = AppLocalizations.of(context)!;
    switch (screen) {
      case AppScreen.home:
        return localizations.home_title;
      case AppScreen.contacts:
        return localizations.contacts_title;
      case AppScreen.knowYourRights:
        return localizations.your_rights_title;
      case AppScreen.services:
        return localizations.service_providers_title;
      case AppScreen.resources:
        return localizations.resources_title;
      default:
        return '';
    }
  }

  // Build items for when on HomeScreen (do not include Home icon)
  List<BottomNavigationBarItem> _buildHomeItems(BuildContext context) {
    debugPrint('in _buildHomeItems currentScreen: $currentScreen');
    return [
      _buildNavItem(
        context,
        screen: AppScreen.contacts,
        icon: Icons.contacts,
        currentScreen: currentScreen,
      ),
      _buildNavItem(
        context,
        screen: AppScreen.knowYourRights,
        icon: Icons.info_outline,
        currentScreen: currentScreen,
      ),
      _buildNavItem(
        context,
        screen: AppScreen.services,
        icon: Icons.help_outline,
        currentScreen: currentScreen,
      ),
      _buildNavItem(
        context,
        screen: AppScreen.resources,
        icon: Icons.book,
        currentScreen: currentScreen,
      ),
    ];
  }

  // Build items for when NOT on HomeScreen (include Home icon at the beginning)
  List<BottomNavigationBarItem> _buildNonHomeItems(BuildContext context) {
    debugPrint('in _buildNonHomeItems currentScreen: $currentScreen');
    return [
      _buildNavItem(
        context,
        screen: AppScreen.home,
        icon: Icons.home,
        currentScreen: currentScreen,
      ),
      _buildNavItem(
        context,
        screen: AppScreen.contacts,
        icon: Icons.contacts,
        currentScreen: currentScreen,
      ),
      _buildNavItem(
        context,
        screen: AppScreen.knowYourRights,
        icon: Icons.info_outline,
        currentScreen: currentScreen,
      ),
      _buildNavItem(
        context,
        screen: AppScreen.services,
        icon: Icons.help_outline,
        currentScreen: currentScreen,
      ),
      _buildNavItem(
        context,
        screen: AppScreen.resources,
        icon: Icons.book,
        currentScreen: currentScreen,
      ),
    ];
  }

  BottomNavigationBarItem _buildNavItem(
    BuildContext context, {
    required AppScreen screen,
    required IconData icon,
    required AppScreen currentScreen,
  }) {
    final bool isActive = screen == currentScreen;
    final String label = isActive ? '' : _getLabelForScreen(context, screen);
    return BottomNavigationBarItem(
      icon: isActive ? const SizedBox.shrink() : Icon(icon),
      label: label,
    );
  }

  /// Determines the active index by finding the first item with an empty label.
  /// If no item is active, defaults to 0.
  int _getActiveIndex(List<BottomNavigationBarItem> items) {
    for (int i = 0; i < items.length; i++) {
      if (items[i].label == '') return i;
    }
    return 0;
  }
}
