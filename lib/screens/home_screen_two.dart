import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lorem_ipsum/lorem_ipsum.dart';
import 'package:right_2_stay/bloc/navigator_cubit/navigator_app_cubit.dart';
//import 'package:right_2_stay/models/card_detail.dart';
// import 'package:right_2_stay/screens/card_detail_screen.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar_old.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/widgets/drawer_items_widget.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';
import 'package:right_2_stay/widgets/menu_items_list_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  static final String youHaveRights = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoIfOne = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoIfTwo = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoThree = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoFour = loremIpsum(paragraphs: 2, words: 100);

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Text(
          AppLocalizations.of(context)!.home_title,
          // style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: const [LanguageToggleButton()],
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
                  margin: const EdgeInsets.all(8.0),
                  decoration: CustomDecorations.gradientContainer(
                    isActive: true,
                  ),
                  child: Text(
                    localizations.menu_title,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
              ),
              // Use ListView.builder if you have many items, or simply spread the list.
              ...getDrawerItems(context).map((item) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    decoration: CustomDecorations.gradientContainer(
                      isActive: true,
                    ),
                    child: ListTile(
                      leading: Icon(
                        item.icon,
                        color: Theme.of(context).iconTheme.color,
                      ),
                      title: Text(
                        item.title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      onTap: item.onTap,
                    ),
                  ),
                );
              }),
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
          const MenuItemsList(),
        ],
      ),
      bottomNavigationBar: const CustomBottomNavBar(
        currentScreen: AppScreen.home,
      ),
    );
  }
}
