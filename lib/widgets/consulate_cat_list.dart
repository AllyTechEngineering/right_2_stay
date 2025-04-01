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
        icon: Icons.flag_outlined,
        content: '',
        urlString:
            'https://travel.state.gov/content/travel/en/consularnotification/ConsularNotificationandAccess/Argentina.html',
      ),
      CategoryModel(
        title: localizations.country_bolivia,
        icon: Icons.flag_outlined,
        content: '',
        urlString:
            'https://travel.state.gov/content/travel/en/consularnotification/ConsularNotificationandAccess/BoliviaPlurinationalStateof.html',
      ),
      CategoryModel(
        title: localizations.country_chile,
        icon: Icons.flag_outlined,
        content: '',
        urlString:
            'https://travel.state.gov/content/travel/en/consularnotification/ConsularNotificationandAccess/Chile.html',
      ),
      CategoryModel(
        title: localizations.country_colombia,
        icon: Icons.flag_outlined,
        content: '',
        urlString:
            'https://travel.state.gov/content/travel/en/consularnotification/ConsularNotificationandAccess/Colombia.html',
      ),
      CategoryModel(
        title: localizations.country_costa_rica,
        icon: Icons.flag_outlined,
        content: '',
        urlString:
            'https://travel.state.gov/content/travel/en/consularnotification/ConsularNotificationandAccess/CostaRica.html',
      ),
      CategoryModel(
        title: localizations.country_cuba,
        icon: Icons.flag_outlined,
        content: '',
        urlString:
            'https://travel.state.gov/content/travel/en/consularnotification/ConsularNotificationandAccess/Cuba.html',
      ),
      CategoryModel(
        title: localizations.country_dominican_republic,
        icon: Icons.flag_outlined,
        content: '',
        urlString:
            'https://travel.state.gov/content/travel/en/consularnotification/ConsularNotificationandAccess/DominicanRepublic.html',
      ),
      CategoryModel(
        title: localizations.country_ecuador,
        icon: Icons.flag_outlined,
        content: '',
        urlString:
            'https://travel.state.gov/content/travel/en/consularnotification/ConsularNotificationandAccess/Ecuador.html',
      ),
      CategoryModel(
        title: localizations.country_el_salvador,
        icon: Icons.flag_outlined,
        content: '',
        urlString:
            'https://travel.state.gov/content/travel/en/consularnotification/ConsularNotificationandAccess/ElSalvador.html',
      ),
      CategoryModel(
        title: localizations.country_equatorial_guinea,
        icon: Icons.flag_outlined,
        content: '',
        urlString:
            'https://travel.state.gov/content/travel/en/consularnotification/ConsularNotificationandAccess/EquatorialGuinea.html',
      ),
      CategoryModel(
        title: localizations.country_guatemala,
        icon: Icons.flag_outlined,
        content: '',
        urlString:
            'https://travel.state.gov/content/travel/en/consularnotification/ConsularNotificationandAccess/Guatemala.html',
      ),
      CategoryModel(
        title: localizations.country_honduras,
        icon: Icons.flag_outlined,
        content: '',
        urlString:
            'https://travel.state.gov/content/travel/en/consularnotification/ConsularNotificationandAccess/Honduras.html',
      ),
      CategoryModel(
        title: localizations.country_mexico,
        icon: Icons.flag_outlined,
        content: '',
        urlString:
            'https://travel.state.gov/content/travel/en/consularnotification/ConsularNotificationandAccess/Mexico.html',
      ),
      CategoryModel(
        title: localizations.country_nicaragua,
        icon: Icons.flag_outlined,
        content: '',
        urlString:
            'https://travel.state.gov/content/travel/en/consularnotification/ConsularNotificationandAccess/Nicaragua.html',
      ),
      CategoryModel(
        title: localizations.country_panama,
        icon: Icons.flag_outlined,
        content: '',
        urlString:
            'https://travel.state.gov/content/travel/en/consularnotification/ConsularNotificationandAccess/Panama.html',
      ),
      CategoryModel(
        title: localizations.country_paraguay,
        icon: Icons.flag_outlined,
        content: '',
        urlString:
            'https://travel.state.gov/content/travel/en/consularnotification/ConsularNotificationandAccess/Paraguay.html',
      ),
      CategoryModel(
        title: localizations.country_peru,
        icon: Icons.flag_outlined,
        content: '',
        urlString:
            'https://travel.state.gov/content/travel/en/consularnotification/ConsularNotificationandAccess/Peru.html',
      ),
      CategoryModel(
        title: localizations.country_spain,
        icon: Icons.flag_outlined,
        content: '',
        urlString:
            'https://travel.state.gov/content/travel/en/consularnotification/ConsularNotificationandAccess/Spain.html',
      ),
      CategoryModel(
        title: localizations.country_uruguay,
        icon: Icons.flag_outlined,
        content: '',
        urlString:
            'https://travel.state.gov/content/travel/en/consularnotification/ConsularNotificationandAccess/Uruguay.html',
      ),
      CategoryModel(
        title: localizations.country_venezuela,
        icon: Icons.flag_outlined,
        content: '',
        urlString:
            'https://travel.state.gov/content/travel/en/consularnotification/ConsularNotificationandAccess/VenezuelaBolivarianRepublicof.html',
      ),
    ];
  }
}
