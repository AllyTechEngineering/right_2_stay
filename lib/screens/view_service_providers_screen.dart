import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/models/service_provider_contact_info.dart';
import 'package:right_2_stay/utilities/database_service.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';
import 'package:right_2_stay/widgets/scrollable_bottom_nav_bar.dart';
import 'package:right_2_stay/enums/app_screen.dart';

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
    debugPrint('Provider type: ${widget.providerType}');
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Text(
          '${widget.providerType[0].toUpperCase()}${widget.providerType.substring(1)} Providers',
        ),
        actions: const [LanguageToggleButton()],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushNamed(context, '/home');
          },
        ),
      ),
      body: FutureBuilder<List<ServiceProviderContactInfo>>(
        future: _providersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return const Center(
              child: Text('Error loading service providers.'),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No service providers found.'));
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
                    provider.typeOfBusiness,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 6),
                      Text('Company: ${provider.companyName}'),
                      Text('Contact: ${provider.contactName}'),
                      Text('Street Address: ${provider.streetAddress}'),
                      Text('City: ${provider.city}'),
                      Text('State: ${provider.state}'),
                      Text('Zip Code: ${provider.zipCode}'),
                      Text('Mobile Phone: ${provider.mobilePhoneNumber}'),
                      Text('Office Phone: ${provider.officePhoneNumber}'),
                      Text('Email: ${provider.emailAddress}'),
                      Text('Website: ${provider.websiteUrl}'),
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
      bottomNavigationBar: ScrollableBottomNavBar(
        currentScreen: currentScreen,
        onItemSelected: (selectedScreen) {
          setState(() {
            currentScreen = selectedScreen;
          });
          final route =
              {
                AppScreen.home: '/home',
                AppScreen.addContacts: '/contacts',
                AppScreen.rights: '/rights',
                AppScreen.legal: '/legal',
                AppScreen.resources: '/resources',
                AppScreen.services: '/services',
                AppScreen.jobs: '/jobs',
                AppScreen.settings: '/settings',
              }[selectedScreen];
          if (route != null) {
            Navigator.pushNamed(context, route);
          }
        },
      ),
    );
  }
}
