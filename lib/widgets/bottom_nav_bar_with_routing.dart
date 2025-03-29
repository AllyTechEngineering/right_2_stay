import 'package:flutter/material.dart';
import 'package:right_2_stay/enums/bottom_nav_screen.dart';

class BottomNavBarWithRouting extends StatelessWidget {
  final BottomNavScreen currentScreen;

  const BottomNavBarWithRouting({super.key, required this.currentScreen});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: _indexFromScreen(currentScreen),
      onTap: (index) {
        //debugPrint('Tapped on item $index');
        final selected = _screenFromIndex(index);
        if (selected == currentScreen) return;

        switch (selected) {
          case BottomNavScreen.home:
            Navigator.pushReplacementNamed(context, '/home');
            break;
          case BottomNavScreen.addContacts:
            Navigator.pushReplacementNamed(context, '/addContacts');
            break;
          case BottomNavScreen.rights:
            Navigator.pushReplacementNamed(context, '/rights');
            break;
          case BottomNavScreen.legal:
            Navigator.pushReplacementNamed(context, '/viewResources', arguments: 'legal');
            break;
          case BottomNavScreen.resources:
            Navigator.pushReplacementNamed(context, '/resources');
            break;
        }
      },
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.contacts), label: 'Contacts'),
        BottomNavigationBarItem(icon: Icon(Icons.gavel), label: 'Your Rights'),
        BottomNavigationBarItem(icon: Icon(Icons.balance), label: 'Legal Help'),
        BottomNavigationBarItem(
          icon: Icon(Icons.menu_book),
          label: 'Resources',
        ),
      ],
      type: BottomNavigationBarType.fixed,
    );
  }

  int _indexFromScreen(BottomNavScreen screen) {
    switch (screen) {
      case BottomNavScreen.home:
        return 0;
      case BottomNavScreen.addContacts:
        return 1;
      case BottomNavScreen.rights:
        return 2;
      case BottomNavScreen.legal:
        return 3;
      case BottomNavScreen.resources:
        return 4;
    }
  }

  BottomNavScreen _screenFromIndex(int index) {
    switch (index) {
      case 0:
        return BottomNavScreen.home;
      case 1:
        return BottomNavScreen.addContacts;
      case 2:
        return BottomNavScreen.rights;
      case 3:
        return BottomNavScreen.legal;
      case 4:
        return BottomNavScreen.resources;
      default:
        return BottomNavScreen.home;
    }
  }
}
