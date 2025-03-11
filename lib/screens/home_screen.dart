import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lorem_ipsum/lorem_ipsum.dart';
import 'package:right_2_stay/bloc/navigator_cubit/navigator_app_cubit.dart';
import 'package:right_2_stay/models/card_detail.dart';
import 'package:right_2_stay/screens/card_detail_screen.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  static final String youHaveRights = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoIfOne = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoIfTwo = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoThree = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoFour = loremIpsum(paragraphs: 2, words: 100);

  final List<CardDetail> rights = [
    CardDetail(
      title: 'Become a US Citizen',
      subtitle: 'U.S. Citizen Eligibility Quiz',
      icon: Icons.gavel,
      content: youHaveRights,
    ),
    CardDetail(
      title: 'Citizenship Application',
      subtitle: 'Free Citizenship Application Assistance',
      icon: Icons.edit_document,
      content: whatToDoIfOne,
    ),
    CardDetail(
      title: 'Citizenship Guide',
      subtitle: 'Online study guide for\the U.S. citizenship test',
      icon: Icons.map,
      content: whatToDoIfTwo,
    ),
    CardDetail(
      title: 'Temporary Protected\nStatus',
      subtitle: 'What is TPS?',
      icon: Icons.safety_check,
      content: whatToDoThree,
    ),
    CardDetail(
      title: 'Frequently Asked Questions',
      subtitle: 'Eligibility, Application, and More',
      icon: Icons.question_answer,
      content: whatToDoFour,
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
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/nature.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: ListView(
            children: [
              SizedBox(
                width: double.infinity,
                height: 100.0,
                child: DrawerHeader(
                  margin: EdgeInsets.all(8.0),
                  decoration: CustomDecorations.gradientContainer(
                    isActive: true,
                  ),
                  child: Text(
                    localizations.menu_title,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: CustomDecorations.gradientContainer(
                    isActive: true,
                  ),
                  child: ListTile(
                    leading: Icon(
                      Icons.gavel,
                      color: Theme.of(context).iconTheme.color,
                    ),
                    title: Text(
                      localizations.your_rights_title,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    onTap: () {
                      context.read<NavigatorAppCubit>().navigateTo(
                        AppScreen.knowYourRights,
                      );
                      Navigator.pop(context); // Close the drawer
                    },
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: CustomDecorations.gradientContainer(
                    isActive: true,
                  ),
                  child: ListTile(
                    leading: Icon(
                      Icons.help,
                      color: Theme.of(context).iconTheme.color,
                    ),
                    title: Text(
                      localizations.service_providers_title,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    onTap: () {
                      context.read<NavigatorAppCubit>().navigateTo(
                        AppScreen.services,
                      );
                      Navigator.pop(context);
                    },
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: CustomDecorations.gradientContainer(
                    isActive: true,
                  ),
                  child: ListTile(
                    leading: Icon(
                      Icons.how_to_reg,
                      color: Theme.of(context).iconTheme.color,
                    ),
                    title: Text(
                      localizations.service_type_immigration,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    onTap: () {
                      context.read<NavigatorAppCubit>().navigateTo(
                        AppScreen.resources,
                      );
                      Navigator.pop(context);
                    },
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: CustomDecorations.gradientContainer(
                    isActive: true,
                  ),
                  child: ListTile(
                    leading: Icon(
                      Icons.handyman,
                      color: Theme.of(context).iconTheme.color,
                    ),
                    title: Text(
                      localizations.find_jobs_title,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    onTap: () {
                      context.read<NavigatorAppCubit>().navigateTo(
                        AppScreen.findJobs,
                      );
                      Navigator.pop(context); // Close the drawer
                    },
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: CustomDecorations.gradientContainer(
                    isActive: true,
                  ),
                  child: ListTile(
                    leading: Icon(
                      Icons.info,
                      color: Theme.of(context).iconTheme.color,
                    ),
                    title: Text(
                      localizations.about_us_title,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    onTap: () {
                      context.read<NavigatorAppCubit>().navigateTo(
                        AppScreen.aboutUs,
                      );
                      Navigator.pop(context);
                    },
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: CustomDecorations.gradientContainer(
                    isActive: true,
                  ),
                  child: ListTile(
                    leading: Icon(
                      Icons.settings,
                      color: Theme.of(context).iconTheme.color,
                    ),
                    title: Text(
                      localizations.settings_title,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    onTap: () {
                      context.read<NavigatorAppCubit>().navigateTo(
                        AppScreen.settings,
                      );
                      Navigator.pop(context);
                    },
                  ),
                ),
              ),
            ],
          ),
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
                child: Container(
                  decoration: CustomDecorations.gradientContainer(
                    isActive: true,
                  ),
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
