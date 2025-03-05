import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:right_2_stay/bloc/navigator_cubit/navigator_app_cubit.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key, required this.currentScreen});

  /// The current active screen
  final AppScreen currentScreen;

  @override
  Widget build(BuildContext context) {
    // Build a different list of items depending on whether we're on Home.
    final List<BottomNavigationBarItem> items =
        currentScreen == AppScreen.home
            ? _buildHomeItems()
            : _buildNonHomeItems();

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
              context.read<NavigatorAppCubit>().navigateTo(AppScreen.legalHelp);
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
              context.read<NavigatorAppCubit>().navigateTo(AppScreen.legalHelp);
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

  // Build items for when on HomeScreen (do not include Home icon)
  List<BottomNavigationBarItem> _buildHomeItems() {
    debugPrint('in _buildHomeItems currentScreen: $currentScreen');
    return [
      _buildNavItem(
        screen: AppScreen.contacts,
        icon: Icons.contacts,
        label: 'Contacts',
        currentScreen: currentScreen,
      ),
      _buildNavItem(
        screen: AppScreen.knowYourRights,
        icon: Icons.info_outline,
        label: 'Your Rights',
        currentScreen: currentScreen,
      ),
      _buildNavItem(
        screen: AppScreen.legalHelp,
        icon: Icons.help_outline,
        label: 'Legal Help',
        currentScreen: currentScreen,
      ),
      _buildNavItem(
        screen: AppScreen.resources,
        icon: Icons.book,
        label: 'Resources',
        currentScreen: currentScreen,
      ),
    ];
  }

  // Build items for when NOT on HomeScreen (include Home icon at the beginning)
  List<BottomNavigationBarItem> _buildNonHomeItems() {
    debugPrint('in _buildNonHomeItems currentScreen: $currentScreen');
    return [
      _buildNavItem(
        screen: AppScreen.home,
        icon: Icons.home,
        label: 'Home',
        currentScreen: currentScreen,
      ),
      _buildNavItem(
        screen: AppScreen.contacts,
        icon: Icons.contacts,
        label: 'Contacts',
        currentScreen: currentScreen,
      ),
      _buildNavItem(
        screen: AppScreen.knowYourRights,
        icon: Icons.info_outline,
        label: 'Know Your Rights',
        currentScreen: currentScreen,
      ),
      _buildNavItem(
        screen: AppScreen.legalHelp,
        icon: Icons.help_outline,
        label: 'Legal Help',
        currentScreen: currentScreen,
      ),
      _buildNavItem(
        screen: AppScreen.resources,
        icon: Icons.book,
        label: 'Resources',
        currentScreen: currentScreen,
      ),
    ];
  }

  BottomNavigationBarItem _buildNavItem({
    required AppScreen screen,
    required IconData icon,
    required String label,
    required AppScreen currentScreen,
  }) {
    final bool isActive = screen == currentScreen;
    return BottomNavigationBarItem(
      icon: isActive ? const SizedBox.shrink() : Icon(icon),
      label: isActive ? '' : label,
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
