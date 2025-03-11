import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:right_2_stay/bloc/navigator_cubit/navigator_app_cubit.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  final List<Map<String, dynamic>> dummyData = const [
    {'title': 'John Doe', 'subtitle': 'Friend', 'icon': Icons.person},
    {
      'title': 'Jane Smith',
      'subtitle': 'Colleague',
      'icon': Icons.person_outline,
    },
    {'title': 'Bob Johnson', 'subtitle': 'benefits', 'icon': Icons.person},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.contacts_title),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.read<NavigatorAppCubit>().navigateTo(AppScreen.home);
          },
        ),
      ),
      body: Stack(
        children: [
          // Background image fills the entire body.
          Positioned.fill(
            child: Image.asset(
              'assets/images/statue_liberty.png',
              fit: BoxFit.cover,
            ),
          ),
          ListView.builder(
            itemCount: dummyData.length,
            itemBuilder: (context, index) {
              final item = dummyData[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Container(
                  decoration: CustomDecorations.gradientContainer(
                    isActive: true,
                  ),
                  child: ListTile(
                    leading: Icon(item['icon'], size: 40),
                    title: Text(item['title']),
                    subtitle: Text(item['subtitle']),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      // Action for contact item tap
                    },
                  ),
                ),
              );
            },
          ),
        ],
      ),
      bottomNavigationBar: const CustomBottomNavBar(
        currentScreen: AppScreen.contacts,
      ),
    );
  }
}
