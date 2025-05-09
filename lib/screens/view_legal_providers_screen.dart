// ignore_for_file: avoid_string_literals_inside_widget
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/models/srv_prov_contact_info_model.dart';
import 'package:right_2_stay/utilities/constants.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:right_2_stay/utilities/database_service.dart';
import 'package:right_2_stay/utilities/state_dropdown_helper.dart';
import 'package:right_2_stay/utilities/url_launcher_helpers.dart';
import 'package:right_2_stay/widgets/custom_app_bar_widget.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
import 'package:right_2_stay/widgets/custom_drawer_widget.dart';
import 'package:right_2_stay/enums/app_screen.dart';
import 'package:right_2_stay/widgets/provider_card_widget.dart';
// import 'package:right_2_stay/utilities/app_localizations.dart';

class ViewLegalProvidersScreen extends StatefulWidget {
  final String providerType;
  const ViewLegalProvidersScreen({super.key, required this.providerType});
  @override
  State<ViewLegalProvidersScreen> createState() =>
      _ViewLegalProvidersScreenState();
}

class _ViewLegalProvidersScreenState extends State<ViewLegalProvidersScreen> {
  Future<List<SrvProvContactInfoModel>>? _providersFuture;
  AppScreen currentScreen = AppScreen.resources;
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _zipController = TextEditingController();
  String? _zipErrorText;
  String? _radiusErrorText;
  String? _selectedRadius;
  String _sortBy = 'distance';
  String? _selectedState;

  Future<List<SrvProvContactInfoModel>> _loadProviders() async {
    final zip = _zipController.text.trim();
    final radius =
        _selectedRadius != null
            ? int.tryParse(_selectedRadius!.split(' ').first)
            : null;

    if (zip.isEmpty || zip.length != 5 || int.tryParse(zip) == null) {
      setState(() {
        _zipErrorText = AppLocalizations.of(context)!.service_invalid_zip_code;
      });
      return Future.value([]);
    }

    final results = await DatabaseService.instance
        .getAllLegalProvidersWithDistance(
          context: context,
          zipCode: zip,
          radiusInMiles: radius,
        );

    // Sort by selected field
    results.sort((a, b) {
      switch (_sortBy) {
        case 'city':
          return a.city.compareTo(b.city);
        case 'zip':
          return a.zipCode.compareTo(b.zipCode);
        case 'distance':
          final distanceA =
              double.tryParse(a.distance ?? '') ?? double.infinity;
          final distanceB =
              double.tryParse(b.distance ?? '') ?? double.infinity;
          return distanceA.compareTo(distanceB);
        case 'state':
        default:
          return a.state.compareTo(b.state);
      }
    });

    return results;
  }

  void _onSearchPressed() {
    final zip = _zipController.text.trim();
    final radius =
        _selectedRadius != null
            ? int.tryParse(_selectedRadius!.split(' ').first)
            : null;

    if (_selectedRadius == null || radius == null) {
      setState(() {
        _radiusErrorText = AppLocalizations.of(context)!.service_invalid_radius;
      });
      return;
    }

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

  // @override
  // void initState() {
  //   super.initState();
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     final localizations = AppLocalizations.of(context)!;
  //     setState(() {
  //       _selectedRadius = localizations.radius_25_miles;
  //     });
  //   });
  // }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final localizations = AppLocalizations.of(context)!;
    if (_selectedRadius == null) {
      _selectedRadius = localizations.radius_25_miles;
      return;
    }
    final milesOnly = _selectedRadius!.split(' ').first;

    final updatedRadii = {
      '10': localizations.radius_10_miles,
      '25': localizations.radius_25_miles,
      '50': localizations.radius_50_miles,
      '100': localizations.radius_100_miles,
      '250': localizations.radius_250_miles,
    };

    if (updatedRadii.containsKey(milesOnly)) {
      setState(() {
        _selectedRadius = updatedRadii[milesOnly];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    final sizedBoxWidth = screenWidth * 0.01;
    final sizedBoxHeight = screenHeight * 0.01;
    double iconSize = screenWidth * 0.055;
    iconSize = iconSize.clamp(18.0, 26.0);
    final double getToolBarHeight = screenHeight * Constants.kToolbarHeight;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.onTertiaryFixed,
      drawer: const CustomDrawerWidget(),
      appBar: CustomAppBarWidget(
        title: localizations.drawer_legal_help,
        getToolBarHeight: getToolBarHeight,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            screenWidth * 0.02, // left
            screenHeight * 0.02, // top
            screenWidth * 0.02, // right
            MediaQuery.of(context).viewInsets.bottom +
                16.0, // dynamic bottom padding
          ),
          child: Column(
            children: [
              // Header
              Card(
                child: Container(
                  decoration: CustomDecorations.customGradientContainer(
                    color1: Theme.of(context).colorScheme.onPrimaryFixed,
                    color2: Theme.of(context).colorScheme.onSecondaryContainer,
                    color3: Theme.of(context).colorScheme.onPrimaryFixed,
                    alpha1: 255,
                    alpha2: 255,
                    alpha3: 255,
                    stop1: 0.0,
                    stop2: 0.5,
                    stop3: 1.0,
                    context: context,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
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

              SizedBox(height: sizedBoxHeight),

              // Search Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // City TextField
                      TextField(
                        style: Theme.of(context).textTheme.titleSmall,
                        controller: _cityController,
                        decoration: InputDecoration(
                          labelText:
                              localizations.service_providers_city_optional,
                          border: const OutlineInputBorder(),
                        ),
                      ),
                      SizedBox(height: sizedBoxHeight),
                      // State Dropdown
                      DropdownButtonFormField<String>(
                        decoration: InputDecoration(
                          labelText:
                              localizations.service_providers_state_optional,
                          border: const OutlineInputBorder(),
                        ),
                        value: _selectedState,
                        items:
                            StateDropdownHelper.buildLocalizedStateDropdownItems(
                              context,
                            ),
                        onChanged: (value) {
                          setState(() {
                            _selectedState = value;
                          });
                        },
                      ),
                      SizedBox(height: sizedBoxHeight),

                      // Zip Code TextField
                      TextField(
                        style: Theme.of(context).textTheme.titleSmall,
                        controller: _zipController,
                        decoration: InputDecoration(
                          labelText: localizations.service_providers_zip,
                          border: const OutlineInputBorder(),
                          errorText: _zipErrorText,
                        ),
                        keyboardType: TextInputType.number,
                        maxLength: 5,
                        onChanged: (value) {
                          if (value.length == 5 &&
                              int.tryParse(value) != null) {
                            FocusScope.of(
                              context,
                            ).unfocus(); // Dismiss keyboard
                          }
                        },
                      ),
                      SizedBox(height: sizedBoxHeight),
                      // Distance Radius Dropdown
                      DropdownButtonFormField<String>(
                        decoration: InputDecoration(
                          labelText:
                              localizations.service_providers_sort_radius,
                          border: const OutlineInputBorder(),
                          errorText: _radiusErrorText,
                          error:
                              _selectedRadius == null
                                  ? Text(
                                    localizations.service_invalid_radius,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleSmall
                                        ?.copyWith(color: Colors.red),
                                  )
                                  : null,
                        ),
                        value: _selectedRadius,
                        items: _buildRadiusDropdownItems(context),
                        onChanged: (value) {
                          setState(() {
                            _selectedRadius = value;
                            _radiusErrorText = null;
                            _zipErrorText = null;
                          });
                        },
                      ),
                      SizedBox(height: sizedBoxHeight),
                      // Sort by Distance, City, State, Zip
                      DropdownButtonFormField<String>(
                        decoration: InputDecoration(
                          labelText: localizations.service_providers_sort_by,
                          border: const OutlineInputBorder(),
                        ),
                        value: _sortBy,
                        items: [
                          DropdownMenuItem(
                            value: 'distance',
                            child: Text(
                              localizations.service_providers_sort_distance,
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                          ),
                          DropdownMenuItem(
                            value: 'city',
                            child: Text(
                              localizations.service_providers_sort_city,
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                          ),
                          DropdownMenuItem(
                            value: 'state',
                            child: Text(
                              localizations.service_providers_sort_state,
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                          ),
                          DropdownMenuItem(
                            value: 'zip',
                            child: Text(
                              localizations.service_providers_sort_zip,
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                          ),
                        ],
                        onChanged: (value) {
                          setState(() {
                            _sortBy = value!;
                            _providersFuture = _loadProviders();
                          });
                        },
                      ),
                      SizedBox(height: sizedBoxHeight),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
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
                            ).textTheme.titleMedium?.copyWith(
                              color: Theme.of(context).colorScheme.surface,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: null,
                            softWrap: true,
                            overflow: TextOverflow.visible,
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF147107), // Button color
                            padding: EdgeInsets.all(8.0), // Padding
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                8.0,
                              ), // Rounded corners
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: sizedBoxHeight),
              // Results
              _providersFuture == null
                  ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        AppLocalizations.of(context)!.service_enter_zip_code,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.deepOrange,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                  : FutureBuilder<List<SrvProvContactInfoModel>>(
                    future: _providersFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const CircularProgressIndicator();
                      }
                      if (snapshot.hasError || snapshot.data?.isEmpty == true) {
                        return Text(
                          AppLocalizations.of(
                            context,
                          )!.service_providers_no_results,
                        );
                      }
                      return ListView.builder(
                        itemCount: snapshot.data!.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          final provider = snapshot.data![index];
                          return ProviderCardWidget(provider: provider);
                        },
                      );
                    },
                  ),

              SizedBox(height: sizedBoxHeight),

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
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed:
                              () => UrlLauncherHelper.launchWebsite(
                                'https://www.askalawyeroncall.com/',
                                context,
                              ),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.all(8.0),
                            backgroundColor: const Color(0xFF147107),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                          ),
                          child: Text(
                            localizations.view_service_provider_ask_lawyer,
                            style: Theme.of(
                              context,
                            ).textTheme.titleMedium?.copyWith(
                              color: Theme.of(context).colorScheme.surface,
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
              ),

              SizedBox(height: sizedBoxWidth),

              // Get Immediate Legal Protection Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(8),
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
                      SizedBox(height: sizedBoxHeight),
                      Text(
                        localizations
                            .view_service_provider_immediate_legal_help_subtitle,
                        style: Theme.of(context).textTheme.labelLarge,
                        textAlign: TextAlign.center,
                        maxLines: null,
                        softWrap: true,
                        overflow: TextOverflow.visible,
                      ),
                      SizedBox(height: sizedBoxHeight),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed:
                              () => UrlLauncherHelper.launchWebsite(
                                'https://plukungu.legalshieldassociate.com/buynow',
                                context,
                              ),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.all(8.0),
                            backgroundColor: const Color(0xFF147107),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                8.0,
                              ), // Rounded corners
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.shield,
                                color: Theme.of(context).colorScheme.surface,
                                size: iconSize * 1.5,
                              ),
                              SizedBox(width: sizedBoxWidth),
                              Text(
                                localizations
                                    .view_service_provider_immediate_legal_help_button,
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(color: Colors.white),
                                textAlign: TextAlign.center,
                                maxLines: null,
                                softWrap: true,
                                overflow: TextOverflow.visible,
                              ),
                              SizedBox(width: sizedBoxWidth),
                              Icon(
                                Icons.chevron_right,
                                size: iconSize * 1.5,
                                color: Theme.of(context).colorScheme.surface,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: sizedBoxWidth),

              // Get Immediate Legal Protection Card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    children: [
                      // Text(
                      //   localizations
                      //       .view_service_provider_immediate_legal_help_title,
                      //   style: Theme.of(context).textTheme.titleMedium,
                      //   textAlign: TextAlign.center,
                      //   maxLines: null,
                      //   softWrap: true,
                      //   overflow: TextOverflow.visible,
                      // ),
                      // SizedBox(height: sizedBoxHeight),
                      // Text(
                      //   localizations
                      //       .view_service_provider_immediate_legal_help_subtitle,
                      //   style: Theme.of(context).textTheme.labelLarge,
                      //   textAlign: TextAlign.center,
                      //   maxLines: null,
                      //   softWrap: true,
                      //   overflow: TextOverflow.visible,
                      // ),
                      // SizedBox(height: sizedBoxHeight),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed:
                              () => UrlLauncherHelper.launchWebsite(
                                Constants.kRight2StayNowUrl,
                                context,
                              ),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.all(8.0),
                            backgroundColor: const Color(0xFF147107),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                8.0,
                              ), // Rounded corners
                            ),
                          ),
                          child: Text(
                            localizations.attorney_only,
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(color: Colors.white),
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
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(
        currentScreen: AppScreen.legal,
      ),
    );
  }

  List<DropdownMenuItem<String>> _buildRadiusDropdownItems(
    BuildContext context,
  ) {
    final localizations = AppLocalizations.of(context)!;
    final radii = [
      localizations.radius_10_miles,
      localizations.radius_25_miles,
      localizations.radius_50_miles,
      localizations.radius_100_miles,
      localizations.radius_250_miles,
    ];

    return radii.map((radius) {
      return DropdownMenuItem<String>(
        value: radius,
        child: Text(radius, style: Theme.of(context).textTheme.titleSmall),
      );
    }).toList();
  }
}
