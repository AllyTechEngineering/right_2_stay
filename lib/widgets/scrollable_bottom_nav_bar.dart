import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/enums/app_screen.dart';

class ScrollableBottomNavBar extends StatefulWidget {
  final AppScreen currentScreen;
  final Function(AppScreen) onItemSelected;
  const ScrollableBottomNavBar({
    super.key,
    required this.currentScreen,
    required this.onItemSelected,
  });

  @override
  State<ScrollableBottomNavBar> createState() => _ScrollableBottomNavBarState();
}

class _ScrollableBottomNavBarState extends State<ScrollableBottomNavBar> {
  late final ScrollController _scrollController;
  // Assume each nav item has an approximate width of 80.
  static const double itemWidth = 40.0;
  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController(initialScrollOffset: 0);
  }

  @override
  void didUpdateWidget(covariant ScrollableBottomNavBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    debugPrint('widget: ${widget.currentScreen}');
    debugPrint('oldWidget: ${oldWidget.currentScreen}');
    if (oldWidget.currentScreen != widget.currentScreen) {
      // Compute index of the active item.
      final int index = _mapScreenToIndex(widget.currentScreen);
      // Get the screen width.
      final double screenWidth = MediaQuery.of(context).size.width;
      // Calculate the target offset so that the active item is centered.
      final double targetOffset =
          index * itemWidth - (screenWidth - itemWidth) / 2;
      final double clampedOffset = targetOffset.clamp(
        0.0,
        _scrollController.position.maxScrollExtent,
      );
      // Animate to the target offset.
      _scrollController.animateTo(
        clampedOffset,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // Map an AppScreen value to an index.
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
      height: 100.0, // Adjust height as needed.
      color:
          Theme.of(context).bottomNavigationBarTheme.backgroundColor ??
          Colors.blue, // fallback color
      child: SingleChildScrollView(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        child: Row(
          children:
              items.map((item) {
                final bool isActive = item.screen == widget.currentScreen;
                // debugPrint('isActive: $isActive');
                return GestureDetector(
                  onTap: () => widget.onItemSelected(item.screen),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 8,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          item.icon,
                          color: isActive ? Colors.blue : Colors.grey,
                          size: isActive ? 30 : 24,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _getLabelForScreen(context, item.screen),
                          style: TextStyle(
                            color: isActive ? Colors.blue : Colors.grey,
                            fontSize: isActive ? 14.0 : 12.0,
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
