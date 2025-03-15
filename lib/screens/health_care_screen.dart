import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:lorem_ipsum/lorem_ipsum.dart';
import 'package:right_2_stay/bloc/navigator_cubit/navigator_app_cubit.dart';
// import 'package:right_2_stay/models/card_detail_model.dart';
import 'package:right_2_stay/models/healthcare_model.dart';
// import 'package:right_2_stay/screens/card_detail_screen.dart';
import 'package:right_2_stay/screens/health_care_detail_screen.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';

class HealthCareScreen extends StatelessWidget {
  const HealthCareScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final List<HealthcareModel> rights = [
      HealthcareModel(
        menu: localizations.disclaimer_title,
        title: localizations.disclaimer_title,
        icon: Icons.gavel,
        content: localizations.disclaimer_content,
      ),
      HealthcareModel(
        menu: localizations.kyr_healthcare_one_menu,
        title: localizations.kyr_healthcare_one_title,
        icon: Icons.health_and_safety,
        content: localizations.kyr_healthcare_one_content,
      ),
      HealthcareModel(
        menu: localizations.kyr_healthcare_two_menu,
        title: localizations.kyr_healthcare_two_title,
        icon: Icons.verified,
        content: localizations.kyr_healthcare_two_content,
      ),
      HealthcareModel(
        menu: localizations.kyr_healthcare_three_menu,
        title: localizations.kyr_healthcare_three_title,
        icon: Icons.badge,
        content: localizations.kyr_healthcare_three_content,
      ),
      HealthcareModel(
        menu: localizations.kyr_healthcare_four_menu,
        title: localizations.kyr_healthcare_four_title,
        icon: Icons.family_restroom,
        content: localizations.kyr_healthcare_four_content,
      ),
      HealthcareModel(
        menu: localizations.kyr_healthcare_five_menu,
        title: localizations.kyr_healthcare_five_title,
        icon: Icons.fingerprint,
        content: localizations.kyr_healthcare_five_content,
      ),
      HealthcareModel(
        menu: localizations.kyr_healthcare_six_menu,
        title: localizations.kyr_healthcare_six_title,
        icon: Icons.translate,
        content: localizations.kyr_healthcare_six_content,
      ),
      HealthcareModel(
        menu: localizations.kyr_healthcare_seven_menu,
        title: localizations.kyr_healthcare_seven_title,
        icon: Icons.local_hospital,
        content: localizations.kyr_healthcare_seven_content,
      ),
    ];
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Center(
          child: SizedBox(
            width: MediaQuery.of(context).size.width * 1.0,
            child: Text(
               style: TextStyle(
                  fontSize: 18.0,
                  color: Colors.white,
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
                      item.menu,
                      style: const TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => HealthCareDetailScreen(
                                menu: item.menu,
                                title: item.title,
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
        currentScreen: AppScreen.healthCare,
      ),
    );
  }
}
