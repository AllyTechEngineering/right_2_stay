// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
// import 'package:right_2_stay/bloc/data_cubit/service_provider_contact_info_cubit.dart';
// import 'package:right_2_stay/screens/service_provider_contact_screen.dart';
// import 'package:right_2_stay/utilities/custom_decorations.dart';
// import 'package:right_2_stay/utilities/list_of_states.dart';
// import 'package:right_2_stay/widgets/scrollable_bottom_nav_bar.dart';
// import 'package:right_2_stay/enums/app_screen.dart';

// // Helper function to return the localized state name.
// String getLocalizedState(BuildContext context, String stateKey) {
//   final localizations = AppLocalizations.of(context)!;
//   switch (stateKey) {
//     case 'alabama':
//       return localizations.state_alabama;
//     case 'alaska':
//       return localizations.state_alaska;
//     case 'arizona':
//       return localizations.state_arizona;
//     case 'arkansas':
//       return localizations.state_arkansas;
//     case 'california':
//       return localizations.state_california;
//     case 'colorado':
//       return localizations.state_colorado;
//     case 'connecticut':
//       return localizations.state_connecticut;
//     case 'delaware':
//       return localizations.state_delaware;
//     case 'florida':
//       return localizations.state_florida;
//     case 'georgia':
//       return localizations.state_georgia;
//     case 'hawaii':
//       return localizations.state_hawaii;
//     case 'idaho':
//       return localizations.state_idaho;
//     case 'illinois':
//       return localizations.state_illinois;
//     case 'indiana':
//       return localizations.state_indiana;
//     case 'iowa':
//       return localizations.state_iowa;
//     case 'kansas':
//       return localizations.state_kansas;
//     case 'kentucky':
//       return localizations.state_kentucky;
//     case 'louisiana':
//       return localizations.state_louisiana;
//     case 'maine':
//       return localizations.state_maine;
//     case 'maryland':
//       return localizations.state_maryland;
//     case 'massachusetts':
//       return localizations.state_massachusetts;
//     case 'michigan':
//       return localizations.state_michigan;
//     case 'minnesota':
//       return localizations.state_minnesota;
//     case 'mississippi':
//       return localizations.state_mississippi;
//     case 'missouri':
//       return localizations.state_missouri;
//     case 'montana':
//       return localizations.state_montana;
//     case 'nebraska':
//       return localizations.state_nebraska;
//     case 'nevada':
//       return localizations.state_nevada;
//     case 'new hampshire':
//       return localizations.state_new_hampshire;
//     case 'new jersey':
//       return localizations.state_new_jersey;
//     case 'new mexico':
//       return localizations.state_new_mexico;
//     case 'new york':
//       return localizations.state_new_york;
//     case 'north carolina':
//       return localizations.state_north_carolina;
//     case 'north dakota':
//       return localizations.state_north_dakota;
//     case 'ohio':
//       return localizations.state_ohio;
//     case 'oklahoma':
//       return localizations.state_oklahoma;
//     case 'oregon':
//       return localizations.state_oregon;
//     case 'pennsylvania':
//       return localizations.state_pennsylvania;
//     case 'rhode island':
//       return localizations.state_rhode_island;
//     case 'south carolina':
//       return localizations.state_south_carolina;
//     case 'south dakota':
//       return localizations.state_south_dakota;
//     case 'tennessee':
//       return localizations.state_tennessee;
//     case 'texas':
//       return localizations.state_texas;
//     case 'utah':
//       return localizations.state_utah;
//     case 'vermont':
//       return localizations.state_vermont;
//     case 'virginia':
//       return localizations.state_virginia;
//     case 'washington':
//       return localizations.state_washington;
//     case 'west virginia':
//       return localizations.state_west_virginia;
//     case 'wisconsin':
//       return localizations.state_wisconsin;
//     case 'wyoming':
//       return localizations.state_wyoming;
//     default:
//       return stateKey;
//   }
// }

// class ServiceProvidersScreen extends StatefulWidget {
//   const ServiceProvidersScreen({super.key});

//   @override
//   ServiceProvidersScreenState createState() => ServiceProvidersScreenState();
// }

// class ServiceProvidersScreenState extends State<ServiceProvidersScreen> {
//   AppScreen currentScreen = AppScreen.services;
//   String _selectedTypeFilter = '';
//   String _selectedStateFilter = '';

//   // Fixed service types.
//   final List<String> _typeOptions = [
//     'legal',
//     'food',
//     'consulate',
//     'benefits',
//     'travel',
//     'housing',
//     'jobs',
//     'immigration',
//   ];

//   @override
//   Widget build(BuildContext context) {
//     final localizations = AppLocalizations.of(context)!;
//     final double screenWidth = MediaQuery.of(context).size.width;
//     return BlocProvider<ServiceProviderContactInfoCubit>(
//       create: (_) => ServiceProviderContactInfoCubit(),
//       child: Builder(
//         builder: (context) {
//           return Scaffold(
//             appBar: AppBar(
//               toolbarHeight: MediaQuery.of(context).size.height * 0.10,
//               title: Text(localizations.service_providers_title),
//               leading: IconButton(
//                 icon: const Icon(Icons.arrow_back),
//                 onPressed: () {
//                   Navigator.pushNamed(context, '/home');
//                 },
//               ),
//             ),
//             body: Column(
//               children: [
//                 // Filters: Two dropdowns – one for service type and one for state.
//                 Padding(
//                   padding: const EdgeInsets.symmetric(
//                     vertical: 8.0,
//                     horizontal: 8.0,
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       // Service Type Dropdown.
//                       Padding(
//                         padding: const EdgeInsets.symmetric(
//                           vertical: 4.0,
//                           horizontal: 4.0,
//                         ),
//                         child: SizedBox(
//                           width: 170.0,
//                           height: 70.0,
//                           child: DropdownButtonFormField<String>(
//                             itemHeight: 48.0,
//                             style: const TextStyle(
//                               fontSize: 16.0,
//                               color: Colors.black,
//                               fontFamily: 'OpenSans',
//                               fontWeight: FontWeight.bold,
//                             ),
//                             alignment: Alignment.center,
//                             value:
//                                 _selectedTypeFilter.isNotEmpty
//                                     ? _selectedTypeFilter
//                                     : null,
//                             decoration: InputDecoration(
//                               labelText: localizations.filter_service_type,
//                               labelStyle: const TextStyle(
//                                 fontSize: 16.0,
//                                 color: Colors.black,
//                                 fontFamily: 'OpenSans',
//                                 fontWeight: FontWeight.bold,
//                               ),
//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                             ),
//                             items:
//                                 _typeOptions.map((typeKey) {
//                                   String display;
//                                   switch (typeKey) {
//                                     case 'legal':
//                                       display =
//                                           localizations.service_type_legal;
//                                       break;
//                                     case 'food':
//                                       display = localizations.service_type_food;
//                                       break;
//                                     case 'consulate':
//                                       display =
//                                           localizations.service_type_consulate;
//                                       break;
//                                     case 'benefits':
//                                       display =
//                                           localizations.service_type_benefits;
//                                       break;
//                                     case 'travel':
//                                       display =
//                                           localizations.service_type_travel;
//                                       break;
//                                     case 'housing':
//                                       display =
//                                           localizations.service_type_housing;
//                                       break;
//                                     case 'jobs':
//                                       display = localizations.service_type_jobs;
//                                       break;
//                                     case 'immigration':
//                                       display =
//                                           localizations
//                                               .service_type_immigration;
//                                       break;
//                                     default:
//                                       display = typeKey;
//                                   }
//                                   return DropdownMenuItem<String>(
//                                     alignment: Alignment.center,
//                                     value: typeKey,
//                                     child: Padding(
//                                       padding: const EdgeInsets.symmetric(
//                                         vertical: 2.0,
//                                         horizontal: 4.0,
//                                       ),
//                                       child: Text(
//                                         display,
//                                         style: TextStyle(
//                                           color: Colors.black,
//                                           fontSize: 16.0,
//                                           fontWeight: FontWeight.bold,
//                                           fontFamily: 'Open Sans',
//                                         ),
//                                       ),
//                                     ),
//                                   );
//                                 }).toList(),
//                             onChanged: (value) {
//                               setState(() {
//                                 _selectedTypeFilter = value ?? '';
//                               });
//                               context
//                                   .read<ServiceProviderContactInfoCubit>()
//                                   .search(
//                                     typeFilter: _selectedTypeFilter,
//                                     stateFilter: _selectedStateFilter,
//                                   );
//                             },
//                             isExpanded: true,
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 8.0),
//                       // State Dropdown using usStateKeys from list_of_states.dart.
//                       Padding(
//                         padding: const EdgeInsets.symmetric(
//                           vertical: 4.0,
//                           horizontal: 4.0,
//                         ),
//                         child: SizedBox(
//                           height: 70.0,
//                           width: 170.0,
//                           child: DropdownButtonFormField<String>(
//                             itemHeight: 48.0,
//                             value:
//                                 _selectedStateFilter.isNotEmpty
//                                     ? _selectedStateFilter
//                                     : null,
//                             decoration: InputDecoration(
//                               constraints: BoxConstraints(maxHeight: 50.0),
//                               labelText: localizations.filter_state,
//                               labelStyle: const TextStyle(
//                                 color: Colors.black,
//                                 fontSize: 12.0,
//                               ),
//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                             ),
//                             items:
//                                 usStateKeys.map((stateKey) {
//                                   return DropdownMenuItem<String>(
//                                     alignment: Alignment.center,
//                                     value: stateKey,
//                                     child: Padding(
//                                       padding: const EdgeInsets.symmetric(
//                                         vertical: 2.0,
//                                         horizontal: 4.0,
//                                       ),
//                                       child: Text(
//                                         getLocalizedState(context, stateKey),
//                                         style: TextStyle(
//                                           color: Colors.black,
//                                           fontSize: 16.0,
//                                           fontWeight: FontWeight.bold,
//                                           fontFamily: 'Open Sans',
//                                         ),
//                                       ),
//                                     ),
//                                   );
//                                 }).toList(),
//                             onChanged: (value) {
//                               setState(() {
//                                 _selectedStateFilter = value ?? '';
//                               });
//                               context
//                                   .read<ServiceProviderContactInfoCubit>()
//                                   .search(
//                                     typeFilter: _selectedTypeFilter,
//                                     stateFilter: _selectedStateFilter,
//                                   );
//                             },
//                             isExpanded: true,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 // List of provider cards.
//                 Expanded(
//                   child: BlocBuilder<
//                     ServiceProviderContactInfoCubit,
//                     ServiceProviderContactInfoState
//                   >(
//                     builder: (context, state) {
//                       if (state.providers.isEmpty) {
//                         return Center(
//                           child: Text(
//                             localizations.no_providers_found,
//                             style: const TextStyle(
//                               fontSize: 16.0,
//                               color: Colors.black,
//                               fontFamily: 'OpenSans',
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         );
//                       }
//                       return Stack(
//                         children: [
//                           // Background image fills the entire body.
//                           Positioned.fill(
//                             child: Image.asset(
//                               'assets/images/statue_liberty.png',
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                           ListView.builder(
//                             itemCount: state.providers.length,
//                             itemBuilder: (context, index) {
//                               final provider = state.providers[index];
//                               return Card(
//                                 margin: const EdgeInsets.all(8.0),
//                                 child: Container(
//                                   decoration:
//                                       CustomDecorations.gradientContainer(
//                                         isActive: true,
//                                       ),
//                                   child: ListTile(
//                                     title: Text(
//                                       provider.companyName,
//                                       style: const TextStyle(
//                                         fontSize: 16.0,
//                                         color: Colors.black,
//                                         fontFamily: 'OpenSans',
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                     subtitle: Text(
//                                       provider.contactName,
//                                       style: const TextStyle(
//                                         fontSize: 16.0,
//                                         color: Colors.black,
//                                         fontFamily: 'OpenSans',
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                     trailing: const Icon(Icons.chevron_right),
//                                     onTap: () {
//                                       Navigator.push(
//                                         context,
//                                         MaterialPageRoute<
//                                           ServiceProviderDetailScreen
//                                         >(
//                                           builder:
//                                               (context) =>
//                                                   ServiceProviderDetailScreen(
//                                                     provider: provider,
//                                                   ),
//                                         ),
//                                       );
//                                     },
//                                   ),
//                                 ),
//                               );
//                             },
//                           ),
//                         ],
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             ),
//             bottomNavigationBar: ScrollableBottomNavBar(
//               currentScreen: currentScreen,
//               onItemSelected: (selectedScreen) {
//                 setState(() {
//                   currentScreen = selectedScreen;
//                 });
//                 final route =
//                     {
//                       AppScreen.home: '/home',
//                       AppScreen.addContacts: '/contacts',
//                       AppScreen.rights: '/rights',
//                       AppScreen.legal: '/legal',
//                       AppScreen.resources: '/resources',
//                       AppScreen.services: '/services',
//                       AppScreen.jobs: '/jobs',
//                       AppScreen.settings: '/settings',
//                     }[selectedScreen];
//                 if (route != null) {
//                   Navigator.pushNamed(context, route);
//                 }
//               },
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
