import 'package:flutter/material.dart';
import 'package:right_2_stay/models/category_model.dart';
import 'package:right_2_stay/screens/category_detail_screen.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:right_2_stay/utilities/healthcare_cat_list.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';
import 'package:right_2_stay/widgets/scrollable_bottom_nav_bar.dart';
import 'package:right_2_stay/enums/app_screen.dart';

class HealthCareScreen extends StatefulWidget {
  const HealthCareScreen({super.key});

  @override
  State<HealthCareScreen> createState() => _HealthCareScreenState();
}

class _HealthCareScreenState extends State<HealthCareScreen> {
  AppScreen currentScreen = AppScreen.resources;
  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    final List<CategoryModel> category = HealthcareCatList.getCategory(context);
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Center(
          child: SizedBox(
            width: MediaQuery.of(context).size.width * 1.0,
            child: Text(
              style: const TextStyle(
                fontSize: 16.0,
                color: Colors.black,
                fontFamily: 'OpenSans',
                fontWeight: FontWeight.bold,
              ),
              localizations.kyr_healthcare_title,
              textAlign: TextAlign.center,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              softWrap: true,
            ),
          ),
        ),
        actions: const [LanguageToggleButton()],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushNamed(context, '/home');
          },
        ),
      ),
      body: Stack(
        children: [
          // Background image fills the entire body.
          // Positioned.fill(
          //   child: Image.asset(
          //     'assets/images/statue_liberty.png',
          //     fit: BoxFit.cover,
          //   ),
          // ),
          ListView.builder(
            itemCount: category.length,
            itemBuilder: (context, index) {
              final item = category[index];
              return Card(
                margin: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: CustomDecorations.gradientContainer(
                    isActive: true,
                  ),
                  child: ListTile(
                    leading: Icon(item.icon, size: 40),
                    title: Text(
                      item.menu,
                      style: const TextStyle(
                        fontSize: 16.0,
                        color: Colors.black,
                        fontFamily: 'OpenSans',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<CategoryDetailScreen>(
                          builder:
                              (context) => CategoryDetailScreen(
                                menu: item.menu,
                                title: item.title,
                                content: item.content,
                                urlString: item.urlString,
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
      bottomNavigationBar: ScrollableBottomNavBar(
        currentScreen: currentScreen,
        onItemSelected: (selectedScreen) {
          setState(() {
            currentScreen = selectedScreen;
          });
          final route =
              {
                AppScreen.home: '/home',
                AppScreen.addContacts: '/contacts',
                AppScreen.rights: '/rights',
                AppScreen.legal: '/legal',
                AppScreen.resources: '/resources',
                AppScreen.services: '/services',
                AppScreen.jobs: '/jobs',
                AppScreen.settings: '/settings',
              }[selectedScreen];
          if (route != null) {
            Navigator.pushNamed(context, route);
          }
        },
      ),
    );
  }
}
