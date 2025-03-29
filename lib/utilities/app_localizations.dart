//import 'package:flutter/foundation.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
// import 'package:right_2_stay/screens_utilities.dart';

class LocalizationUtils {
  static String getLocalizedCategoryLabel(String type, AppLocalizations localizations) {
    //debugPrint('getLocalizedCategoryLabel called with type: $type');
    switch (type.toLowerCase()) {
      case 'legal':
        //debugPrint(localizations.service_type_legal);
        return localizations.service_type_legal;
      case 'food':
        return localizations.service_type_food;
      case 'consulate':
        return localizations.service_type_consulate;
      case 'benefits':
        return localizations.service_type_benefits;
      case 'travel':
        return localizations.service_type_travel;
      case 'housing':
        return localizations.service_type_housing;
      case 'jobs':
        return localizations.service_type_jobs;
      case 'immigration':
        return localizations.service_type_immigration;
      case 'healthcare':
        return localizations.service_type_healthcare;
      case 'education':
        return localizations.service_type_education;
      case 'transportation':
    
        return localizations.service_type_transportation;
      default:
        return type;
    }
  }
}