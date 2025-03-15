import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:right_2_stay/bloc/navigator_cubit/navigator_app_cubit.dart';
import 'package:right_2_stay/models/work_model.dart';
import 'package:right_2_stay/screens/work_rights_detail_screen.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';

class WorkRightsScreen extends StatelessWidget {
  const WorkRightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final List<WorkModel> rights = [
      WorkModel(
        menu: localizations.disclaimer_title,
        title: localizations.disclaimer_title,
        icon: Icons.gavel,
        content: localizations.disclaimer_content,
        urlString: '',
      ),
      WorkModel(
        menu: localizations.kyr_work_nlra_menu,
        title: localizations.kyr_work_nlra_title,
        icon: Icons.handyman,
        content: localizations.kyr_work_nlra_content,
        urlString: localizations.kyr_work_nlra_url,
      ),
      WorkModel(
        menu: localizations.kyr_work_emp_menu,
        title: localizations.kyr_work_emp_title,
        icon: Icons.work,
        content: localizations.kyr_work_emp_content,
        urlString: '',
      ),
      WorkModel(
        menu: localizations.kyr_work_invest_menu,
        title: localizations.kyr_work_invest_title,
        icon: Icons.search,
        content: localizations.kyr_work_invest_content,
        urlString: '',
      ),
      WorkModel(
        menu: localizations.kyr_work_pay_menu,
        title: localizations.kyr_work_pay_title,
        icon: Icons.currency_exchange,
        content: localizations.kyr_work_pay_content,
        urlString: '',
      ),
      WorkModel(
        menu: localizations.kyr_work_safe_menu,
        title: localizations.kyr_work_safe_title,
        icon: Icons.safety_check,
        content: localizations.kyr_work_safe_content,
        urlString: '',
      ),
      WorkModel(
        menu: localizations.kyr_work_discrim_menu,
        title: localizations.kyr_work_discrim_title,
        icon: Icons.scale,
        content: localizations.kyr_work_discrim_content,
        urlString: '',
      ),
      WorkModel(
        menu: localizations.kyr_work_family_menu,
        title: localizations.kyr_work_family_title,
        icon: Icons.family_restroom,
        content: localizations.kyr_work_family_content,
        urlString: '',
      ),
      WorkModel(
        menu: localizations.kyr_work_education_menu,
        title: localizations.kyr_work_education_title,
        icon: Icons.school,
        content: localizations.kyr_work_education_content,
        urlString: '',
      ),
      WorkModel(
        menu: localizations.kyr_work_barrier_menu,
        title: localizations.kyr_work_barrier_title,
        icon: Icons.stop_screen_share,
        content: localizations.kyr_work_barrier_content,
        urlString: '',
      ),
    ];
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Text(localizations.work_rights_title),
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
                              (context) => WorkRightsDetailScreen(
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
      bottomNavigationBar: const CustomBottomNavBar(
        currentScreen: AppScreen.workRights,
      ),
    );
  }
}
