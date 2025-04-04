import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/models/emergency_contacts_model.dart';
import 'package:right_2_stay/screens/edit_emergency_contacts_screen.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:right_2_stay/utilities/emergency_contacts_services.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
import 'package:right_2_stay/widgets/custom_drawer_widget.dart';
import 'package:right_2_stay/widgets/delete_emergency_contact_dialog.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';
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

  void _refreshContactList() {
    setState(() {
      _contactsFuture = EmergencyContactsService().loadContacts();
    });
  }

  AppScreen currentScreen = AppScreen.viewContacts;
  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Text(
          localizations.view_emergency_contacts_title,
          softWrap: true,
          textAlign: TextAlign.center,
          maxLines: null,
          overflow: TextOverflow.visible,
        ),
        actions: const [LanguageToggleButton()],
      ),
      drawer: const CustomDrawerWidget(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Header text and Add New Contact button
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text(
                          //Manage your trusted contacts who will be notified in emergencies.
                          localizations.view_emergency_contacts_subtitle,
                          style: Theme.of(context).textTheme.titleSmall,
                          softWrap: true,
                          textAlign: TextAlign.left,
                          maxLines: 4,
                        ),
                      ),
                    ),
                    ElevatedButton.icon(
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                        size: 20,
                      ),
                      label: Text(
                        //Add New Contact
                        localizations.view_emergency_contacts_add,
                        style: Theme.of(
                          context,
                        ).textTheme.titleSmall?.copyWith(color: Colors.white),
                        softWrap: true,
                        maxLines: 3,
                        textAlign: TextAlign.center,
                      ),
                      onPressed: () {
                        Navigator.pushReplacementNamed(context, '/addContacts');
                      },
                      style: ElevatedButton.styleFrom(
                        maximumSize: Size(screenWidth * 0.4, 75),
                        backgroundColor: Color(0xFF3B7DD8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        padding: EdgeInsets.all(8.0),
                      ),
                    ),
                  ],
                ),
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
                      return Center(
                        child: Text(
                          '${localizations.view_emergency_contacts_error}: ${snapshot.error}',
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                      );
                    } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return Center(
                        child: Text(
                          localizations.view_emergency_contacts_none_found,
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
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
                                context: context,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Expanded text column
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          buildContactText(
                                            label:
                                                '${localizations.add_emergency_contact_name}:',
                                            value:
                                                '${contact.firstName} ${contact.lastName}',
                                          ),
                                          buildContactText(
                                            label:
                                                '${localizations.add_emergency_contact_phone}:',
                                            value: contact.mobilePhoneNumber,
                                          ),
                                          buildContactText(
                                            label:
                                                '${localizations.add_emergency_contact_email}:',
                                            value: contact.emailAddress,
                                          ),
                                          buildContactText(
                                            label:
                                                '${localizations.add_emergency_contact_consulate_country}:',
                                            value: contact.country,
                                          ),
                                          buildContactText(
                                            label:
                                                '${localizations.add_emergency_contact_message_title}:',
                                            value: contact.emergencyMessage,
                                          ),
                                          buildContactText(
                                            label:
                                                localizations
                                                    .add_emergency_contact_consulate_title,
                                            value: boolToYesNo(
                                              contact.isConsulate,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
        
                                    // Action buttons
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          icon: const Icon(
                                            Icons.edit,
                                            color: Colors.blue,
                                          ),
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute<
                                                EditEmergencyContactsScreen
                                              >(
                                                builder:
                                                    (context) =>
                                                        EditEmergencyContactsScreen(
                                                          contact: contact,
                                                          onContactUpdated:
                                                              _refreshContactList,
                                                        ),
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
                                            showDialog<
                                              DeleteEmergencyContactDialog
                                            >(
                                              context: context,
                                              builder:
                                                  (context) =>
                                                      DeleteEmergencyContactDialog(
                                                        contact: contact,
                                                        onDeleteSuccess:
                                                            _refreshContactList,
                                                      ),
                                            );
                                          },
                                        ),
                                      ],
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
      ),
      bottomNavigationBar: const CustomBottomNavBar(
        currentScreen: AppScreen.viewContacts,
      ),
    );
  }

  RichText buildContactText({required String label, required String value}) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: '$label ',
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          TextSpan(text: value, style: Theme.of(context).textTheme.labelSmall),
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
