import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:right_2_stay/bloc/navigator_cubit/navigator_app_cubit.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';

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
        title: Text(
          textAlign: TextAlign.center,
          'Home Screen',
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
      // Navigation Drawer for secondary screens
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Theme.of(context).primaryColor),
              child: Text(
                'Menu',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            ListTile(
              leading: Icon(
                Icons.work,
                color: Theme.of(context).iconTheme.color,
              ),
              title: Text(
                'Find Jobs',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              onTap: () {
                context.read<NavigatorAppCubit>().navigateTo(
                  AppScreen.findJobs,
                );
                Navigator.pop(context); // Close the drawer
              },
            ),
            SizedBox(height: 16),
            ListTile(
              leading: Icon(
                Icons.info,
                color: Theme.of(context).iconTheme.color,
              ),
              title: Text(
                'About Us',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              onTap: () {
                context.read<NavigatorAppCubit>().navigateTo(AppScreen.aboutUs);
                Navigator.pop(context);
              },
            ),
            SizedBox(height: 16),
            ListTile(
              leading: Icon(
                Icons.settings,
                color: Theme.of(context).iconTheme.color,
              ),
              title: Text(
                'Settings',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              onTap: () {
                context.read<NavigatorAppCubit>().navigateTo(
                  AppScreen.settings,
                );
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
      bottomNavigationBar: const CustomBottomNavBar(
        currentScreen: AppScreen.home,
      ),
    );
  }
}
