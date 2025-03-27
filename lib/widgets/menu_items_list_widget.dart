// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:right_2_stay/bloc/navigator_cubit/navigator_app_cubit.dart';
// import 'package:right_2_stay/models/menu_item_model.dart';
// import 'package:right_2_stay/utilities/custom_decorations.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';

// class MenuItemsList extends StatelessWidget {
//   const MenuItemsList({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final localizations = AppLocalizations.of(context)!;
//    final double screenWidth = MediaQuery.of(context).size.width;

//     final List<MenuItem> menuItems = [
//       MenuItem(
//         title: localizations.your_rights_title,
//         icon: Icons.gavel,
//         route: AppScreen.knowYourRights,
//       ),
//       MenuItem(
//         title: localizations.healthcare_title,
//         icon: Icons.local_hospital,
//         route: AppScreen.healthCare,
//       ),
//       MenuItem(
//         title: localizations.work_rights_title,
//         icon: Icons.handyman,
//         route: AppScreen.workRights,
//       ),
//       MenuItem(
//         title: localizations.legal_help_title,
//         icon: Icons.balance,
//         route: AppScreen.legalHelp,
//       ),
//       MenuItem(
//         title: localizations.education_title,
//         icon: Icons.school,
//         route: AppScreen.education,
//       ),
//       MenuItem(
//         title: localizations.financial_help_title,
//         icon: Icons.attach_money,
//         route: AppScreen.financialHelp,
//       ),
//       MenuItem(
//         title: localizations.community_support_title,
//         icon: Icons.groups,
//         route: AppScreen.communitySupport,
//       ),
//       MenuItem(
//         title: localizations.immigration_help_title,
//         icon: Icons.how_to_reg,
//         route: AppScreen.immigrationHelp,
//       ),
//       MenuItem(
//         title: localizations.deportation_title,
//         icon: Icons.emergency,
//         route: AppScreen.emergencies,
//       ),
//       MenuItem(
//         title: localizations.police_stops_title,
//         icon: Icons.local_police,
//         route: AppScreen.policeStops,
//       ),
//       MenuItem(
//         title: localizations.ice_raids_title,
//         icon: Icons.warning,
//         route: AppScreen.iceRaids,
//       ),
//       MenuItem(
//         title: localizations.provider_detail_title,
//         icon: Icons.miscellaneous_services,
//         route: AppScreen.services,
//       ),
//       MenuItem(
//         title: localizations.resources_title,
//         icon: Icons.library_books,
//         route: AppScreen.resources,
//       ),
//       MenuItem(
//         title: localizations.find_jobs_title,
//         icon: Icons.search,
//         route: AppScreen.findJobs,
//       ),
//       MenuItem(
//         title: localizations.about_us_title,
//         icon: Icons.info,
//         route: AppScreen.aboutUs,
//       ),
//       MenuItem(
//         title: localizations.settings_title,
//         icon: Icons.settings,
//         route: AppScreen.settings,
//       ),
//     ];

//     return SingleChildScrollView(
//       child: Column(
//         children:
//             menuItems.map((item) {
//               return Card(
//                 margin: const EdgeInsets.all(8.0),
//                 child: Container(
//                   decoration: CustomDecorations.gradientContainer(
//                     isActive: true,
//                   ),
//                   child: ListTile(
//                     leading: Icon(item.icon, size: 40),
//                     title: Text(
//                       item.title,
//                       style: const TextStyle(
//                         fontSize: 16.0,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     trailing: const Icon(Icons.chevron_right),
//                     onTap: () {
//                       context.read<NavigatorAppCubit>().navigateTo(item.route);
//                     },
//                   ),
//                 ),
//               );
//             }).toList(),
//       ),
//     );
//   }
// }
