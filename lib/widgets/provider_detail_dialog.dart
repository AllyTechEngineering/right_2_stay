// import 'package:right_2_stay/models/service_provider_contact_info.dart';
// import 'package:right_2_stay/screens_utilities.dart';
// import 'package:right_2_stay/utilities/url_launcher_helpers.dart';

// class ProviderDetailDialog extends StatelessWidget {
//   final ServiceProviderContactInfo provider;

//   const ProviderDetailDialog({super.key, required this.provider});

//   @override
//   Widget build(BuildContext context) {
//     final localizations = AppLocalizations.of(context)!;
//     final double screenWidth = MediaQuery.of(context).size.width;
//     final double screenHeight = MediaQuery.of(context).size.height;
//     final sizedBoxWidth = screenWidth * 0.01;
//     final sizedBoxHeight = screenHeight * 0.01;
//     double iconSize = screenWidth * 0.055;
//     iconSize = iconSize.clamp(18.0, 26.0);
//     return SafeArea(
//       child: Dialog(
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: SingleChildScrollView(
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Top Row: Image + Name + Location
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     ClipRRect(
//                       borderRadius: BorderRadius.circular(8),
//                       child: Image.asset(
//                         'assets/images/statue_liberty.png',
//                         width: screenWidth * 0.12,
//                         height: screenHeight * 0.07,
//                         fit: BoxFit.cover,
//                       ),
//                     ),
//                     SizedBox(width: sizedBoxWidth),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             provider.companyName,
//                             style: Theme.of(
//                               context,
//                             ).textTheme.titleMedium?.copyWith(
//                               color: Theme.of(context).colorScheme.onSurface,
//                             ),
//                             textAlign: TextAlign.left,
//                             maxLines: null,
//                             softWrap: true,
//                             overflow: TextOverflow.visible,
//                           ),
//                           SizedBox(height: sizedBoxHeight),
//                           Text(
//                             provider.contactName,
//                             style: Theme.of(
//                               context,
//                             ).textTheme.titleSmall?.copyWith(
//                               color: Theme.of(context).colorScheme.onSurface,
//                             ),
//                             textAlign: TextAlign.center,
//                             maxLines: null,
//                             softWrap: true,
//                             overflow: TextOverflow.visible,
//                           ),
//                           SizedBox(height: sizedBoxHeight),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: sizedBoxHeight * .5),
//                 // Address
//                 Flexible(
//                   child: Text(
//                     '${provider.streetAddress}, ${provider.city}, ${provider.state}, ${provider.zipCode}',
//                     style: Theme.of(context).textTheme.labelMedium?.copyWith(
//                       color: Theme.of(context).colorScheme.onSurface,
//                     ),
//                     textAlign: TextAlign.left,
//                     maxLines: null,
//                     softWrap: true,
//                     overflow: TextOverflow.visible,
//                   ),
//                 ),
//                 Text(
//                   '${provider.distance} miles away',
//                   style: Theme.of(context).textTheme.labelMedium?.copyWith(
//                     color: Theme.of(context).colorScheme.onSurface,
//                   ),
//                   textAlign: TextAlign.center,
//                   maxLines: null,
//                   softWrap: true,
//                   overflow: TextOverflow.visible,
//                 ),
//                 SizedBox(height: sizedBoxHeight * .5),
//                 // Contact Info
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Icon(
//                       Icons.email,
//                       size: iconSize * 1.5,
//                       color: Theme.of(context).colorScheme.onSurface,
//                     ),
//                     SizedBox(width: sizedBoxWidth),
//                     TextButton(
//                       onPressed:
//                           () => UrlLauncherHelper.launchEmail(
//                             provider.emailAddress,
//                             context,
//                           ),
//                       style: TextButton.styleFrom(
//                         minimumSize: Size(88, 48), // Material default
//                         maximumSize: Size.infinite,
//                         tapTargetSize: MaterialTapTargetSize.padded,
//                         enableFeedback: true,
//                         visualDensity: VisualDensity.compact,
//                         elevation: 3.0,
//                         padding: EdgeInsets.all(8.0),
//                         backgroundColor: Colors.white70,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8.0),
//                           side: BorderSide(
//                             color: Theme.of(context).colorScheme.onSurface,
//                             width: 1.0,
//                           ),
//                         ),
//                       ),
//                       child: Text(
//                         provider.emailAddress,
//                         style: Theme.of(context).textTheme.labelLarge?.copyWith(
//                           color: Theme.of(context).colorScheme.onSurface,
//                         ),
//                         textAlign: TextAlign.center,
//                         maxLines: null,
//                         softWrap: true,
//                         overflow: TextOverflow.visible,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: sizedBoxHeight * .5),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Icon(
//                       Icons.phone,
//                       size: iconSize * 1.5,
//                       color: Theme.of(context).colorScheme.onSurface,
//                     ),
//                     const SizedBox(width: 8),
//                     TextButton(
//                       onPressed:
//                           () => UrlLauncherHelper.launchPhone(
//                             provider.officePhoneNumber,
//                             context,
//                           ),
//                       style: TextButton.styleFrom(
//                         padding: EdgeInsets.all(8.0),
//                         backgroundColor: Colors.white70,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8.0),
//                           side: BorderSide(
//                             color: Theme.of(context).colorScheme.onSurface,
//                             width: 1.0,
//                           ),
//                         ),
//                       ),
//                       child: Text(
//                         provider.officePhoneNumber,
//                         style: Theme.of(context).textTheme.labelLarge?.copyWith(
//                           color: Theme.of(context).colorScheme.onSurface,
//                         ),
//                         textAlign: TextAlign.center,
//                         maxLines: null,
//                         softWrap: true,
//                         overflow: TextOverflow.visible,
//                       ),
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: sizedBoxHeight * .5),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Icon(
//                       Icons.link,
//                       size: iconSize * 1.5,
//                       color: Theme.of(context).colorScheme.onSurface,
//                     ),
//                     SizedBox(width: sizedBoxWidth),
//                     TextButton(
//                       onPressed:
//                           () => UrlLauncherHelper.launchWebsite(
//                             provider.websiteUrl,
//                             context,
//                           ),
//                       style: TextButton.styleFrom(
//                         padding: EdgeInsets.all(8.0),
//                         backgroundColor: Colors.white70,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8.0),
//                           side: BorderSide(
//                             color: Theme.of(context).colorScheme.onSurface,
//                             width: 1.0,
//                           ),
//                         ),
//                       ),
//                       child: Text(
//                         provider.websiteUrl,
//                         style: Theme.of(context).textTheme.labelLarge?.copyWith(
//                           color: Theme.of(context).colorScheme.onSurface,
//                         ),
//                         textAlign: TextAlign.center,
//                         maxLines: null,
//                         softWrap: true,
//                         overflow: TextOverflow.visible,
//                       ),
//                     ),
//                   ],
//                 ),

//                 SizedBox(height: sizedBoxHeight * .5),

//                 // Specialties (Hardcoded for now)
//                 // Text(
//                 //   'Specialties - Hardcoded for now',
//                 //   style: Theme.of(
//                 //     context,
//                 //   ).textTheme.labelMedium?.copyWith(color: Colors.black),
//                 //   textAlign: TextAlign.left,
//                 //   maxLines: null,
//                 //   softWrap: true,
//                 //   overflow: TextOverflow.visible,
//                 // ),
//                 // Wrap(
//                 //   spacing: 8,
//                 //   children: [
//                 //     Chip(
//                 //       elevation: 3.0,
//                 //       label: Text(
//                 //         'Specialties hardcoded for now',
//                 //         style: Theme.of(
//                 //           context,
//                 //         ).textTheme.labelSmall?.copyWith(color: Colors.black),
//                 //         textAlign: TextAlign.left,
//                 //         maxLines: null,
//                 //         softWrap: true,
//                 //         overflow: TextOverflow.visible,
//                 //       ),
//                 //     ),
//                 //     Chip(
//                 //       elevation: 3.0,
//                 //       label: Text(
//                 //         'Specialties hardcoded for now',
//                 //         style: Theme.of(
//                 //           context,
//                 //         ).textTheme.labelSmall?.copyWith(color: Colors.black),
//                 //         textAlign: TextAlign.left,
//                 //         maxLines: null,
//                 //         softWrap: true,
//                 //         overflow: TextOverflow.visible,
//                 //       ),
//                 //     ),
//                 //     Chip(
//                 //       elevation: 3.0,
//                 //       label: Text(
//                 //         'For the practice - hardcoded for now',
//                 //         style: Theme.of(
//                 //           context,
//                 //         ).textTheme.labelSmall?.copyWith(color: Colors.black),
//                 //         textAlign: TextAlign.left,
//                 //         maxLines: null,
//                 //         softWrap: true,
//                 //         overflow: TextOverflow.visible,
//                 //       ),
//                 //     ),
//                 //   ],
//                 // ),

//                 // SizedBox(height: sizedBoxHeight * .5),

//                 // Action Buttons
//                 // Column(
//                 //   crossAxisAlignment: CrossAxisAlignment.stretch,
//                 //   children: [
//                 //     ElevatedButton.icon(
//                 //       onPressed:
//                 //           () => UrlLauncherHelper.launchPhone(
//                 //             provider.officePhoneNumber,
//                 //             context,
//                 //           ),
//                 //       icon: Icon(
//                 //         Icons.call,
//                 //         size: iconSize * 1.5,
//                 //         color: Colors.white,
//                 //       ),
//                 //       label: Text(
//                 //         localizations.label_office_phone,
//                 //         style: Theme.of(
//                 //           context,
//                 //         ).textTheme.titleMedium?.copyWith(color: Colors.white),
//                 //         textAlign: TextAlign.center,
//                 //         maxLines: null,
//                 //         softWrap: true,
//                 //         overflow: TextOverflow.visible,
//                 //       ),
//                 //       style: ElevatedButton.styleFrom(
//                 //         backgroundColor: Color(0xFF147107), // Button color
//                 //         padding: EdgeInsets.all(8.0), // Padding
//                 //         shape: RoundedRectangleBorder(
//                 //           borderRadius: BorderRadius.circular(
//                 //             8.0,
//                 //           ), // Rounded corners
//                 //         ),
//                 //       ),
//                 //     ),
//                 //     SizedBox(height: sizedBoxHeight * .5),
//                 //     ElevatedButton.icon(
//                 //       onPressed:
//                 //           () => UrlLauncherHelper.launchEmail(
//                 //             provider.emailAddress,
//                 //             context,
//                 //           ),
//                 //       icon: Icon(
//                 //         Icons.email,
//                 //         size: iconSize * 1.5,
//                 //         color: Colors.white,
//                 //       ),
//                 //       label: Text(
//                 //         localizations.label_email,
//                 //         style: Theme.of(
//                 //           context,
//                 //         ).textTheme.titleMedium?.copyWith(color: Colors.white),
//                 //         textAlign: TextAlign.center,
//                 //         maxLines: null,
//                 //         softWrap: true,
//                 //         overflow: TextOverflow.visible,
//                 //       ),
//                 //       style: ElevatedButton.styleFrom(
//                 //         backgroundColor: Color(0xFF147107), // Button color
//                 //         padding: EdgeInsets.all(8.0), // Padding
//                 //         shape: RoundedRectangleBorder(
//                 //           borderRadius: BorderRadius.circular(
//                 //             8.0,
//                 //           ), // Rounded corners
//                 //         ),
//                 //       ),
//                 //     ),
//                 //     SizedBox(height: sizedBoxHeight * .5),
//                 //     ElevatedButton.icon(
//                 //       onPressed:
//                 //           () => UrlLauncherHelper.launchWebsite(
//                 //             provider.websiteUrl,
//                 //             context,
//                 //           ),
//                 //       icon: Icon(
//                 //         Icons.public,
//                 //         size: iconSize * 1.5,
//                 //         color: Colors.white,
//                 //       ),
//                 //       label: Text(
//                 //         localizations.label_website,
//                 //         style: Theme.of(
//                 //           context,
//                 //         ).textTheme.titleMedium?.copyWith(color: Colors.white),
//                 //         textAlign: TextAlign.center,
//                 //         maxLines: null,
//                 //         softWrap: true,
//                 //         overflow: TextOverflow.visible,
//                 //       ),
//                 //       style: ElevatedButton.styleFrom(
//                 //         backgroundColor: Color(0xFF147107), // Button color
//                 //         padding: EdgeInsets.all(8.0), // Padding
//                 //         shape: RoundedRectangleBorder(
//                 //           borderRadius: BorderRadius.circular(
//                 //             8.0,
//                 //           ), // Rounded corners
//                 //         ),
//                 //       ),
//                 //     ),
//                 //   ],
//                 // ),
//                 SizedBox(height: sizedBoxHeight * .5),

//                 // Close Button
//                 Align(
//                   alignment: Alignment.centerRight,
//                   child: TextButton(
//                     onPressed: () => Navigator.pop(context),
//                     child: Text(
//                       localizations.label_close_dialog,
//                       style: Theme.of(context).textTheme.titleMedium?.copyWith(
//                         color: Theme.of(context).colorScheme.onSurface,
//                       ),
//                       textAlign: TextAlign.center,
//                       maxLines: null,
//                       softWrap: true,
//                       overflow: TextOverflow.visible,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
