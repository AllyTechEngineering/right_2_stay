import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/bloc/navigator_cubit/navigator_app_cubit.dart';
import 'package:right_2_stay/models/drawer_item_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:right_2_stay/screens/know_your_rights_screen.dart';
// import 'package:right_2_stay/screens/service_provider_contact_screen.dart';
// import 'package:right_2_stay/screens/about_us_screen.dart';
// import 'package:right_2_stay/screens/settings_screen.dart';
// import 'package:right_2_stay/screens/find_jobs_screen.dart';

List<DrawerItemModel> getDrawerItems(BuildContext context) {
  final localizations = AppLocalizations.of(context)!;
  return [
    DrawerItemModel(
      icon: Icons.gavel,
      title: localizations.your_rights_title,
      onTap: () {
        context.read<NavigatorAppCubit>().navigateTo(AppScreen.knowYourRights);
        Navigator.pop(context); // Close the drawer.
      },
    ),
    DrawerItemModel(
      icon: Icons.help,
      title: localizations.service_providers_title,
      onTap: () {
        context.read<NavigatorAppCubit>().navigateTo(AppScreen.services);
        Navigator.pop(context);
      },
    ),
    DrawerItemModel(
      icon: Icons.how_to_reg,
      title: localizations.service_type_immigration,
      onTap: () {
        context.read<NavigatorAppCubit>().navigateTo(AppScreen.resources);
        Navigator.pop(context);
      },
    ),
    DrawerItemModel(
      icon: Icons.handyman,
      title: localizations.find_jobs_title,
      onTap: () {
        context.read<NavigatorAppCubit>().navigateTo(AppScreen.findJobs);
        Navigator.pop(context);
      },
    ),
    DrawerItemModel(
      icon: Icons.info,
      title: localizations.about_us_title,
      onTap: () {
        context.read<NavigatorAppCubit>().navigateTo(AppScreen.aboutUs);
        Navigator.pop(context);
      },
    ),
    DrawerItemModel(
      icon: Icons.settings,
      title: localizations.settings_title,
      onTap: () {
        context.read<NavigatorAppCubit>().navigateTo(AppScreen.settings);
        Navigator.pop(context);
      },
    ),
  ];
}
