import 'package:right_2_stay/models/service_provider_contact_info.dart';
import 'package:right_2_stay/screens_utilities.dart';
import 'package:right_2_stay/widgets/provider_detail_dialog.dart';

class ProviderCardWidget extends StatelessWidget {
  final ServiceProviderContactInfo provider;

  const ProviderCardWidget({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    // final localizations = AppLocalizations.of(context)!;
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
        shadowColor: Colors.black,
        margin: EdgeInsets.symmetric(vertical: screenWidth * 0.02),
        child: InkWell(
          onTap: () {
            showDialog<void>(
              context: context,
              builder: (_) => ProviderDetailDialog(provider: provider),
            );
          },
          child: Padding(
            padding: EdgeInsets.all(screenWidth * 0.01),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                /// Top Row: Profile Image + Name, Firm, Rating
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipOval(
                      child: Image.asset(
                        'assets/images/statue_liberty.png',
                        width: screenWidth * 0.14,
                        height: 50,
                        fit: BoxFit.cover,
                      ),
                    ),
                    SizedBox(width: sizedBoxWidth),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            provider.companyName,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(color: Colors.black),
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
                            ).textTheme.titleSmall?.copyWith(color: Colors.black),
                            textAlign: TextAlign.center,
                            maxLines: null,
                            softWrap: true,
                            overflow: TextOverflow.visible,
                          ),
                          SizedBox(height: sizedBoxHeight),
                        ],
                      ),
                    ),
                  ],
                ),
      
                SizedBox(height: sizedBoxHeight),
      
                /// Location
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.location_on,
                      size: iconSize * 1.5,
                      color: Colors.black,
                    ),
                    SizedBox(width: sizedBoxWidth),
                    Flexible(
                      child: Text(
                        '${provider.streetAddress} ${provider.city}, ${provider.state}, ${provider.zipCode}',
                        style: Theme.of(
                          context,
                        ).textTheme.labelLarge?.copyWith(color: Colors.black),
                        textAlign: TextAlign.left,
                        maxLines: null,
                        softWrap: true,
                        overflow: TextOverflow.visible,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: sizedBoxHeight),
                /// Distance
                if (provider.distance != null && provider.distance!.isNotEmpty)
                  Text(
                    '${provider.distance} miles away',
                    style: Theme.of(
                      context,
                    ).textTheme.labelLarge?.copyWith(color: Colors.black),
                    textAlign: TextAlign.center,
                    maxLines: null,
                    softWrap: true,
                    overflow: TextOverflow.visible,
                  ),
                SizedBox(height: sizedBoxHeight),
                /// Experience
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.calendar_today,
                      size: iconSize * 1.5,
                      color: Colors.black,
                    ),
                    SizedBox(width: sizedBoxWidth),
                    Text(
                      '26 years experience',
                      style: Theme.of(
                        context,
                      ).textTheme.labelMedium?.copyWith(color: Colors.black),
                      textAlign: TextAlign.center,
                      maxLines: null,
                      softWrap: true,
                      overflow: TextOverflow.visible,
                    ),
                  ],
                ),
                SizedBox(height: sizedBoxHeight),
                /// Languages
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.translate,
                      size: iconSize * 1.5,
                      color: Colors.black,
                    ),
                    SizedBox(width: sizedBoxWidth),
                    Text(
                      'English, Hindi',
                      style: Theme.of(
                        context,
                      ).textTheme.labelMedium?.copyWith(color: Colors.black),
                      textAlign: TextAlign.center,
                      maxLines: null,
                      softWrap: true,
                      overflow: TextOverflow.visible,
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(Icons.star, size: iconSize * 1.5, color: Colors.orange),
                    SizedBox(width: sizedBoxWidth),
                    Text(
                      '4.9 (143 reviews)',
                      style: Theme.of(
                        context,
                      ).textTheme.labelLarge?.copyWith(color: Colors.black),
                      textAlign: TextAlign.center,
                      maxLines: null,
                      softWrap: true,
                      overflow: TextOverflow.visible,
                    ),
                  ],
                ),
                SizedBox(height: sizedBoxHeight),
      
                /// Specialties (static for now)
                Wrap(
                  spacing: 8,
                  children: [
                    Chip(
                      label: Text(
                        'Family Immigration',
                        style: Theme.of(
                          context,
                        ).textTheme.labelSmall?.copyWith(color: Colors.black),
                        textAlign: TextAlign.center,
                        maxLines: null,
                        softWrap: true,
                        overflow: TextOverflow.visible,
                      ),
                    ),
                    Chip(
                      label: Text(
                        'Employment Visas',
                        style: Theme.of(
                          context,
                        ).textTheme.labelSmall?.copyWith(color: Colors.black),
                        textAlign: TextAlign.center,
                        maxLines: null,
                        softWrap: true,
                        overflow: TextOverflow.visible,
                      ),
                    ),
                    Chip(
                      label: Text(
                        '+1 more',
                        style: Theme.of(
                          context,
                        ).textTheme.labelSmall?.copyWith(color: Colors.black),
                        textAlign: TextAlign.center,
                        maxLines: null,
                        softWrap: true,
                        overflow: TextOverflow.visible,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
