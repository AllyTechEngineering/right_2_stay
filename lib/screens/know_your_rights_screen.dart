import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:right_2_stay/bloc/navigator_cubit/navigator_app_cubit.dart';
import 'package:right_2_stay/models/right_detail.dart';
import 'package:right_2_stay/screens/know_your_rights_detail_screen.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class KnowYourRightsScreen extends StatelessWidget {
  const KnowYourRightsScreen({super.key});

  // Replace your dummyData maps with a list of RightDetail objects.
  final List<RightDetail> rights = const [
    RightDetail(
      title: 'You Have Rights',
      subtitle: 'No Matter Your Status You Have Rights',
      icon: Icons.gavel,
      content:
          'All people in the U.S., whether citizen or non-citizen, have certain rights under the U.S. Constitution and other laws.',
    ),
    RightDetail(
      title: 'What To Do If',
      subtitle: 'Immigration Police at Your Door',
      icon: Icons.home,
      content:
          'STOP AND THINK TWICE WHEN SOMEONE COMES TO YOUR DOOR. Know that Immigration and the police can’t come into your home without a warrant signed by a judge.',
    ),
    RightDetail(
      title: 'What To Do If',
      subtitle: 'Stopped By Immigration or Police While Driving',
      icon: Icons.directions_car,
      content:
          'Remain silent: Show the police your drivers license. If asked, show your car registration and proof of insurance. But you still have the right to remain silent about everything else. Immigration can use anything you say against you. You have the right to refuse to give your consent for a search of yourself or your car.',
    ),
    RightDetail(
      title: 'What To Do If',
      subtitle: 'Stopped By Immigration or Police While Outdoors',
      icon: Icons.park_outlined,
      content:
          'Remain silent: If asked, you should give your name. But you still have the right to remain silent about everything else. Immigration can use anything you say against you.',
    ),
    RightDetail(
      title: 'What To Do If',
      subtitle: 'Immigration or Police Come to Your Workplace',
      icon: Icons.handyman_rounded,
      content:
          'Remain silent: If asked, you should give your name. But you still have the right to remain silent about everything else. Immigration can use anything you say against you.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.your_rights_title),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.read<NavigatorAppCubit>().navigateTo(AppScreen.home);
          },
        ),
      ),
      body: ListView.builder(
        itemCount: rights.length,
        itemBuilder: (context, index) {
          final item = rights[index];
          return Card(
            margin: const EdgeInsets.all(8.0),
            child: ListTile(
              leading: Icon(item.icon, size: 40),
              title: Text(
                item.title,
                style: const TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(item.subtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) => KnowYourRightsDetailScreen(
                          title: item.title,
                          subtitle: item.subtitle,
                          content: item.content,
                        ),
                  ),
                );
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
