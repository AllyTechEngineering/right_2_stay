// rights_data.dart
import 'package:flutter/material.dart';
import 'package:right_2_stay/models/category_model.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class WorkRightCatList {
  /// Returns a localized list of CategoryModel instances based on the current BuildContext.
  static List<CategoryModel> getCategory(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return [
      CategoryModel(
        title: localizations.disclaimer_title,
        subtitle: localizations.disclaimer_title,
        icon: Icons.gavel,
        content: localizations.disclaimer_content,
        urlString: '',
      ),
      CategoryModel(
        title: localizations.kyr_work_nlra_menu,
        subtitle: localizations.kyr_work_nlra_title,
        icon: Icons.handyman,
        content: localizations.kyr_work_nlra_content,
        urlString: localizations.kyr_work_nlra_url,
      ),
      CategoryModel(
        title: localizations.kyr_work_emp_menu,
        subtitle: localizations.kyr_work_emp_title,
        icon: Icons.work,
        content: localizations.kyr_work_emp_content,
        urlString: '',
      ),
      CategoryModel(
        title: localizations.kyr_work_invest_menu,
        subtitle: localizations.kyr_work_invest_title,
        icon: Icons.search,
        content: localizations.kyr_work_invest_content,
        urlString: '',
      ),
      CategoryModel(
        title: localizations.kyr_work_pay_menu,
        subtitle: localizations.kyr_work_pay_title,
        icon: Icons.currency_exchange,
        content: localizations.kyr_work_pay_content,
        urlString: '',
      ),
      CategoryModel(
        title: localizations.kyr_work_safe_menu,
        subtitle: localizations.kyr_work_safe_title,
        icon: Icons.safety_check,
        content: localizations.kyr_work_safe_content,
        urlString: '',
      ),
      CategoryModel(
        title: localizations.kyr_work_discrim_menu,
        subtitle: localizations.kyr_work_discrim_title,
        icon: Icons.scale,
        content: localizations.kyr_work_discrim_content,
        urlString: '',
      ),
      CategoryModel(
        title: localizations.kyr_work_family_menu,
        subtitle: localizations.kyr_work_family_title,
        icon: Icons.family_restroom,
        content: localizations.kyr_work_family_content,
        urlString: '',
      ),
      CategoryModel(
        title: localizations.kyr_work_education_menu,
        subtitle: localizations.kyr_work_education_title,
        icon: Icons.school,
        content: localizations.kyr_work_education_content,
        urlString: '',
      ),
      CategoryModel(
        title: localizations.kyr_work_barrier_menu,
        subtitle: localizations.kyr_work_barrier_title,
        icon: Icons.stop_screen_share,
        content: localizations.kyr_work_barrier_content,
        urlString: '',
      ),
    ];
  }
}