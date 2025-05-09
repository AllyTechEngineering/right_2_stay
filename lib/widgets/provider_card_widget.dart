// ignore_for_file: avoid_string_literals_inside_widget
import 'package:right_2_stay/models/srv_prov_contact_info_model.dart';
import 'package:right_2_stay/screens_utilities.dart';
import 'package:right_2_stay/utilities/url_launcher_helpers.dart';
// import 'package:right_2_stay/widgets/provider_detail_dialog.dart';

class ProviderCardWidget extends StatelessWidget {
  final SrvProvContactInfoModel provider;

  const ProviderCardWidget({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    final sizedBoxWidth = screenWidth * 0.01;
    final sizedBoxHeight = screenHeight * 0.01;
    double iconSize = screenWidth * 0.055;
    iconSize = iconSize.clamp(18.0, 26.0);
    return SafeArea(
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        elevation: 3,
        shadowColor: Theme.of(context).colorScheme.onSurface,
        margin: EdgeInsets.symmetric(vertical: screenWidth * 0.02),
        child: InkWell(
          onTap: () {
            // showDialog<void>(
            //   context: context,
            //   builder: (_) => ProviderDetailDialog(provider: provider),
            // );
          },
          child: Padding(
            padding: EdgeInsets.all(screenWidth * 0.02),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                /// Top Row: Profile Image + Name, Firm, Rating
                Padding(
                  padding: EdgeInsets.all(sizedBoxWidth * 0.2),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ClipRRect(
                        child:
                            (provider.image == '/placeholder.svg')
                                ? Image.asset(
                                  'assets/images/man_headshot_placeholder.png',
                                  width: screenWidth * 0.14,
                                  height: 50,
                                  fit: BoxFit.cover,
                                )
                                : Image.network(
                                  provider.image,
                                  width: screenWidth * 0.14,
                                  height: 50,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Image.asset(
                                      'assets/images/man_headshot_placeholder.png',
                                      width: screenWidth * 0.14,
                                      height: 50,
                                      fit: BoxFit.cover,
                                    );
                                  },
                                ),
                      ),
                      SizedBox(width: sizedBoxWidth),
                      Flexible(
                        child: Padding(
                          padding: EdgeInsets.all(sizedBoxWidth * 0.2),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                provider.companyName,
                                style: Theme.of(
                                  context,
                                ).textTheme.titleMedium?.copyWith(
                                  color:
                                      Theme.of(context).colorScheme.onSurface,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: null,
                                softWrap: true,
                                overflow: TextOverflow.visible,
                              ),
                              SizedBox(height: sizedBoxHeight),
                              Text(
                                provider.contactName,
                                style: Theme.of(
                                  context,
                                ).textTheme.titleSmall?.copyWith(
                                  color:
                                      Theme.of(context).colorScheme.onSurface,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: null,
                                softWrap: true,
                                overflow: TextOverflow.visible,
                              ),
                              SizedBox(height: sizedBoxHeight),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: sizedBoxHeight),

                /// Location
                Padding(
                  padding: EdgeInsets.all(sizedBoxWidth * 0.2),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.location_on,
                        size: iconSize * 1.5,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                      SizedBox(width: sizedBoxWidth),
                      Flexible(
                        child: Text(
                          '${provider.streetAddress} ${provider.city}, ${provider.state}, ${provider.zipCode}\n${provider.distance} ${localizations.service_providers_distance}',
                          style: Theme.of(
                            context,
                          ).textTheme.labelLarge?.copyWith(
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                          textAlign: TextAlign.left,
                          maxLines: null,
                          softWrap: true,
                          overflow: TextOverflow.visible,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: sizedBoxHeight),

                /// Experience
                Padding(
                  padding: EdgeInsets.all(sizedBoxWidth * 0.2),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.calendar_today,
                        size: iconSize * 1.5,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                      SizedBox(width: sizedBoxWidth * 1.5),
                      Text(
                        '${provider.experience} ${localizations.service_providers_years_of_experience}',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: null,
                        softWrap: true,
                        overflow: TextOverflow.visible,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: sizedBoxHeight * .5),
                // Contact Info
                Padding(
                  padding: EdgeInsets.all(sizedBoxWidth * 0.2),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.email,
                        size: iconSize * 1.5,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                      SizedBox(width: sizedBoxWidth * 1.5),
                      Expanded(
                        child: TextButton(
                          onPressed:
                              () => UrlLauncherHelper.launchEmail(
                                provider.emailAddress,
                                context,
                              ),
                          style: TextButton.styleFrom(
                            fixedSize: Size(
                              screenWidth * 0.6,
                              screenHeight * 0.05,
                            ),
                            padding: EdgeInsets.all(8.0),
                            tapTargetSize: MaterialTapTargetSize.padded,
                            enableFeedback: true,
                            visualDensity: VisualDensity.compact,
                            elevation: 3.0,
                            shadowColor:
                                Theme.of(context).colorScheme.onSurface,
                            backgroundColor: Colors.white70,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.0),
                              side: BorderSide(
                                color: Theme.of(context).colorScheme.onSurface,
                                width: 1.0,
                              ),
                            ),
                          ),
                          child: Text(
                            provider.emailAddress,
                            style: Theme.of(
                              context,
                            ).textTheme.labelLarge?.copyWith(
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: null,
                            softWrap: true,
                            overflow: TextOverflow.visible,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: sizedBoxHeight * .5),
                Padding(
                  padding: EdgeInsets.all(sizedBoxWidth * 0.2),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.phone,
                        size: iconSize * 1.5,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                      SizedBox(width: sizedBoxWidth * 1.5),
                      Expanded(
                        child: TextButton(
                          onPressed:
                              () => UrlLauncherHelper.launchPhone(
                                provider.officePhoneNumber,
                                context,
                              ),
                          style: TextButton.styleFrom(
                            fixedSize: Size(
                              screenWidth * 0.6,
                              screenHeight * 0.05,
                            ),
                            padding: EdgeInsets.all(8.0),
                            backgroundColor: Colors.white70,
                            elevation: 3.0,
                            shadowColor:
                                Theme.of(context).colorScheme.onSurface,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.0),
                              side: BorderSide(
                                color: Theme.of(context).colorScheme.onSurface,
                                width: 1.0,
                              ),
                            ),
                          ),
                          child: Text(
                            provider.officePhoneNumber,
                            style: Theme.of(
                              context,
                            ).textTheme.labelLarge?.copyWith(
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: null,
                            softWrap: true,
                            overflow: TextOverflow.visible,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: sizedBoxHeight * .5),
                Padding(
                  padding: EdgeInsets.all(sizedBoxWidth * 0.2),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.link,
                        size: iconSize * 1.5,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                      SizedBox(width: sizedBoxWidth * 1.5),
                      Expanded(
                        child: TextButton(
                          onPressed:
                              () => UrlLauncherHelper.launchWebsite(
                                provider.websiteUrl,
                                context,
                              ),
                          style: TextButton.styleFrom(
                            fixedSize: Size(
                              screenWidth * 0.6,
                              screenHeight * 0.05,
                            ),
                            padding: EdgeInsets.all(8.0),
                            backgroundColor: Colors.white70,
                            elevation: 3.0,
                            shadowColor:
                                Theme.of(context).colorScheme.onSurface,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.0),
                              side: BorderSide(
                                color: Theme.of(context).colorScheme.onSurface,
                                width: 1.0,
                              ),
                            ),
                          ),
                          child: Text(
                            provider.websiteUrl,
                            style: Theme.of(
                              context,
                            ).textTheme.labelLarge?.copyWith(
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: null,
                            softWrap: true,
                            overflow: TextOverflow.visible,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // SizedBox(height: sizedBoxHeight),
                /// Languages
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.start,
                //   crossAxisAlignment: CrossAxisAlignment.center,
                //   children: [
                //     Icon(
                //       Icons.translate,
                //       size: iconSize * 1.5,
                //       color: Colors.black,
                //     ),
                //     SizedBox(width: sizedBoxWidth),
                //     Text(
                //       'English, Hindi',
                //       style: Theme.of(
                //         context,
                //       ).textTheme.labelMedium?.copyWith(color: Colors.black),
                //       textAlign: TextAlign.center,
                //       maxLines: null,
                //       softWrap: true,
                //       overflow: TextOverflow.visible,
                //     ),
                //   ],
                // ),
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.start,
                //   crossAxisAlignment: CrossAxisAlignment.center,
                //   children: [
                //     Icon(Icons.star, size: iconSize * 1.5, color: Colors.orange),
                //     SizedBox(width: sizedBoxWidth),
                //     Text(
                //       '4.9 (143 reviews)',
                //       style: Theme.of(
                //         context,
                //       ).textTheme.labelLarge?.copyWith(color: Colors.black),
                //       textAlign: TextAlign.center,
                //       maxLines: null,
                //       softWrap: true,
                //       overflow: TextOverflow.visible,
                //     ),
                //   ],
                // ),
                // SizedBox(height: sizedBoxHeight),

                /// Specialties (static for now)
                // Wrap(
                //   spacing: 8,
                //   children: [
                //     Chip(
                //       label: Text(
                //         'Family Immigration',
                //         style: Theme.of(
                //           context,
                //         ).textTheme.labelSmall?.copyWith(color: Colors.black),
                //         textAlign: TextAlign.center,
                //         maxLines: null,
                //         softWrap: true,
                //         overflow: TextOverflow.visible,
                //       ),
                //     ),
                //     Chip(
                //       label: Text(
                //         'Employment Visas',
                //         style: Theme.of(
                //           context,
                //         ).textTheme.labelSmall?.copyWith(color: Colors.black),
                //         textAlign: TextAlign.center,
                //         maxLines: null,
                //         softWrap: true,
                //         overflow: TextOverflow.visible,
                //       ),
                //     ),
                //     Chip(
                //       label: Text(
                //         '+1 more',
                //         style: Theme.of(
                //           context,
                //         ).textTheme.labelSmall?.copyWith(color: Colors.black),
                //         textAlign: TextAlign.center,
                //         maxLines: null,
                //         softWrap: true,
                //         overflow: TextOverflow.visible,
                //       ),
                //     ),
                //   ],
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
