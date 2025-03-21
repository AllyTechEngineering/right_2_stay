import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/models/emergency_contacts_model.dart';
import 'package:right_2_stay/utilities/emergency_contacts_services.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';
import 'package:right_2_stay/widgets/scrollable_bottom_nav_bar.dart';
import 'package:right_2_stay/enums/app_screen.dart';
import 'package:right_2_stay/widgets/document_capture_widget.dart';
import 'dart:io';

import 'package:uuid/uuid.dart';

class AddEmergencyContactsScreen extends StatefulWidget {
  const AddEmergencyContactsScreen({super.key});

  @override
  State<AddEmergencyContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<AddEmergencyContactsScreen> {
  // Hold the current screen in state.
  AppScreen currentScreen = AppScreen.addContacts;
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  String? _selectedCountry;
  bool _isChecked = false;
  File? _uploadedDocument;
  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Color(0xffF8FAFC),
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Text(localizations.contacts_title),
        actions: const [LanguageToggleButton()],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushNamed(context, '/home');
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(screenWidth * 0.02),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // View My Contacts Button
              Container(
                alignment: Alignment.centerRight,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(context).pushNamed('/viewContacts');
                  },
                  icon: Icon(
                    Icons.visibility_outlined,
                    color: Colors.white,
                    size: 24,
                  ),
                  label: Text(
                    localizations.add_emergency_view_button_title,
                    style: TextStyle(
                      fontFamily: 'Open Sans',
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFFFFFF),
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF3B7DD8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                ),
              ),
              SizedBox(height: 8),

              // Contact Message
              Container(
                padding: EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.0),
                  border: Border.all(color: Colors.blue.shade100),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      localizations.add_emergency_contacts_title,
                      style: TextStyle(
                        fontFamily: 'Open Sans',
                        fontSize: 23.0,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 12, 10, 140),
                        wordSpacing: -1.5,
                      ),
                      textAlign: TextAlign.center,
                      softWrap: true,
                    ),
                    SizedBox(height: 8),
                    Text(
                      localizations.add_emergency_contacts_subtitle_1,
                      style: TextStyle(
                        fontFamily: 'Open Sans',
                        fontSize: 14.0,
                        fontWeight: FontWeight.normal,
                        color: Color(0xFF000000),
                        wordSpacing: -1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 12),
                    Text(
                      localizations.add_emergency_contacts_subtitle_2,
                      style: TextStyle(
                        fontFamily: 'Open Sans',
                        fontSize: 12.0,
                        fontWeight: FontWeight.normal,
                        color: Color(0xFF000000),
                        wordSpacing: -1.5,
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              // Contact Fields
              _buildContactFields(),
              SizedBox(height: 20),
              // Document Capture
              Text(
                localizations.add_emergency_contact_upload_title,
                style: TextStyle(
                  fontFamily: 'Open Sans',
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF000000),
                ),
              ),
              SizedBox(height: 8),

              // Use the modular DocumentCapture widget
              DocumentCaptureWidget(
                onFileSelected: (File? file) {
                  setState(() {
                    _uploadedDocument = file;
                    debugPrint("File path: ${_uploadedDocument!.path}");
                  });
                },
              ),
              SizedBox(height: 20),
              // ElevatedButton(
              //   onPressed: () {
              //     if (_uploadedDocument == null) {
              //       ScaffoldMessenger.of(context).showSnackBar(
              //         SnackBar(content: Text("Please take a document photo.")),
              //       );
              //     } else {
              //       ScaffoldMessenger.of(context).showSnackBar(
              //         SnackBar(content: Text("Document saved to Photos!")),
              //       );
              //     }
              //   },
              //   child: Text("Save Contact"),
              // ),
              // Save Contact Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveContact,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                  child: Text(
                    localizations.add_emergency_add_contact,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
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
  } // // Contact Fields Form

  Widget _buildContactFields() {
    final localizations = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          localizations.add_emergency_contact_section_title,
          style: TextStyle(
            fontFamily: 'Open Sans',
            fontSize: 16.0,
            fontWeight: FontWeight.bold,
            color: Color(0xFF000000),
            wordSpacing: 0.0,
          ),
        ),
        // First Name
        TextField(
          controller: _firstNameController,
          style: TextStyle(
            fontFamily: 'Open Sans',
            fontSize: 14.0,
            fontWeight: FontWeight.normal,
            color: Color(0xFF000000),
            wordSpacing: 0.0,
          ),
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(color: Colors.blue, width: 2.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(color: Colors.blueAccent, width: 2.5),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(color: Colors.grey, width: 1.5),
            ),
            labelText: localizations.add_emergency_contact_first_name,
            labelStyle: TextStyle(fontSize: 14, color: Colors.grey.shade700),
          ),
        ),
        SizedBox(height: 12),
        TextField(
          controller: _lastNameController,
          style: TextStyle(
            fontFamily: 'Open Sans',
            fontSize: 14.0,
            fontWeight: FontWeight.normal,
            color: Color(0xFF000000),
            wordSpacing: 0.0,
          ),
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(color: Colors.blue, width: 2.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(color: Colors.blueAccent, width: 2.5),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(color: Colors.grey, width: 1.5),
            ),
            labelText: localizations.add_emergency_contact_last_name,
            labelStyle: TextStyle(fontSize: 14, color: Colors.grey.shade700),
          ),
        ),
        SizedBox(height: 12),
        TextField(
          controller: _phoneNumberController,
          style: TextStyle(
            fontFamily: 'Open Sans',
            fontSize: 14.0,
            fontWeight: FontWeight.normal,
            color: Color(0xFF000000),
            wordSpacing: 0.0,
          ),
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(color: Colors.blue, width: 2.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(color: Colors.blueAccent, width: 2.5),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(color: Colors.grey, width: 1.5),
            ),
            labelText: localizations.add_emergency_contact_phone,
            labelStyle: TextStyle(fontSize: 14, color: Colors.grey.shade700),
          ),
        ),
        SizedBox(height: 12),
        TextField(
          controller: _emailController,
          style: TextStyle(
            fontFamily: 'Open Sans',
            fontSize: 14.0,
            fontWeight: FontWeight.normal,
            color: Color(0xFF000000),
            wordSpacing: 0.0,
          ),
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(color: Colors.blue, width: 2.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(color: Colors.blueAccent, width: 2.5),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(color: Colors.grey, width: 1.5),
            ),
            labelText: localizations.add_emergency_contact_email,
            labelStyle: TextStyle(fontSize: 14, color: Colors.grey.shade700),
          ),
        ),
        SizedBox(height: 12),
        Row(
          children: [
            Checkbox(
              value: _isChecked,
              onChanged: (bool? value) {
                setState(() {
                  _isChecked = value ?? false;
                });
              },
            ),
            SizedBox(height: 12),
            Text(
              localizations.add_emergency_contact_consulate_title,
              style: const TextStyle(
                fontFamily: 'Open Sans',
                fontSize: 14.0,
                fontWeight: FontWeight.normal,
                color: Color(0xFF000000),
                wordSpacing: 0.0,
              ),
            ),
          ],
        ),
        SizedBox(height: 12),
        countryDropDown(localizations),
        SizedBox(height: 12),
        TextField(
          controller: _messageController,
          maxLines: 4,
          maxLength: 350,
          style: TextStyle(
            fontFamily: 'Open Sans',
            fontSize: 14.0,
            fontWeight: FontWeight.normal,
            color: Color(0xFF000000),
            wordSpacing: 0.0,
          ),
          decoration: InputDecoration(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(color: Colors.blue, width: 2.0),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(color: Colors.blueAccent, width: 2.5),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: BorderSide(color: Colors.grey, width: 1.5),
            ),
            labelText: localizations.add_emergency_contact_message_title,
            labelStyle: TextStyle(fontSize: 14, color: Colors.grey.shade700),
            hintText: localizations.add_emergency_contact_message,
            hintStyle: TextStyle(fontSize: 14, color: Colors.grey.shade700),
            helperText: localizations.add_emergency_contact_char_cnt,
            helperStyle: TextStyle(fontSize: 14, color: Colors.grey.shade700),
            counterStyle: TextStyle(fontSize: 14, color: Colors.grey.shade700),
          ),
        ),
      ],
    );
  }

  DropdownButtonFormField<String> countryDropDown(
    AppLocalizations localizations,
  ) {
    final List<String> spanishSpeakingCountries = [
      'Argentina',
      'Bolivia',
      'Chile',
      'Colombia',
      'Costa Rica',
      'Cuba',
      'Dominican Republic',
      'Ecuador',
      'El Salvador',
      'Equatorial Guinea',
      'Guatemala',
      'Honduras',
      'Mexico',
      'Nicaragua',
      'Panama',
      'Paraguay',
      'Peru',
      'Puerto Rico',
      'Spain',
      'Uruguay',
      'Venezuela',
    ];
    return DropdownButtonFormField<String>(
      style: TextStyle(
        fontFamily: 'Open Sans',
        fontSize: 14.0,
        fontWeight: FontWeight.normal,
        color: Color(0xFF000000),
        wordSpacing: 0.0,
      ),
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: Colors.blue, width: 2.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: Colors.blueAccent, width: 2.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: Colors.grey, width: 1.5),
        ),
        labelText: localizations.add_emergency_contact_consulate_country,
        labelStyle: TextStyle(fontSize: 14, color: Colors.grey.shade700),
      ),
      value: _selectedCountry, // current value
      items:
          spanishSpeakingCountries.map((String country) {
            return DropdownMenuItem<String>(
              value: country,
              child: Text(country),
            );
          }).toList(),
      onChanged: (String? newValue) {
        setState(() {
          _selectedCountry = newValue;
        });
      },
    );
  }

  void _saveContact() async {
    final service = EmergencyContactsService();

    // Get user input
    final newContact = EmergencyContactsModel(
      uuid: const Uuid().v4(), // Generates a stable, unique ID
      firstName: _firstNameController.text.trim(),
      lastName: _lastNameController.text.trim(),
      mobilePhoneNumber: _phoneNumberController.text.trim(),
      emailAddress: _emailController.text.trim(),
      isConsulate: _isChecked,
      consulateCountry: _selectedCountry.toString(),
      emergencyMessage: _messageController.text.trim(),
    );

    // Save to SharedPreferences
    await service.addContact(
      newContact,
      onError: (message) {
        if (!mounted) return; // Prevents context usage if widget is disposed
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message), backgroundColor: Colors.red),
        );
      },
    );

    // Check if widget is still mounted before using context
    if (!mounted) return;

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Contact saved successfully!"),
        backgroundColor: Colors.green,
      ),
    );

    // Clear fields after saving
    _firstNameController.clear();
    _lastNameController.clear();
    _phoneNumberController.clear();
    _emailController.clear();
    _messageController.clear();
  }
}
