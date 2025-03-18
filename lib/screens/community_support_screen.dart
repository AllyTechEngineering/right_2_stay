import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lorem_ipsum/lorem_ipsum.dart';
import 'package:right_2_stay/bloc/navigator_cubit/navigator_app_cubit.dart';
import 'package:right_2_stay/models/card_detail_model.dart';
import 'package:right_2_stay/screens/card_detail_screen.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar_old.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';

class CommunitySupportScreen extends StatelessWidget {
  CommunitySupportScreen({super.key});

  static final String youHaveRights = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoIfOne = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoIfTwo = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoThree = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoFour = loremIpsum(paragraphs: 2, words: 100);
  final List<CardDetailModel> rights = [
    CardDetailModel(
      title: 'You Have Rights',
      subtitle: 'No Matter Your Status You Have Rights',
      icon: Icons.gavel,
      content: youHaveRights,
    ),
    CardDetailModel(
      title: 'What To Do If',
      subtitle: 'Immigration Police at Your Door',
      icon: Icons.home,
      content: whatToDoIfOne,
    ),
    CardDetailModel(
      title: 'What To Do If',
      subtitle: 'Stopped By Immigration or\nPolice While Driving',
      icon: Icons.directions_car,
      content: whatToDoIfTwo,
    ),
    CardDetailModel(
      title: 'What To Do If',
      subtitle: 'Stopped By Immigration or\nPolice While Outdoors',
      icon: Icons.park_outlined,
      content: whatToDoThree,
    ),
    CardDetailModel(
      title: 'What To Do If',
      subtitle: 'Immigration or Police Come\nto Your Workplace',
      icon: Icons.handyman_rounded,
      content: whatToDoFour,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Text(localizations.community_support_title),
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
        currentScreen: AppScreen.communitySupport,
      ),
    );
  }
}
