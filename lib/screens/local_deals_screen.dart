import 'package:flutter/material.dart';
import 'package:lorem_ipsum/lorem_ipsum.dart';
import 'package:right_2_stay/models/local_deals_model.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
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
      title: 'Burrito Deal',
      description: 'Buy one burrito, get one free',
      price: '\$5.99',
      image: 'assets/images/burrito.png',
      icon: Icons.restaurant,
      expirationDate: '5-30-25',
      location: 'Los Angeles, CA',
      urlString: 'https://www.clipp.com/restaurants-and-food',
    ),
    LocalDealsModel(
      title: 'Fruit Salad Deal',
      description: 'Buy one fruit salad, get one free',
      price: '\$3.99',
      image: 'assets/images/fruit_salad.png',
      icon: Icons.restaurant,
      expirationDate: '5-30-25',
      location: 'Los Angeles, CA',
      urlString: 'https://www.clipp.com/restaurants-and-food',
    ),
    LocalDealsModel(
      title: 'Hamburger Deal',
      description: 'Jumbo burger with fries',
      price: '\$7.99',
      image: 'assets/images/hamburger.png',
      icon: Icons.restaurant,
      expirationDate: '5-30-25',
      location: 'Houston, TX',
      urlString: 'https://www.clipp.com/restaurants-and-food',
    ),
    LocalDealsModel(
      title: 'Hot Dog Deal',
      description: 'Juicy hot dog with fries',
      price: '\$4.99',
      image: 'assets/images/hotdog.png',
      icon: Icons.restaurant,
      expirationDate: '5-30-25',
      location: 'San Francisco, CA',
      urlString: 'https://www.clipp.com/restaurants-and-food',
    ),
    LocalDealsModel(
      title: 'Medium Pizza Deal',
      description: 'Pepperoni pizza with 2 toppings',
      price: '\$9.99',
      image: 'assets/images/pizza.png',
      icon: Icons.restaurant,
      expirationDate: '5-30-25',
      location: 'New York, NY',
      urlString: 'https://www.clipp.com/restaurants-and-food',
    ),
    LocalDealsModel(
      title: 'Ramen Deal',
      description: 'Delicious ramen with 2 toppings',
      price: '\$8.99',
      image: 'assets/images/ramen.png',
      icon: Icons.restaurant,
      expirationDate: '6-30-25',
      location: 'Seattle, WA',
      urlString: 'https://www.clipp.com/restaurants-and-food',
    ),
    LocalDealsModel(
      title: 'Sushi Deal',
      description: 'Sushi platter with 2 rolls',
      price: '\$12.99',
      image: 'assets/images/shushi.png',
      icon: Icons.restaurant,
      expirationDate: '7-30-25',
      location: 'Miami, FL',
      urlString: 'https://www.clipp.com/restaurants-and-food',
    ),
    LocalDealsModel(
      title: 'Mango Smoothie Deal',
      description: 'Refreshing mango smoothie',
      price: '\$3.99',
      image: 'assets/images/smoothies.png',
      icon: Icons.restaurant,
      expirationDate: '8-30-25',
      location: 'Chicago, IL',
      urlString: 'https://www.clipp.com/restaurants-and-food',
    ),
    LocalDealsModel(
      title: 'Taco Deal',
      description: 'Taco platter with 3 tacos',
      price: '\$6.99',
      image: 'assets/images/taco.png',
      icon: Icons.restaurant,
      expirationDate: '9-30-25',
      location: 'Austin, TX',
      urlString: 'https://www.clipp.com/restaurants-and-food',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
   // final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    final sizeBoxHeight = screenHeight * 0.01;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Text(localizations.drawer_local_deals),
        actions: const [LanguageToggleButton()],
      ),
      drawer: const CustomDrawerWidget(),
      body: SafeArea(
        child: Padding(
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
              return ElevatedButton(
                style: ElevatedButton.styleFrom(
                  elevation: 4,
                  backgroundColor: Colors.white,
                  padding: const EdgeInsets.all(8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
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
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Image.asset(
                        deal.image,
                        fit: BoxFit.contain,
                        errorBuilder:
                            (context, error, stackTrace) =>
                                Icon(Icons.broken_image, size: 40),
                      ),
                    ),
                    SizedBox(height: sizeBoxHeight),
                    Text(
                      deal.title,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelMedium,
                      semanticsLabel: 'Deal title: ${deal.title}',
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(
        currentScreen: AppScreen.settings,
      ),
    );
  }
}
