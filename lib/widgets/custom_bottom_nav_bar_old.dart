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
      type: BottomNavigationBarType.fixed,
      currentIndex: _getActiveIndex(items),
      onTap: (index) {
        // Handle tap based on which list is used.
        if (currentScreen == AppScreen.home) {
          // Items: Contacts, Know Your Rights, Legal Help, Resources.
          switch (index) {
            case 0:
              context.read<NavigatorAppCubit>().navigateTo(AppScreen.home);
              break;
            case 1:
              context.read<NavigatorAppCubit>().navigateTo(
                AppScreen.knowYourRights,
              );
              break;
            case 2:
              context.read<NavigatorAppCubit>().navigateTo(AppScreen.legalHelp);
              break;
            case 3:
              context.read<NavigatorAppCubit>().navigateTo(
                AppScreen.healthCare,
              );
              break;
            case 4:
              context.read<NavigatorAppCubit>().navigateTo(
                AppScreen.immigrationHelp,
              );
              break;
          }
        } else {
          // Items: Home, Contacts, Know Your Rights, Services, Resources.
          switch (index) {
            case 0:
              context.read<NavigatorAppCubit>().navigateTo(AppScreen.home);
              break;
            case 1:
              context.read<NavigatorAppCubit>().navigateTo(
                AppScreen.knowYourRights,
              );
              break;
            case 2:
              context.read<NavigatorAppCubit>().navigateTo(AppScreen.legalHelp);
              break;
            case 3:
              context.read<NavigatorAppCubit>().navigateTo(
                AppScreen.healthCare,
              );
              break;
            case 4:
              context.read<NavigatorAppCubit>().navigateTo(
                AppScreen.immigrationHelp,
              );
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
      case AppScreen.knowYourRights:
        return localizations.your_rights_title;
      case AppScreen.legalHelp:
        return localizations.legal_help_title;
      case AppScreen.healthCare:
        return localizations.healthcare_title;
      case AppScreen.immigrationHelp:
        return localizations.immigration_help_title;
      default:
        return '';
    }
  }

  // Build items for when on HomeScreen (do not include Home icon)
  List<BottomNavigationBarItem> _buildHomeItems(BuildContext context) {
    return [
      _buildNavItem(
        context,
        screen: AppScreen.home,
        icon: Icons.home,
        currentScreen: currentScreen,
      ),
      _buildNavItem(
        context,
        screen: AppScreen.knowYourRights,
        icon: Icons.balance,
        currentScreen: currentScreen,
      ),
      _buildNavItem(
        context,
        screen: AppScreen.legalHelp,
        icon: Icons.gavel,
        currentScreen: currentScreen,
      ),
      _buildNavItem(
        context,
        screen: AppScreen.healthCare,
        icon: Icons.local_hospital,
        currentScreen: currentScreen,
      ),
      _buildNavItem(
        context,
        screen: AppScreen.immigrationHelp,
        icon: Icons.how_to_reg,
        currentScreen: currentScreen,
      ),
    ];
  }

  // Build items for when NOT on HomeScreen (include Home icon at the beginning)
  List<BottomNavigationBarItem> _buildNonHomeItems(BuildContext context) {
    return [
      _buildNavItem(
        context,
        screen: AppScreen.home,
        icon: Icons.home,
        currentScreen: currentScreen,
      ),
      _buildNavItem(
        context,
        screen: AppScreen.knowYourRights,
        icon: Icons.balance,
        currentScreen: currentScreen,
      ),
      _buildNavItem(
        context,
        screen: AppScreen.legalHelp,
        icon: Icons.gavel,
        currentScreen: currentScreen,
      ),
      _buildNavItem(
        context,
        screen: AppScreen.healthCare,
        icon: Icons.local_hospital,
        currentScreen: currentScreen,
      ),
      _buildNavItem(
        context,
        screen: AppScreen.immigrationHelp,
        icon: Icons.how_to_reg,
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
    final String label = _getLabelForScreen(context, screen);
    return BottomNavigationBarItem(
  
      // icon: isActive ? const SizedBox.shrink() : Icon(icon),
      icon: Icon(
        icon,
        color: isActive ? Colors.blue : Colors.grey,
        size: isActive ? 30 : 24,
      ),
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
