import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/models/service_provider_contact_info.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:right_2_stay/utilities/database_service.dart';
import 'package:right_2_stay/utilities/url_launcher_helpers.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
import 'package:right_2_stay/widgets/custom_drawer_widget.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';
import 'package:right_2_stay/enums/app_screen.dart';
// import 'package:right_2_stay/utilities/app_localizations.dart';

class ViewLegalProvidersScreen extends StatefulWidget {
  final String providerType;
  const ViewLegalProvidersScreen({super.key, required this.providerType});
  @override
  State<ViewLegalProvidersScreen> createState() =>
      _ViewLegalProvidersScreenState();
}

class _ViewLegalProvidersScreenState extends State<ViewLegalProvidersScreen> {
  late Future<List<ServiceProviderContactInfo>> _providersFuture;
  AppScreen currentScreen = AppScreen.resources;
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _zipController = TextEditingController();
  String? _zipErrorText;
  String? _selectedState;
  String? _selectedRadius;

  Future<List<ServiceProviderContactInfo>> _loadProviders() async {
    final zip = _zipController.text.trim();
    final city = _cityController.text.trim();
    final state = _selectedState;
    final radius =
        _selectedRadius != null
            ? int.tryParse(_selectedRadius!.split(' ').first)
            : null;

    if (zip.isEmpty || zip.length != 5 || int.tryParse(zip) == null) {
      setState(() {
        _zipErrorText = AppLocalizations.of(context)!.service_invalid_zip_code;
      });
      return [];
    }

    return await DatabaseService.instance.searchProvidersByZipWithFilters(
      context: context,
      zipCode: zip,
      city: city,
      state: state,
      typeFilter: widget.providerType,
      radiusInMiles: radius,
    );
  }

  void _onSearchPressed() {
    final zip = _zipController.text.trim();

    if (zip.isEmpty || zip.length != 5 || int.tryParse(zip) == null) {
      setState(() {
        _zipErrorText = AppLocalizations.of(context)!.service_invalid_zip_code;
        _providersFuture = Future.value([]); // Clear results
      });
      return;
    }

    setState(() {
      _zipErrorText = null;
      _providersFuture = _loadProviders();
    });
  }

  @override
  void initState() {
    super.initState();
    _providersFuture = DatabaseService.instance.searchProviders(
      context: context,
      typeFilter: widget.providerType,
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    // final double screenHeight = MediaQuery.of(context).size.height;
    // final sizeBoxHeight = screenHeight * 0.01;
    // final sizedBoxWidth = screenWidth * 0.01;
    double iconSize = screenWidth * 0.055;
    iconSize = iconSize.clamp(18.0, 26.0);
    return Scaffold(
      drawer: const CustomDrawerWidget(),
      appBar: AppBar(
        title: Text(localizations.drawer_legal_help),
        actions: const [LanguageToggleButton()],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            // Header
            Card(
              /*
              style: Theme.of(context).textTheme.titleLarge,
          textAlign: TextAlign.center,
          maxLines: null,
          softWrap: true,
          overflow: TextOverflow.visible,
              */
              child: Container(
                decoration: CustomDecorations.gradientContainer(isActive: true),
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      localizations.view_service_provider_legal_title,
                      style: Theme.of(context).textTheme.titleLarge,
                      textAlign: TextAlign.center,
                      maxLines: null,
                      softWrap: true,
                      overflow: TextOverflow.visible,
                    ),
                    Text(
                      localizations.view_service_provider_legal_subtitle,
                      style: Theme.of(context).textTheme.labelLarge,
                      textAlign: TextAlign.center,
                      maxLines: null,
                      softWrap: true,
                      overflow: TextOverflow.visible,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Search Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextField(
                      controller: _cityController,
                      decoration: InputDecoration(
                        labelText: localizations.service_providers_city,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      decoration: InputDecoration(
                        labelText: localizations.service_providers_state,
                        border: const OutlineInputBorder(),
                      ),
                      items: _buildStateDropdownItems(),
                      onChanged: (value) {},
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _zipController,
                      decoration: InputDecoration(
                        labelText: localizations.service_providers_zip,
                        border: const OutlineInputBorder(),
                        errorText: _zipErrorText,
                      ),
                      keyboardType: TextInputType.number,
                      maxLength: 5,
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      decoration: InputDecoration(
                        labelText: localizations.view_service_providers_search,
                        border: const OutlineInputBorder(),
                      ),
                      value: _selectedRadius,
                      items: _buildRadiusDropdownItems(),
                      onChanged: (value) {
                        setState(() {
                          _selectedRadius = value;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: _onSearchPressed,
                      icon: Icon(
                        Icons.search,
                        size: iconSize * 1.5,
                        color: Color(0xFFFFFFFF),
                      ),
                      label: Text(
                        localizations.service_search,
                        style: Theme.of(
                          context,
                        ).textTheme.titleMedium?.copyWith(color: Colors.white),
                        textAlign: TextAlign.center,
                        maxLines: null,
                        softWrap: true,
                        overflow: TextOverflow.visible,
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF148F33), // Button color
                        padding: EdgeInsets.all(8.0), // Padding
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            8.0,
                          ), // Rounded corners
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Results
            FutureBuilder<List<ServiceProviderContactInfo>>(
              future: _providersFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const CircularProgressIndicator();
                }
                if (snapshot.hasError || snapshot.data?.isEmpty == true) {
                  return Text(localizations.service_providers_no_results);
                }
                return ListView.builder(
                  itemCount: snapshot.data!.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final provider = snapshot.data![index];
                    return ListTile(
                      title: Text(
                        provider.companyName,
                        style: Theme.of(
                          context,
                        ).textTheme.labelLarge?.copyWith(color: Colors.black),
                        textAlign: TextAlign.center,
                        maxLines: null,
                        softWrap: true,
                        overflow: TextOverflow.visible,
                      ),
                      subtitle: Text(
                        '${provider.city}, ${provider.state}',
                        style: Theme.of(
                          context,
                        ).textTheme.labelLarge?.copyWith(color: Colors.black),
                        textAlign: TextAlign.center,
                        maxLines: null,
                        softWrap: true,
                        overflow: TextOverflow.visible,
                      ),
                      trailing: Text(
                        '${provider.distance ?? ''} mi',
                        style: Theme.of(
                          context,
                        ).textTheme.labelLarge?.copyWith(color: Colors.black),
                        textAlign: TextAlign.center,
                        maxLines: null,
                        softWrap: true,
                        overflow: TextOverflow.visible,
                      ),
                    );
                  },
                );
              },
            ),

            const SizedBox(height: 12),

            // Ask A Lawyer Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      localizations.view_service_provider_legal_services,
                      style: Theme.of(context).textTheme.titleMedium,
                      textAlign: TextAlign.center,
                      maxLines: null,
                      softWrap: true,
                      overflow: TextOverflow.visible,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      localizations.view_service_provider_ask_lawyer_subtitle,
                      style: Theme.of(context).textTheme.labelLarge,
                      textAlign: TextAlign.center,
                      maxLines: null,
                      softWrap: true,
                      overflow: TextOverflow.visible,
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed:
                          () => UrlLauncherHelper.launchWebsite(
                            'https://your-call-url.com',
                          ),
                      child: Text(
                        localizations.view_service_provider_ask_lawyer,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Get Immediate Legal Protection Card
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      localizations
                          .view_service_provider_immediate_legal_help_title,
                      style: Theme.of(context).textTheme.titleMedium,
                      textAlign: TextAlign.center,
                      maxLines: null,
                      softWrap: true,
                      overflow: TextOverflow.visible,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      localizations
                          .view_service_provider_immediate_legal_help_subtitle,
                      style: Theme.of(context).textTheme.labelLarge,
                      textAlign: TextAlign.center,
                      maxLines: null,
                      softWrap: true,
                      overflow: TextOverflow.visible,
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed:
                          () => UrlLauncherHelper.launchWebsite(
                            'https://your-help-url.com',
                          ),
                      icon: const Icon(Icons.shield),
                      label: Text(
                        localizations
                            .view_service_provider_immediate_legal_help_button,
                        style: Theme.of(context).textTheme.labelLarge,
                        textAlign: TextAlign.center,
                        maxLines: null,
                        softWrap: true,
                        overflow: TextOverflow.visible,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(
        currentScreen: AppScreen.legal,
      ),
    );
  }

  // Widget _buildLabelText(String label, String value, BuildContext context) {
  //   return RichText(
  //     text: TextSpan(
  //       style: DefaultTextStyle.of(context).style,
  //       children: [
  //         TextSpan(
  //           text: '$label ',
  //           style: Theme.of(context).textTheme.labelLarge,
  //         ),
  //         TextSpan(text: value, style: Theme.of(context).textTheme.labelSmall),
  //       ],
  //     ),
  //   );
  // }

  List<DropdownMenuItem<String>> _buildStateDropdownItems() {
    const states = [
      'Alabama',
      'Alaska',
      'Arizona',
      'Arkansas',
      'California',
      'Colorado',
      'Connecticut',
      'Delaware',
      'Florida',
      'Georgia',
      'Hawaii',
      'Idaho',
      'Illinois',
      'Indiana',
      'Iowa',
      'Kansas',
      'Kentucky',
      'Louisiana',
      'Maine',
      'Maryland',
      'Massachusetts',
      'Michigan',
      'Minnesota',
      'Mississippi',
      'Missouri',
      'Montana',
      'Nebraska',
      'Nevada',
      'New Hampshire',
      'New Jersey',
      'New Mexico',
      'New York',
      'North Carolina',
      'North Dakota',
      'Ohio',
      'Oklahoma',
      'Oregon',
      'Pennsylvania',
      'Rhode Island',
      'South Carolina',
      'South Dakota',
      'Tennessee',
      'Texas',
      'Utah',
      'Vermont',
      'Virginia',
      'Washington',
      'West Virginia',
      'Wisconsin',
      'Wyoming',
    ];

    return states.map((state) {
      return DropdownMenuItem<String>(value: state, child: Text(state));
    }).toList();
  }

  List<DropdownMenuItem<String>> _buildRadiusDropdownItems() {
    const radii = [
      '10 miles',
      '25 miles',
      '50 miles',
      '100 miles',
      '250 miles',
    ];

    return radii.map((radius) {
      return DropdownMenuItem<String>(value: radius, child: Text(radius));
    }).toList();
  }
}
