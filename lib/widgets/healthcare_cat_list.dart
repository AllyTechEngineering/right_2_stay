// rights_data.dart
import 'package:flutter/material.dart';
import 'package:right_2_stay/models/category_model.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class HealthcareCatList {
  static List<CategoryModel> getCategory(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return [
      CategoryModel(
        title: localizations.healthcare_find_nearest,
        icon: Icons.favorite_outline,
        content: localizations.disclaimer_content,
        urlString: 'https://findahealthcenter.hrsa.gov/',
      ),
      CategoryModel(
        title: localizations.healthcare_find_clinic,
        icon: Icons.local_hospital_outlined,
        content: localizations.disclaimer_content,
        urlString: 'https://nafcclinics.org/find-clinic/',
      ),
      CategoryModel(
        title: localizations.healthcare_find_clinic,
        icon: Icons.local_hospital_outlined,
        content: localizations.disclaimer_content,
        urlString: 'https://www.freeclinics.com/',
      ),
      CategoryModel(
        title: localizations.disclaimer_title,
        icon: Icons.info_outline,
        content: localizations.disclaimer_content,
        urlString: null,
      ),
      CategoryModel(
        title: localizations.kyr_healthcare_one_title,
        icon: Icons.health_and_safety,
        content: localizations.kyr_healthcare_one_content,
        urlString: localizations.healthcare_rights_url,
      ),
      CategoryModel(
        title: localizations.kyr_healthcare_two_title,
        icon: Icons.verified,
        content: localizations.kyr_healthcare_two_content,
        urlString: localizations.healthcare_rights_url,
      ),
      CategoryModel(
        title: localizations.kyr_healthcare_three_title,
        icon: Icons.badge,
        content: localizations.kyr_healthcare_three_content,
        urlString: localizations.healthcare_rights_url,
      ),
      CategoryModel(
        title: localizations.kyr_healthcare_four_title,
        icon: Icons.family_restroom,
        content: localizations.kyr_healthcare_four_content,
        urlString: localizations.healthcare_rights_url,
      ),
      CategoryModel(
        title: localizations.kyr_healthcare_five_title,
        icon: Icons.fingerprint,
        content: localizations.kyr_healthcare_five_content,
        urlString: localizations.healthcare_rights_url,
      ),
      CategoryModel(
        title: localizations.kyr_healthcare_six_title,
        icon: Icons.translate,
        content: localizations.kyr_healthcare_six_content,
        urlString: localizations.healthcare_rights_url,
      ),
      CategoryModel(
        title: localizations.kyr_healthcare_seven_title,
        subtitle: localizations.kyr_healthcare_seven_title,
        icon: Icons.local_hospital,
        content: localizations.kyr_healthcare_seven_content,
        urlString: localizations.healthcare_rights_url,
      ),
    ];
  }
}
