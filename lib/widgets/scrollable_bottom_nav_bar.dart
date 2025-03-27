// import 'package:flutter/material.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
// import 'package:right_2_stay/enums/app_screen.dart'; // Ensure you import your shared enum

// class ScrollableBottomNavBar extends StatefulWidget {
//   final AppScreen currentScreen;
//   final void Function(AppScreen) onItemSelected;
//   const ScrollableBottomNavBar({
//     super.key,
//     required this.currentScreen,
//     required this.onItemSelected,
//   });

//   @override
//   State<ScrollableBottomNavBar> createState() => _ScrollableBottomNavBarState();
// }

// class _ScrollableBottomNavBarState extends State<ScrollableBottomNavBar> {
//   late final ScrollController _scrollController;

//   // Define a fixed width for each nav item.
//   static const double itemWidth = 80.0;

//   // Create a list of navigation items with GlobalKeys.
//   final List<_NavBarItem> _items = [
//     _NavBarItem(icon: Icons.home, screen: AppScreen.home),
//     _NavBarItem(icon: Icons.contact_emergency, screen: AppScreen.addContacts),
//     _NavBarItem(icon: Icons.assured_workload, screen: AppScreen.rights),
//     _NavBarItem(icon: Icons.gavel, screen: AppScreen.legal),
//     _NavBarItem(icon: Icons.manage_accounts, screen: AppScreen.resources),
//     _NavBarItem(icon: Icons.business_center, screen: AppScreen.services),
//     _NavBarItem(icon: Icons.work, screen: AppScreen.jobs),
//     _NavBarItem(icon: Icons.settings, screen: AppScreen.settings),
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _scrollController = ScrollController(initialScrollOffset: 0);
//   }

//   @override
//   void didUpdateWidget(covariant ScrollableBottomNavBar oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     if (oldWidget.currentScreen != widget.currentScreen) {
//       // debugPrint('Scrolling to ${widget.currentScreen}');
//       // Find the active nav item.
//       final activeItem = _items.firstWhere(
//         (item) => item.screen == widget.currentScreen,
//       );
//       // debugPrint('Active item: $activeItem');
//       if (activeItem.key.currentContext != null) {
//         // debugPrint('Active item context: ${activeItem.key.currentContext}');
//         // Ensure the active item is visible.
//         Scrollable.ensureVisible(
//           activeItem.key.currentContext!,
//           duration: const Duration(milliseconds: 300),
//           curve: Curves.easeInOut,
//           alignment: 0.5,
//         );
//       }
//     }
//   }

//   @override
//   void dispose() {
//     _scrollController.dispose();
//     super.dispose();
//   }

//   // Return the localized label for a given screen.
//   String _getLabelForScreen(BuildContext context, AppScreen screen) {
//     final localizations = AppLocalizations.of(context)!;
//     switch (screen) {
//       case AppScreen.home:
//         return localizations.home_title;
//       case AppScreen.addContacts:
//         return localizations.contacts_title;
//       case AppScreen.viewContacts:
//         return localizations.contacts_title;
//       case AppScreen.rights:
//         return localizations.your_rights_title;
//       case AppScreen.legal:
//         return localizations.legal_help_title;
//       case AppScreen.resources:
//         return localizations.resources_title;
//       case AppScreen.services:
//         return localizations.service_providers_title;
//       case AppScreen.jobs:
//         return localizations.find_jobs_title;
//       case AppScreen.settings:
//         return localizations.settings_title;
//       case AppScreen.getStarted:
//         return localizations.call_to_action_content_1;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final localizations = AppLocalizations.of(context)!;
//    final double screenWidth = MediaQuery.of(context).size.width;
//     return Container(
//       height: 100.0, // Adjust height as needed.
//       color: Color(0xffF8FAFC),
//       child: SingleChildScrollView(
//         controller: _scrollController,
//         scrollDirection: Axis.horizontal,
//         child: Row(
//           children:
//               _items.map((item) {
//                 final bool isActive = item.screen == widget.currentScreen;
//                 return GestureDetector(
//                   onTap: () => widget.onItemSelected(item.screen),
//                   child: Container(
//                     key: item.key, // Attach the GlobalKey here.
//                     width: itemWidth,
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 4,
//                       vertical: 8,
//                     ),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       crossAxisAlignment: CrossAxisAlignment.center,
//                       children: [
//                         Icon(
//                           item.icon,
//                           color:
//                               isActive
//                                   ? Color.fromARGB(255, 34, 104, 175)
//                                   : Color.fromARGB(255, 152, 144, 144),
//                           size: isActive ? 32 : 25,
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           _getLabelForScreen(context, item.screen),
//                           textAlign: TextAlign.center,
//                           style: TextStyle(
//                             color:
//                                 isActive
//                                     ? Color.fromARGB(255, 34, 104, 175)
//                                     : Color.fromARGB(255, 152, 144, 144),
//                             fontSize: isActive ? 14.0 : 12.0,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               }).toList(),
//         ),
//       ),
//     );
//   }
// }

// class _NavBarItem {
//   final IconData icon;
//   final AppScreen screen;
//   // Each item gets its own GlobalKey to track its context.
//   final GlobalKey key = GlobalKey();

//   _NavBarItem({required this.icon, required this.screen});
// }
