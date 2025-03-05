import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:right_2_stay/bloc/navigator_cubit/navigator_app_cubit.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  final List<Map<String, dynamic>> dummyData = const [
    {
      'title': 'Language',
      'subtitle': 'Switch the app language',
      'icon': Icons.language,
    },
    {
      'title': 'Notifications',
      'subtitle': 'Manage notification settings',
      'icon': Icons.notifications,
    },
    {
      'title': 'Privacy',
      'subtitle': 'Configure your privacy options',
      'icon': Icons.lock,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.read<NavigatorAppCubit>().navigateTo(AppScreen.home);
          },
        ),
      ),
      body: ListView.builder(
        itemCount: dummyData.length,
        itemBuilder: (context, index) {
          final item = dummyData[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: Icon(item['icon'], size: 40),
              title: Text(item['title']),
              subtitle: Text(item['subtitle']),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                // Action for settings item tap
              },
            ),
          );
        },
      ),
      bottomNavigationBar: const CustomBottomNavBar(
        currentScreen: AppScreen.settings,
      ),
    );
  }
}
