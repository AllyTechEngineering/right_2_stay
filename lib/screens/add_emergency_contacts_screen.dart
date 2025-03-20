import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/models/emergency_contacts_model.dart';
import 'package:right_2_stay/utilities/emergency_contacts_services.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';
import 'package:right_2_stay/widgets/scrollable_bottom_nav_bar.dart';
import 'package:right_2_stay/enums/app_screen.dart';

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
  String? _selectedCountry;
  bool _isChecked = false;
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
                    "View My Contacts",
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
                      "Set Up Your Emergency Contacts",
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
                      'When you press the Don\'t \'Deport Me button\', your emergency contacts will instantly receive an alert. Here, you can customize your message for each contact and attach important documents they may need to act on your behalf.',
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
                      "• Add the people you trust to be notified in case of an emergency.\n\n"
                      "• Customize your emergency message for each contact or use the default message.\n\n"
                      "• Upload documents like a Power of Attorney (POA) or identification so they have what they need to help you immediately.",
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
                    "Save Contact",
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
            labelText: "First Name",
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
            labelText: "Last Name",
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
            labelText: "Phone Number",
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
            labelText: "Email Address",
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
            const Text(
              'This is a consulate contact.',
              style: TextStyle(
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
        DropdownButtonFormField<String>(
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
            labelText: "Consulate Country",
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
        ),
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
            labelText: "Emergency Message",
            labelStyle: TextStyle(fontSize: 14, color: Colors.grey.shade700),
            hintText:
                'I need your help immediately! I am being detained or in danager. Please follow our plan. My location is included. Contact legal help or my consular office now!',
            hintStyle: TextStyle(fontSize: 14, color: Colors.grey.shade700),
            helperText: 'Max 350 characters',
            helperStyle: TextStyle(fontSize: 14, color: Colors.grey.shade700),
            counterStyle: TextStyle(fontSize: 14, color: Colors.grey.shade700),
          ),
        ),
      ],
    );
  }

  void _saveContact() async {
    final service = EmergencyContactsService();

    // Get user input
    final newContact = EmergencyContactsModel(
      firstName: _firstNameController.text.trim(),
      lastName: _lastNameController.text.trim(),
      mobilePhoneNumber: _phoneNumberController.text.trim(),
      emailAddress: _emailController.text.trim(),
      isConsulate: _isChecked,
      counsulateCountry: _selectedCountry.toString(),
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
