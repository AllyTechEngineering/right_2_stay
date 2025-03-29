import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/enums/bottom_nav_screen.dart';
import 'package:right_2_stay/models/service_provider_contact_info.dart';
import 'package:right_2_stay/utilities/database_service.dart';
import 'package:right_2_stay/utilities/url_launcher_helpers.dart';
import 'package:right_2_stay/widgets/bottom_nav_bar_with_routing.dart';
import 'package:right_2_stay/widgets/custom_drawer_widget.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';
import 'package:right_2_stay/enums/app_screen.dart';
import 'package:right_2_stay/utilities/app_localizations.dart';

class ViewServiceProvidersScreen extends StatefulWidget {
  final String providerType;
  const ViewServiceProvidersScreen({super.key, required this.providerType});
  @override
  State<ViewServiceProvidersScreen> createState() =>
      _ViewServiceProvidersScreenState();
}

class _ViewServiceProvidersScreenState
    extends State<ViewServiceProvidersScreen> {
  late Future<List<ServiceProviderContactInfo>> _providersFuture;
  AppScreen currentScreen = AppScreen.resources;
  @override
  void initState() {
    super.initState();
    _providersFuture = DatabaseService.instance.searchProviders(
      typeFilter: widget.providerType,
    );
    //debugPrint('Provider type: ${widget.providerType}');
  }
  /*
  All of the service types have been translated in the localization file.
  "service_type_legal": "Legal",
    "@service_type_legal": {
        "description": "Label for service type legal services"
    },
  */

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    final sizeBoxHeight = screenHeight * 0.01;
    final sizedBoxWidth = screenWidth * 0.01;
    double iconSize = screenWidth * 0.055;
    iconSize = iconSize.clamp(18.0, 26.0);
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: screenHeight * 0.10,
        title: Text(
          LocalizationUtils.getLocalizedCategoryLabel(
            widget.providerType,
            localizations,
          ),
        ),
        actions: const [LanguageToggleButton()],
      ),
      drawer: const CustomDrawerWidget(),
      body: FutureBuilder<List<ServiceProviderContactInfo>>(
        future: _providersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                localizations.service_providers_loading_error,
                style: Theme.of(
                  context,
                ).textTheme.labelLarge?.copyWith(color: Color(0xFF000000)),
                textAlign: TextAlign.start,
                maxLines: 3,
                softWrap: true,
                overflow: TextOverflow.ellipsis,
              ),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Text(
                localizations.service_providers_no_results,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: const Color(0xFF000000),
                ),
              ),
            );
          }
          final providers = snapshot.data!;
          return ListView.builder(
            itemCount: providers.length,
            itemBuilder: (context, index) {
              final provider = providers[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 3,
                child: ListTile(
                  title: Text(
                    LocalizationUtils.getLocalizedCategoryLabel(
                      provider.typeOfBusiness,
                      localizations,
                    ),
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 6),
                      _buildLabelText(
                        localizations.service_providers_company_name,
                        provider.companyName,
                        context,
                      ),
                      _buildLabelText(
                        localizations.service_providers_contact_name,
                        provider.contactName,
                        context,
                      ),
                      _buildLabelText(
                        localizations.service_providers_address,
                        provider.streetAddress,
                        context,
                      ),
                      _buildLabelText(
                        localizations.service_providers_city,
                        provider.city,
                        context,
                      ),
                      _buildLabelText(
                        localizations.service_providers_state,
                        provider.state,
                        context,
                      ),
                      _buildLabelText(
                        localizations.service_providers_zip,
                        provider.zipCode,
                        context,
                      ),

                      // Mobile Phone - tappable
                      GestureDetector(
                        onTap:
                            () => UrlLauncherHelper.launchPhone(
                              provider.mobilePhoneNumber,
                            ),
                        child: _buildLabelText(
                          localizations.service_providers_mobile_phone,
                          provider.mobilePhoneNumber,
                          context,
                        ),
                      ),

                      // Office Phone - tappable
                      GestureDetector(
                        onTap:
                            () => UrlLauncherHelper.launchPhone(
                              provider.officePhoneNumber,
                            ),
                        child: _buildLabelText(
                          localizations.service_providers_office_phone,
                          provider.officePhoneNumber,
                          context,
                        ),
                      ),

                      // Email - tappable
                      GestureDetector(
                        onTap:
                            () => UrlLauncherHelper.launchEmail(
                              provider.emailAddress,
                            ),
                        child: _buildLabelText(
                          localizations.service_providers_email,
                          provider.emailAddress,
                          context,
                        ),
                      ),

                      // Website - tappable
                      GestureDetector(
                        onTap:
                            () => UrlLauncherHelper.launchWebsite(
                              provider.websiteUrl,
                            ),
                        child: _buildLabelText(
                          localizations.service_providers_website,
                          provider.websiteUrl,
                          context,
                        ),
                      ),
                    ],
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  isThreeLine: true,
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: BottomNavBarWithRouting(
        currentScreen: BottomNavScreen.legal,
      ),
    );
  }

  Widget _buildLabelText(String label, String value, BuildContext context) {
    return RichText(
      text: TextSpan(
        style: DefaultTextStyle.of(context).style,
        children: [
          TextSpan(
            text: '$label ',
            style: Theme.of(context).textTheme.labelLarge,
          ),
          TextSpan(text: value, style: Theme.of(context).textTheme.labelSmall),
        ],
      ),
    );
  }
}
