import 'package:flutter/material.dart';
import 'package:lorem_ipsum/lorem_ipsum.dart';
import 'package:right_2_stay/models/card_detail_model.dart';
import 'package:right_2_stay/models/local_deals_model.dart';
import 'package:right_2_stay/screens/card_detail_screen.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/widgets/custom_drawer_widget.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';
import 'package:right_2_stay/enums/app_screen.dart';
import 'package:right_2_stay/widgets/local_deals_detail.dart';

class LocalDealsScreen extends StatefulWidget {
  const LocalDealsScreen({super.key});
  static final String youHaveRights = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoIfOne = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoIfTwo = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoThree = loremIpsum(paragraphs: 2, words: 100);
  static final String whatToDoFour = loremIpsum(paragraphs: 2, words: 100);

  @override
  State<LocalDealsScreen> createState() => _LocalDealsScreenState();
}

class _LocalDealsScreenState extends State<LocalDealsScreen> {
  AppScreen currentScreen = AppScreen.resources;
  final List<LocalDealsModel> rights = [
    LocalDealsModel(
      title: 'Deal One',
      description: 'TBD',
      price: 'TBD',
      image: 'TBD',
      icon: Icons.local_grocery_store,
      expirationDate: 'TBD',
      location: 'TBD',
      urlString: 'TBD',
    ),
    LocalDealsModel(
      title: 'Deal Two',
      description: 'TBD',
      price: 'TBD',
      image: 'TBD',
      icon: Icons.local_grocery_store,
      expirationDate: 'TBD',
      location: 'TBD',
      urlString: 'TBD',
    ),
    LocalDealsModel(
      title: 'Deal Three',
      description: 'TBD',
      price: 'TBD',
      image: 'TBD',
      icon: Icons.local_grocery_store,
      expirationDate: 'TBD',
      location: 'TBD',
      urlString: 'TBD',
    ),
    LocalDealsModel(
      title: 'Deal Four',
      description: 'TBD',
      price: 'TBD',
      image: 'TBD',
      icon: Icons.local_grocery_store,
      expirationDate: 'TBD',
      location: 'TBD',
      urlString: 'TBD',
    ),
    LocalDealsModel(
      title: 'Deal Five',
      description: 'TBD',
      price: 'TBD',
      image: 'TBD',
      icon: Icons.local_grocery_store,
      expirationDate: 'TBD',
      location: 'TBD',
      urlString: 'TBD',
    ),
    LocalDealsModel(
      title: 'Deal Six',
      description: 'TBD',
      price: 'TBD',
      image: 'TBD',
      icon: Icons.local_grocery_store,
      expirationDate: 'TBD',
      location: 'TBD',
      urlString: 'TBD',
    ),
    LocalDealsModel(
      title: 'Deal Seven',
      description: 'TBD',
      price: 'TBD',
      image: 'TBD',
      icon: Icons.local_grocery_store,
      expirationDate: 'TBD',
      location: 'TBD',
      urlString: 'TBD',
    ),
    LocalDealsModel(
      title: 'Deal Eight',
      description: 'TBD',
      price: 'TBD',
      image: 'TBD',
      icon: Icons.local_grocery_store,
      expirationDate: 'TBD',
      location: 'TBD',
      urlString: 'TBD',
    ),
    LocalDealsModel(
      title: 'Deal Nine',
      description: 'TBD',
      price: 'TBD',
      image: 'TBD',
      icon: Icons.local_grocery_store,
      expirationDate: 'TBD',
      location: 'TBD',
      urlString: 'TBD',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Text(localizations.local_deals_title),
        actions: const [LanguageToggleButton()],
      ),
      drawer: const CustomDrawerWidget(),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: rights.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 0.75,
          ),
          itemBuilder: (context, index) {
            final deal = rights[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<LocalDealsDetail>(
                    builder:
                        (_) => LocalDealsDetail(
                          title: deal.title,
                          description: deal.description,
                          price: deal.price,
                          image: deal.image,
                          icon: deal.icon,
                          expirationDate: deal.expirationDate,
                          location: deal.location,
                          urlString: deal.urlString,
                        ),
                  ),
                );
              },
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: SizedBox(
                      width: double.infinity,
                      height: 130, // fixed height
                      child: Image.asset(deal.image, fit: BoxFit.cover),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    deal.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
