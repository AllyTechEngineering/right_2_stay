import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:right_2_stay/bloc/navigator_cubit/navigator_app_cubit.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart'; 

class KnowYourRightsScreen extends StatelessWidget {
  const KnowYourRightsScreen({super.key});

  final List<Map<String, dynamic>> dummyData = const [
    {
      'title': 'Right to Free Speech',
      'subtitle': 'Explanation of your free speech rights.',
      'icon': Icons.gavel,
    },
    {
      'title': 'Right to Privacy',
      'subtitle': 'Learn about your privacy protections.',
      'icon': Icons.privacy_tip,
    },
    {
      'title': 'Right to Education',
      'subtitle': 'Information on education rights.',
      'icon': Icons.school,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.your_rights_title),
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
            margin: const EdgeInsets.all(8.0),
            child: ListTile(
              leading: Icon(item['icon'], size: 40),
              title: Text(item['title']),
              subtitle: Text(item['subtitle']),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                // Action for rights item tap
              },
            ),
          );
        },
      ),
      bottomNavigationBar: const CustomBottomNavBar(
        currentScreen: AppScreen.knowYourRights,
      ),
    );
  }
}
