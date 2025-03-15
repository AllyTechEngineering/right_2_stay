import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lorem_ipsum/lorem_ipsum.dart';
import 'package:right_2_stay/bloc/navigator_cubit/navigator_app_cubit.dart';
import 'package:right_2_stay/models/card_detail_model.dart';
import 'package:right_2_stay/screens/card_detail_screen.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';

class FindJobsScreen extends StatelessWidget {
  FindJobsScreen({super.key});
  static final String youHaveRights = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoIfOne = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoIfTwo = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoThree = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoFour = loremIpsum(paragraphs: 2, words: 100);
  final List<CardDetailModel> rights = [
    CardDetailModel(
      title: 'Office Work',
      subtitle: 'Clerical, Administrative, and\nProfessional Jobs',
      icon: Icons.work,
      content: youHaveRights,
    ),
    CardDetailModel(
      title: 'Handyman Work',
      subtitle: 'Construction, Maintenance, and\nRepair Jobs',
      icon: Icons.handyman,
      content: whatToDoIfOne,
    ),
    CardDetailModel(
      title: 'Restaurant Work',
      subtitle: 'Cooking, Serving, and Cleaning\nJobs',
      icon: Icons.restaurant,
      content: whatToDoIfTwo,
    ),
    CardDetailModel(
      title: 'Lawncare Work',
      subtitle: 'Landscaping, Gardening, and\nYard Work Jobs',
      icon: Icons.yard,
      content: whatToDoThree,
    ),
    CardDetailModel(
      title: 'Other Work',
      subtitle: 'Other Jobs Not Listed',
      icon: Icons.work_outline,
      content: whatToDoFour,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Text(localizations.find_jobs_title),
        actions: const [LanguageToggleButton()],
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
        currentScreen: AppScreen.findJobs,
      ),
    );
  }
}
