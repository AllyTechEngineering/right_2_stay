import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:right_2_stay/bloc/navigator_cubit/navigator_app_cubit.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart'; 

class LegalHelpScreen extends StatelessWidget {
  const LegalHelpScreen({super.key});

  final List<Map<String, dynamic>> dummyData = const [
    {
      'title': 'Find a Lawyer',
      'subtitle': 'Get legal representation near you.',
      'icon': Icons.account_balance,
    },
    {
      'title': 'Legal Advice Hotline',
      'subtitle': 'Call for immediate legal support.',
      'icon': Icons.call,
    },
    {
      'title': 'Court Information',
      'subtitle': 'Details about local courts.',
      'icon': Icons.gavel,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.legal_help_title),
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
                // Action for legal help item tap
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
