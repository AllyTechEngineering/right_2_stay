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

class ResourcesScreen extends StatelessWidget {
  ResourcesScreen({super.key});
  static final String youHaveRights = loremIpsum(paragraphs: 3, words: 100);
  static final String whatToDoIfOne = loremIpsum(paragraphs: 3, words: 100);
  static final String whatToDoIfTwo = loremIpsum(paragraphs: 3, words: 100);
  static final String whatToDoThree = loremIpsum(paragraphs: 3, words: 100);
  static final String whatToDoFour = loremIpsum(paragraphs: 3, words: 100);
  final List<CardDetailModel> rights = [
    CardDetailModel(
      title: 'Current Immigration News',
      subtitle: 'Stay up to date with the latest news',
      icon: Icons.newspaper,
      content: youHaveRights,
    ),
    CardDetailModel(
      title: 'How to Avoid Scams',
      subtitle: 'Ask to see their law license',
      icon: Icons.gavel_sharp,
      content: whatToDoIfOne,
    ),
    CardDetailModel(
      title: 'Immigration Resources',
      subtitle: 'Resources in your state and local area',
      icon: Icons.map_outlined,
      content: whatToDoIfTwo,
    ),
    CardDetailModel(
      title: 'Plan for an Emergency',
      subtitle: 'How to plan for an emergency',
      icon: Icons.emergency,
      content: whatToDoThree,
    ),
    CardDetailModel(
      title: 'Emergency Medical Care',
      subtitle: 'How to access emergency medical care',
      icon: Icons.medical_information,
      content: whatToDoFour,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Text(localizations.service_type_immigration),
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
        currentScreen: AppScreen.resources,
      ),
    );
  }
}
