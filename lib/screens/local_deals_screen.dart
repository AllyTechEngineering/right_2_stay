import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:right_2_stay/bloc/navigator_cubit/navigator_app_cubit.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart'; 

class LocalDealsScreen extends StatelessWidget {
  const LocalDealsScreen({super.key});

  final List<Map<String, dynamic>> dummyData = const [
    {
      'title': 'Resource 1',
      'subtitle': 'Details about resource 1.',
      'icon': Icons.book,
    },
    {
      'title': 'Resource 2',
      'subtitle': 'Details about resource 2.',
      'icon': Icons.library_books,
    },
    {
      'title': 'Resource 3',
      'subtitle': 'Details about resource 3.',
      'icon': Icons.menu_book,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.local_deals_title),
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
                // Action for resource item tap
              },
            ),
          );
        },
      ),
            bottomNavigationBar: const CustomBottomNavBar(
        currentScreen: AppScreen.legalHelp,
      ),
    );
  }
}
