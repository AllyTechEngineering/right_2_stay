// rights_data.dart
import 'package:flutter/material.dart';
import 'package:right_2_stay/models/category_model.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ConsulateCatList {
  static List<CategoryModel> getCategory(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return [
      CategoryModel(
        title: localizations.country_argentina,
        icon: Icons.favorite_outline,
        content: localizations.disclaimer_content,
        urlString: 'https://findahealthcenter.hrsa.gov/',
      ),
      CategoryModel(
        title: localizations.country_bolivia,
        icon: Icons.local_hospital_outlined,
        content: localizations.disclaimer_content,
        urlString: 'https://nafcclinics.org/find-clinic/',
      ),
      CategoryModel(
        title: localizations.country_chile,
        icon: Icons.info_outline,
        content: localizations.disclaimer_content,
        urlString: null,
      ),
      CategoryModel(
        title: localizations.country_colombia,
        icon: Icons.health_and_safety,
        content: localizations.kyr_healthcare_one_content,
        urlString: localizations.healthcare_rights_url,
      ),
      CategoryModel(
        title: localizations.country_costa_rica,
        icon: Icons.verified,
        content: localizations.kyr_healthcare_two_content,
        urlString: localizations.healthcare_rights_url,
      ),
      CategoryModel(
        title: localizations.country_cuba,
        icon: Icons.badge,
        content: localizations.kyr_healthcare_three_content,
        urlString: localizations.healthcare_rights_url,
      ),
      CategoryModel(
        title: localizations.country_dominican_republic,
        icon: Icons.family_restroom,
        content: localizations.kyr_healthcare_four_content,
        urlString: localizations.healthcare_rights_url,
      ),
      CategoryModel(
        title: localizations.country_ecuador,
        icon: Icons.fingerprint,
        content: localizations.kyr_healthcare_five_content,
        urlString: localizations.healthcare_rights_url,
      ),
      CategoryModel(
        title: localizations.country_ecuador,
        icon: Icons.translate,
        content: localizations.kyr_healthcare_six_content,
        urlString: localizations.healthcare_rights_url,
      ),
      CategoryModel(
        title: localizations.country_el_salvador,
        subtitle: localizations.kyr_healthcare_seven_title,
        icon: Icons.local_hospital,
        content: localizations.kyr_healthcare_seven_content,
        urlString: localizations.healthcare_rights_url,
      ),
      CategoryModel(
        title: localizations.country_equatorial_guinea,
        subtitle: localizations.kyr_healthcare_seven_title,
        icon: Icons.local_hospital,
        content: localizations.kyr_healthcare_seven_content,
        urlString: localizations.healthcare_rights_url,
      ),
      CategoryModel(
        title: localizations.country_guatemala,
        subtitle: localizations.kyr_healthcare_seven_title,
        icon: Icons.local_hospital,
        content: localizations.kyr_healthcare_seven_content,
        urlString: localizations.healthcare_rights_url,
      ),
      CategoryModel(
        title: localizations.country_honduras,
        subtitle: localizations.kyr_healthcare_seven_title,
        icon: Icons.local_hospital,
        content: localizations.kyr_healthcare_seven_content,
        urlString: localizations.healthcare_rights_url,
      ),
      CategoryModel(
        title: localizations.country_mexico,
        subtitle: localizations.kyr_healthcare_seven_title,
        icon: Icons.local_hospital,
        content: localizations.kyr_healthcare_seven_content,
        urlString: localizations.healthcare_rights_url,
      ),
      CategoryModel(
        title: localizations.country_nicaragua,
        subtitle: localizations.kyr_healthcare_seven_title,
        icon: Icons.local_hospital,
        content: localizations.kyr_healthcare_seven_content,
        urlString: localizations.healthcare_rights_url,
      ),
      CategoryModel(
        title: localizations.country_panama,
        subtitle: localizations.kyr_healthcare_seven_title,
        icon: Icons.local_hospital,
        content: localizations.kyr_healthcare_seven_content,
        urlString: localizations.healthcare_rights_url,
      ),
      CategoryModel(
        title: localizations.country_paraguay,
        subtitle: localizations.kyr_healthcare_seven_title,
        icon: Icons.local_hospital,
        content: localizations.kyr_healthcare_seven_content,
        urlString: localizations.healthcare_rights_url,
      ),
      CategoryModel(
        title: localizations.country_peru,
        subtitle: localizations.kyr_healthcare_seven_title,
        icon: Icons.local_hospital,
        content: localizations.kyr_healthcare_seven_content,
        urlString: localizations.healthcare_rights_url,
      ),
      CategoryModel(
        title: localizations.country_puerto_rico,
        subtitle: localizations.kyr_healthcare_seven_title,
        icon: Icons.local_hospital,
        content: localizations.kyr_healthcare_seven_content,
        urlString: localizations.healthcare_rights_url,
      ),
      CategoryModel(
        title: localizations.country_spain,
        subtitle: localizations.kyr_healthcare_seven_title,
        icon: Icons.local_hospital,
        content: localizations.kyr_healthcare_seven_content,
        urlString: localizations.healthcare_rights_url,
      ),
      CategoryModel(
        title: localizations.country_uruguay,
        subtitle: localizations.kyr_healthcare_seven_title,
        icon: Icons.local_hospital,
        content: localizations.kyr_healthcare_seven_content,
        urlString: localizations.healthcare_rights_url,
      ),
      CategoryModel(
        title: localizations.country_venezuela,
        subtitle: localizations.kyr_healthcare_seven_title,
        icon: Icons.flag_outlined,
        content: localizations.kyr_healthcare_seven_content,
        urlString: localizations.healthcare_rights_url,
      ),
    ];
  }
}
