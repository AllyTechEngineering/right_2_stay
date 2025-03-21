import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/models/emergency_contacts_model.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:right_2_stay/utilities/emergency_contacts_services.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';
import 'package:right_2_stay/widgets/scrollable_bottom_nav_bar.dart';
import 'package:right_2_stay/enums/app_screen.dart';

class ViewEmergencyContactsScreen extends StatefulWidget {
  const ViewEmergencyContactsScreen({super.key});

  @override
  State<ViewEmergencyContactsScreen> createState() =>
      _ViewEmergencyContactsState();
}

class _ViewEmergencyContactsState extends State<ViewEmergencyContactsScreen> {
  late Future<List<EmergencyContactsModel>> _contactsFuture;

  @override
  void initState() {
    super.initState();
    _contactsFuture = EmergencyContactsService().loadContacts();
  }

  AppScreen currentScreen = AppScreen.viewContacts;
  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Color(0xffF8FAFC),
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Text(
          'My Emergency Contacts',
          softWrap: true,
          textAlign: TextAlign.center,
          maxLines: 2,
        ),
        actions: const [LanguageToggleButton()],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushNamed(context, '/home');
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Header text and Add New Contact button
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    'Manage your trusted emergency contacts who will be notified in an emergency.',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF000000),
                      wordSpacing: -1.5,
                    ),
                    softWrap: true,
                    textAlign: TextAlign.left,
                    maxLines: 4,
                  ),
                ),
                ElevatedButton.icon(
                  icon: const Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                    size: 24,
                  ),
                  label: const Text(
                    'Add New Contact',
                    style: TextStyle(
                      fontFamily: 'Open Sans',
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFFFFFF),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushNamed(context, '/contacts');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF3B7DD8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Contact List
            Expanded(
              child: FutureBuilder<List<EmergencyContactsModel>>(
                future: _contactsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(
                      child: Text('No emergency contacts available.'),
                    );
                  } else {
                    final contacts = snapshot.data!;
                    return ListView.builder(
                      itemCount: contacts.length,
                      itemBuilder: (context, index) {
                        final contact = contacts[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 8.0),
                          elevation: 2,
                          child: Container(
                            decoration: CustomDecorations.gradientContainer(
                              isActive: true,
                            ),
                            child: ListTile(
                              title: Text(
                                'Full Name: ${contact.firstName} ${contact.lastName}',
                                style: TextStyle(
                                  fontFamily: 'Open Sans',
                                  fontSize: 16.0,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF000000),
                                ),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Phone: ${contact.mobilePhoneNumber}',
                                    style: TextStyle(
                                      fontFamily: 'Open Sans',
                                      fontSize: 16.0,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF000000),
                                    ),
                                  ),
                                  Text(
                                    'Email: ${contact.emailAddress}',
                                    style: TextStyle(
                                      fontFamily: 'Open Sans',
                                      fontSize: 16.0,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF000000),
                                    ),
                                  ),
                                  Text(
                                    'Country: ${contact.counsulateCountry}',
                                    style: TextStyle(
                                      fontFamily: 'Open Sans',
                                      fontSize: 16.0,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF000000),
                                    ),
                                  ),
                                  Text(
                                    'Emergency Message: ${contact.emergencyMessage}',
                                    style: TextStyle(
                                      fontFamily: 'Open Sans',
                                      fontSize: 16.0,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF000000),
                                    ),
                                  ),
                                  Text(
                                    'Consulate Contact: ${boolToYesNo(contact.isConsulate)}',
                                    style: TextStyle(
                                      fontFamily: 'Open Sans',
                                      fontSize: 16.0,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF000000),
                                    ),
                                  ),
                                ],
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(
                                      Icons.edit,
                                      color: Colors.blue,
                                    ),
                                    onPressed: () {
                                      // Edit logic will go here
                                    },
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.delete,
                                      color: Colors.red,
                                    ),
                                    onPressed: () {
                                      // Delete logic will go here
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  }
                },
              ),
            ),
          ],
        ),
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

  String boolToYesNo(bool? value) {
    if (value == true) return '✅';
    if (value == false) return '❌';
    return '—';
  }
}
