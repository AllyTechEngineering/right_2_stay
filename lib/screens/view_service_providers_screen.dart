// import 'package:flutter/material.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
// import 'package:right_2_stay/models/service_provider_contact_info.dart';
// import 'package:right_2_stay/utilities/database_service.dart';
// import 'package:right_2_stay/utilities/url_launcher_helpers.dart';
// import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
// import 'package:right_2_stay/widgets/custom_drawer_widget.dart';
// import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';
// import 'package:right_2_stay/enums/app_screen.dart';
// import 'package:right_2_stay/utilities/app_localizations.dart';

// class ViewServiceProvidersScreen extends StatefulWidget {
//   final String providerType;
//   const ViewServiceProvidersScreen({super.key, required this.providerType});
//   @override
//   State<ViewServiceProvidersScreen> createState() =>
//       _ViewServiceProvidersScreenState();
// }

// class _ViewServiceProvidersScreenState
//     extends State<ViewServiceProvidersScreen> {
//   Future<List<ServiceProviderContactInfo>>? _providersFuture;
//   AppScreen currentScreen = AppScreen.resources;
//   final TextEditingController _zipController = TextEditingController();
//   String? _zipErrorText;

//   Future<List<ServiceProviderContactInfo>> _loadProviders({String? zip}) async {
//     if (zip != null && zip.isNotEmpty) {
//       debugPrint('ZIP: $zip');
//       return await DatabaseService.instance.searchProvidersByZip(
//         typeFilter: widget.providerType,
//         zipCode: zip,
//         context: context,
//       );
//     } else {
//       //   return await DatabaseService.instance.searchProviders(
//       //     context: context,
//       //     typeFilter: widget.providerType,
//       //   );
//       return [];
//     }
//   }

//   @override
//   void initState() {
//     super.initState();
//     // _providersFuture = DatabaseService.instance.searchProviders(
//     //   context: context,
//     //   typeFilter: widget.providerType,
//     // );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final localizations = AppLocalizations.of(context)!;
//     final double screenWidth = MediaQuery.of(context).size.width;
//     final double screenHeight = MediaQuery.of(context).size.height;
//     // final sizeBoxHeight = screenHeight * 0.01;
//     // final sizedBoxWidth = screenWidth * 0.01;
//     double iconSize = screenWidth * 0.055;
//     iconSize = iconSize.clamp(18.0, 26.0);
//     return Scaffold(
//       appBar: AppBar(
//         toolbarHeight: screenHeight * 0.10,
//         title: Text(
//           '${LocalizationUtils.getLocalizedCategoryLabel(widget.providerType, localizations)} ${localizations.service_providers}',
//           style: Theme.of(context).textTheme.titleLarge,
//           textAlign: TextAlign.center,
//           maxLines: null,
//           softWrap: true,
//           overflow: TextOverflow.visible,
//         ),
//         actions: const [LanguageToggleButton()],
//       ),
//       drawer: const CustomDrawerWidget(),
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Column(
//             children: [
//               // SizedBox(height: sizeBoxHeight),
//               Text(
//                 localizations.service_enter_zip_code,
//                 style: Theme.of(
//                   context,
//                 ).textTheme.titleMedium?.copyWith(color: Color(0xFF000000)),
//                 textAlign: TextAlign.center,
//                 maxLines: 3,
//                 softWrap: true,
//                 overflow: TextOverflow.ellipsis,
//               ),
//               Padding(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 16,
//                   vertical: 12,
//                 ),
//                 child: Row(
//                   children: [
//                     Expanded(
//                       flex: 3,
//                       child: TextField(
//                         controller: _zipController,
//                         keyboardType: TextInputType.number,
//                         maxLength: 5,
//                         decoration: InputDecoration(
//                           labelText: localizations.service_providers_zip,
//                           hintText: 'e.g. 90210',
//                           border: const OutlineInputBorder(),
//                           errorText: _zipErrorText,
//                           counterText: '',
//                           contentPadding: const EdgeInsets.symmetric(
//                             horizontal: 12,
//                             vertical: 10,
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 8),
//                     Expanded(
//                       flex: 2,
//                       child: ElevatedButton(
//                         onPressed: () {
//                           final zip = _zipController.text.trim();
//                           // ZIP validation
//                           if (zip.isEmpty ||
//                               zip.length != 5 ||
//                               int.tryParse(zip) == null) {
//                             setState(() {
//                               _zipErrorText =
//                                   localizations.service_invalid_zip_code;
//                             });
//                             return;
//                           }
//                           setState(() {
//                             _zipErrorText = null;
//                             _providersFuture = _loadProviders(zip: zip);
//                           });
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Color(0xFF148F33), // Button color
//                           padding: EdgeInsets.all(8.0), // Padding
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(
//                               8.0,
//                             ), // Rounded corners
//                           ),
//                         ),
//                         child: Text(
//                           localizations.service_search,
//                           style: Theme.of(context).textTheme.titleMedium
//                               ?.copyWith(color: Colors.white),
//                           textAlign: TextAlign.center,
//                           maxLines: 3,
//                           softWrap: true,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Expanded(
//                 child:
//                     _providersFuture == null
//                         ? Center(
//                           child: Text(
//                             localizations.service_enter_zip_code,
//                             style: Theme.of(context).textTheme.labelLarge
//                                 ?.copyWith(color: const Color(0xFF000000)),
//                           ),
//                         )
//                         : FutureBuilder<List<ServiceProviderContactInfo>>(
//                           future: _providersFuture,
//                           builder: (context, snapshot) {
//                             if (snapshot.connectionState ==
//                                 ConnectionState.waiting) {
//                               return const Center(
//                                 child: CircularProgressIndicator(),
//                               );
//                             } else if (snapshot.hasError) {
//                               return Center(
//                                 child: Text(
//                                   localizations.service_providers_loading_error,
//                                   style: Theme.of(context).textTheme.labelLarge
//                                       ?.copyWith(color: Color(0xFF000000)),
//                                   textAlign: TextAlign.start,
//                                   maxLines: 3,
//                                   softWrap: true,
//                                   overflow: TextOverflow.ellipsis,
//                                 ),
//                               );
//                             } else if (!snapshot.hasData ||
//                                 snapshot.data!.isEmpty) {
//                               return Center(
//                                 child: Text(
//                                   localizations.service_providers_no_results,
//                                   style: Theme.of(
//                                     context,
//                                   ).textTheme.labelLarge?.copyWith(
//                                     color: const Color(0xFF000000),
//                                   ),
//                                 ),
//                               );
//                             }
//                             final providers = snapshot.data!;
//                             return ListView.builder(
//                               itemCount: providers.length,
//                               itemBuilder: (context, index) {
//                                 final provider = providers[index];
//                                 return Card(
//                                   margin: const EdgeInsets.symmetric(
//                                     horizontal: 12,
//                                     vertical: 6,
//                                   ),
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(8),
//                                   ),
//                                   elevation: 3,
//                                   child: ListTile(
//                                     title: Text(
//                                       '${LocalizationUtils.getLocalizedCategoryLabel(widget.providerType, localizations)} ${localizations.service_providers}',
//                                       style:
//                                           Theme.of(
//                                             context,
//                                           ).textTheme.titleLarge,
//                                       textAlign: TextAlign.center,
//                                       maxLines: 3,
//                                       softWrap: true,
//                                       overflow: TextOverflow.ellipsis,
//                                     ),
//                                     subtitle: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         if (provider.distance != null) ...[
//                                           Padding(
//                                             padding: const EdgeInsets.only(
//                                               bottom: 6.0,
//                                             ),
//                                             child: Text(
//                                               '${provider.distance} mi ${localizations.service_providers_away}',
//                                               style: Theme.of(
//                                                 context,
//                                               ).textTheme.labelSmall?.copyWith(
//                                                 fontStyle: FontStyle.italic,
//                                                 color: Colors.grey[700],
//                                               ),
//                                             ),
//                                           ),
//                                         ],
//                                         _buildLabelText(
//                                           localizations
//                                               .service_providers_company_name,
//                                           provider.companyName,
//                                           context,
//                                         ),
//                                         _buildLabelText(
//                                           localizations
//                                               .service_providers_contact_name,
//                                           provider.contactName,
//                                           context,
//                                         ),
//                                         _buildLabelText(
//                                           localizations
//                                               .service_providers_address,
//                                           provider.streetAddress,
//                                           context,
//                                         ),
//                                         _buildLabelText(
//                                           localizations.service_providers_city,
//                                           provider.city,
//                                           context,
//                                         ),
//                                         _buildLabelText(
//                                           localizations.service_providers_state,
//                                           provider.state,
//                                           context,
//                                         ),
//                                         _buildLabelText(
//                                           localizations.service_providers_zip,
//                                           provider.zipCode,
//                                           context,
//                                         ),

//                                         // Mobile Phone - tappable
//                                         GestureDetector(
//                                           onTap:
//                                               () =>
//                                                   UrlLauncherHelper.launchPhone(
//                                                     provider.mobilePhoneNumber,
//                                                     context,
//                                                   ),
//                                           child: _buildLabelText(
//                                             localizations
//                                                 .service_providers_mobile_phone,
//                                             provider.mobilePhoneNumber,
//                                             context,
//                                           ),
//                                         ),

//                                         // Office Phone - tappable
//                                         GestureDetector(
//                                           onTap:
//                                               () =>
//                                                   UrlLauncherHelper.launchPhone(
//                                                     provider.officePhoneNumber,context
//                                                   ),
//                                           child: _buildLabelText(
//                                             localizations
//                                                 .service_providers_office_phone,
//                                             provider.officePhoneNumber,
//                                             context,
//                                           ),
//                                         ),

//                                         // Email - tappable
//                                         GestureDetector(
//                                           onTap:
//                                               () =>
//                                                   UrlLauncherHelper.launchEmail(
//                                                     provider.emailAddress,context
//                                                   ),
//                                           child: _buildLabelText(
//                                             localizations
//                                                 .service_providers_email,
//                                             provider.emailAddress,
//                                             context,
//                                           ),
//                                         ),

//                                         // Website - tappable
//                                         GestureDetector(
//                                           onTap:
//                                               () =>
//                                                   UrlLauncherHelper.launchWebsite(
//                                                     provider.websiteUrl,context
//                                                   ),
//                                           child: _buildLabelText(
//                                             localizations
//                                                 .service_providers_website,
//                                             provider.websiteUrl,
//                                             context,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     contentPadding: const EdgeInsets.symmetric(
//                                       horizontal: 16,
//                                       vertical: 12,
//                                     ),
//                                     isThreeLine: true,
//                                   ),
//                                 );
//                               },
//                             );
//                           },
//                         ),
//               ),
//             ],
//           ),
//         ),
//       ),
//       bottomNavigationBar: const CustomBottomNavBar(
//         currentScreen: AppScreen.legal,
//       ),
//     );
//   }

//   Widget _buildLabelText(String label, String value, BuildContext context) {
//     return RichText(
//       text: TextSpan(
//         style: DefaultTextStyle.of(context).style,
//         children: [
//           TextSpan(
//             text: '$label ',
//             style: Theme.of(context).textTheme.labelLarge,
//           ),
//           TextSpan(text: value, style: Theme.of(context).textTheme.labelSmall),
//         ],
//       ),
//     );
//   }
// }
