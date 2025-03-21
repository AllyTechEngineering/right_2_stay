import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/models/emergency_contacts_model.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:right_2_stay/utilities/emergency_contacts_services.dart';
import 'package:right_2_stay/widgets/edit_emergency_contacts_dialog_widget.dart';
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
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  buildContactText(
                                    label: 'Name: ',
                                    value:
                                        '${contact.firstName} ${contact.lastName}',
                                  ),
                                  buildContactText(
                                    label: 'Phone:',
                                    value: contact.mobilePhoneNumber,
                                  ),
                                  buildContactText(
                                    label: 'Email: ',
                                    value: contact.emailAddress,
                                  ),
                                  buildContactText(
                                    label: 'Country: ',
                                    value: contact.consulateCountry,
                                  ),
                                  buildContactText(
                                    label: 'Emergency Message: ',
                                    value: contact.emergencyMessage,
                                  ),
                                  buildContactText(
                                    label: 'Consulate Contact: ',
                                    value: boolToYesNo(contact.isConsulate),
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
                                      showDialog(
                                        context: context,
                                        builder:
                                            (
                                              context,
                                            ) => EditEmergencyContactDialog(
                                              contact: contact,
                                              onContactUpdated: () {
                                                setState(() {
                                                  _contactsFuture =
                                                      EmergencyContactsService()
                                                          .loadContacts();
                                                });
                                              },
                                            ),
                                      );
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

  RichText buildContactText({required String label, required String value}) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: '$label ',
            style: const TextStyle(
              fontFamily: 'Open Sans',
              fontSize: 16.0,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          TextSpan(
            text: value,
            style: const TextStyle(
              fontFamily: 'Open Sans',
              fontSize: 16.0,
              fontWeight: FontWeight.normal,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  String boolToYesNo(bool? value) {
    if (value == true) return '✅';
    if (value == false) return '❌';
    return '—';
  }
}
