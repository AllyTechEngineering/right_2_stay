import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:right_2_stay/bloc/navigator_cubit/navigator_app_cubit.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Sample list data for the main content; you can extend these items with images or additional widgets.
  final List<Map<String, dynamic>> listItems = const [
    {
      'title': 'Dashboard',
      'subtitle': 'Overview of your app',
      'icon': Icons.dashboard,
    },
    {
      'title': 'Recent Activity',
      'subtitle': 'Your latest notifications',
      'icon': Icons.notifications,
    },
    {
      'title': 'Quick Access',
      'subtitle': 'Your favorite features',
      'icon': Icons.star,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
      ),
      // Navigation Drawer for secondary screens
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Theme.of(context).primaryColor),
              child: const Text(
                'Menu',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.work),
              title: const Text('Find Jobs'),
              onTap: () {
                context
                    .read<NavigatorAppCubit>()
                    .navigateTo(AppScreen.findJobs);
                Navigator.pop(context); // Close the drawer
              },
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('About Us'),
              onTap: () {
                context
                    .read<NavigatorAppCubit>()
                    .navigateTo(AppScreen.aboutUs);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () {
                context
                    .read<NavigatorAppCubit>()
                    .navigateTo(AppScreen.settings);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      // Body with a ListView for content
      body: ListView.builder(
        itemCount: listItems.length,
        itemBuilder: (context, index) {
          final item = listItems[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: Icon(item['icon'], size: 40),
              title: Text(item['title']),
              subtitle: Text(item['subtitle']),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                // Handle any in-content navigation if needed
              },
            ),
          );
        },
      ),
      // Bottom Navigation Bar for primary screens
      bottomNavigationBar: BlocBuilder<NavigatorAppCubit, NavigatorAppState>(
        builder: (context, state) {
          // Map the AppScreen to an index for the bottom navigation.
          int currentIndex;
          switch (state.currentScreen) {
            case AppScreen.home:
              currentIndex = 0;
              break;
            case AppScreen.contacts:
              currentIndex = 1;
              break;
            case AppScreen.knowYourRights:
              currentIndex = 2;
              break;
            case AppScreen.legalHelp:
              currentIndex = 3;
              break;
            case AppScreen.resources:
              currentIndex = 4;
              break;
            // For any screens not part of the bottom navigation, default to home.
            default:
              currentIndex = 0;
          }
          return BottomNavigationBar(
            currentIndex: currentIndex,
            onTap: (index) {
              // Navigate based on the tapped index.
              switch (index) {
                case 0:
                  context.read<NavigatorAppCubit>().navigateTo(AppScreen.home);
                  break;
                case 1:
                  context.read<NavigatorAppCubit>().navigateTo(AppScreen.contacts);
                  break;
                case 2:
                  context
                      .read<NavigatorAppCubit>()
                      .navigateTo(AppScreen.knowYourRights);
                  break;
                case 3:
                  context.read<NavigatorAppCubit>().navigateTo(AppScreen.legalHelp);
                  break;
                case 4:
                  context.read<NavigatorAppCubit>().navigateTo(AppScreen.resources);
                  break;
              }
            },
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.contacts),
                label: 'Contacts',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.info_outline),
                label: 'Know Your Rights',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.help_outline),
                label: 'Legal Help',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.book),
                label: 'Resources',
              ),
            ],
          );
        },
      ),
    );
  }
}
