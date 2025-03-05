import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:right_2_stay/bloc/navigator_cubit/navigator_app_cubit.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart'; 

class FindJobsScreen extends StatelessWidget {
  const FindJobsScreen({super.key});

  final List<Map<String, dynamic>> dummyData = const [
    {
      'title': 'Job Opportunity 1',
      'subtitle': 'Details for job opportunity 1.',
      'icon': Icons.work,
    },
    {
      'title': 'Job Opportunity 2',
      'subtitle': 'Details for job opportunity 2.',
      'icon': Icons.work_outline,
    },
    {
      'title': 'Job Opportunity 3',
      'subtitle': 'Details for job opportunity 3.',
      'icon': Icons.business_center,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.find_jobs_title),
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
                // Action for job item tap
              },
            ),
          );
        },
      ),
            bottomNavigationBar: const CustomBottomNavBar(
        currentScreen: AppScreen.findJobs,
      ),
    );
  }
}
