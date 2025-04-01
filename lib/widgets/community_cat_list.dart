// rights_data.dart
import 'package:flutter/material.dart';
import 'package:right_2_stay/models/category_model.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CommunityCatList {
  static List<CategoryModel> getCategory(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return [
      CategoryModel(
        title: localizations.community_social_services,
        icon: Icons.people_alt_outlined,
        content: '',
        urlString: localizations.community_service_url_one,
      ),
      CategoryModel(
        title: localizations.community_social_california,
        icon: Icons.people_alt_outlined,
        content: '',
        urlString: localizations.community_service_url_two,
      ),
      CategoryModel(
        title: localizations.community_social_washington,
        icon: Icons.people_alt_outlined,
        content: '',
        urlString: localizations.community_service_url_three,
      ),
      CategoryModel(
        title: localizations.community_social_ohio,
        icon: Icons.people_alt_outlined,
        content: '',
        urlString: localizations.community_service_url_four,
      ),
      CategoryModel(
        title: localizations.community_social_spanish_community,
        icon: Icons.people_alt_outlined,
        content: '',
        urlString: localizations.community_service_url_five,
      ),
      CategoryModel(
        title: localizations.community_social_family_support,
        icon: Icons.people_alt_outlined,
        content: '',
        urlString: localizations.community_service_url_six,
      ),
    ];
  }
}
