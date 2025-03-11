import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:right_2_stay/bloc/navigator_cubit/navigator_app_cubit.dart';
import 'package:right_2_stay/models/card_detail.dart';
import 'package:right_2_stay/screens/card_detail_screen.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<CardDetail> rights = const [
    CardDetail(
      title: 'Become a US Citizen',
      subtitle: 'U.S. Citizen Eligibility Quiz',
      icon: Icons.gavel,
      content:
          'Let’s see if you are eligible to apply for U.S. citizenship. Answer a few questions to find out.',
    ),
    CardDetail(
      title: 'Citizenship Application',
      subtitle: 'Free Citizenship Application Assistance',
      icon: Icons.edit_document,
      content:
          'Use this free online tool that helps you apply for citizenship, step-by-step, in less time. It will tell you about any potential problems with your application and connect you to the expert help you need, either online or in person. Learn more about Citizenshipworks or Start your application now.',
    ),
    CardDetail(
      title: 'Citizenship Guide',
      subtitle: 'Online study guide for the U.S. citizenship test',
      icon: Icons.map,
      content:
          'A user-friendly digital guide to help you navigate the naturalization process. It includes eligibility requirements, tips for completing the application, and study materials for the citizenship test.',
    ),
    CardDetail(
      title: 'Temporary Protected\nStatus',
      subtitle: 'What is TPS?',
      icon: Icons.safety_check,
      content:
          'TPS allows people from certain countries to live and work in the United States during a humanitarian crisis in their home countries. TPS is a temporary benefit that does not lead to lawful permanent resident status or give citizenship.',
    ),
    CardDetail(
      title: 'Frequently Asked Questions',
      subtitle: 'Eligibility, Application, and More',
      icon: Icons.question_answer,
      content:
          'From questions about eligibility and cost, to language barriers and taxes, iAmerica has compiled a list of questions and had them answered by an immigration attorney!',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Right2Stay',
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            SizedBox(
              width: double.infinity,
              height: 100.0,
              child: DrawerHeader(
                margin: EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                ),
                child: Text(
                  AppLocalizations.of(context)!.menu_title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListTile(
                leading: Icon(
                  Icons.work,
                  color: Theme.of(context).iconTheme.color,
                ),
                title: Text(AppLocalizations.of(context)!.find_jobs_title),
                onTap: () {
                  context.read<NavigatorAppCubit>().navigateTo(
                    AppScreen.findJobs,
                  );
                  Navigator.pop(context); // Close the drawer
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListTile(
                leading: Icon(
                  Icons.info,
                  color: Theme.of(context).iconTheme.color,
                ),
                title: Text(AppLocalizations.of(context)!.about_us_title),
                onTap: () {
                  context.read<NavigatorAppCubit>().navigateTo(
                    AppScreen.aboutUs,
                  );
                  Navigator.pop(context);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListTile(
                leading: Icon(
                  Icons.settings,
                  color: Theme.of(context).iconTheme.color,
                ),
                title: Text(AppLocalizations.of(context)!.settings_title),
                onTap: () {
                  context.read<NavigatorAppCubit>().navigateTo(
                    AppScreen.settings,
                  );
                  Navigator.pop(context);
                },
              ),
            ),
          ],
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
                            (context) => CardDetailScreen(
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
        ],
      ),
      bottomNavigationBar: const CustomBottomNavBar(
        currentScreen: AppScreen.home,
      ),
    );
  }
}
