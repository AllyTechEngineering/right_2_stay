// import 'package:flutter/material.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/models/emergency_contacts_model.dart';
import 'package:right_2_stay/utilities/emergency_contacts_services.dart';
import 'package:right_2_stay/widgets/contact_success_dialog.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';
import 'package:right_2_stay/widgets/phone_number_input_with_country.dart';
// import 'package:right_2_stay/widgets/scrollable_bottom_nav_bar.dart';
// import 'package:right_2_stay/enums/app_screen.dart';
// import 'package:right_2_stay/widgets/document_capture_widget.dart';
// import 'dart:io';

// import 'package:right_2_stay/models/emergency_contacts_model.dart';
import 'package:right_2_stay/screens_utilities.dart';
// import 'package:right_2_stay/utilities/emergency_contacts_services.dart';
// import 'package:right_2_stay/widgets/contact_success_dialog.dart';
// import 'package:right_2_stay/widgets/phone_number_input_with_country.dart';

class EditEmergencyContactsScreen extends StatefulWidget {
  final EmergencyContactsModel contact;
  final VoidCallback onContactUpdated; // Callback to refresh list

  const EditEmergencyContactsScreen({
    super.key,
    required this.contact,
    required this.onContactUpdated,
  });

  @override
  State<EditEmergencyContactsScreen> createState() =>
      _EditEmergencyContactScreenState();
}

class _EditEmergencyContactScreenState
    extends State<EditEmergencyContactsScreen> {
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _phoneController;
  late TextEditingController _emailController;
  late TextEditingController _messageController;
  bool isConsulateContact = false;
  String? _selectedCountry;

  @override
  void initState() {
    super.initState();
    _firstNameController = TextEditingController(
      text: widget.contact.firstName,
    );
    _lastNameController = TextEditingController(text: widget.contact.lastName);
    _phoneController = TextEditingController(
      text: widget.contact.mobilePhoneNumber,
    );
    _emailController = TextEditingController(text: widget.contact.emailAddress);
    _messageController = TextEditingController(
      text: widget.contact.emergencyMessage,
    );
    isConsulateContact = widget.contact.isConsulate;
    // _selectedCountry = widget.contact.country;
    _selectedCountry =
        widget.contact.country.isNotEmpty == true
            ? widget.contact.country
            : 'USA';
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _saveChanges() async {
    final updatedContact = EmergencyContactsModel(
      uuid: widget.contact.uuid, // Use existing UUID
      firstName: _firstNameController.text.trim(),
      lastName: _lastNameController.text.trim(),
      mobilePhoneNumber: _phoneController.text.trim(),
      emailAddress: _emailController.text.trim(),
      isConsulate: isConsulateContact,
      country: _selectedCountry ?? 'USA',
      emergencyMessage: _messageController.text.trim(),
    );

    await EmergencyContactsService().updateContact(updatedContact);
    widget.onContactUpdated();
    if (!mounted) return; // Guard against calling setState after dispose
    Navigator.pop(context); // Close the dialog
  }

  //      title: Text(localizations.edit_emergency_contact_title),
  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Text(localizations.edit_emergency_contact_title),
        actions: [LanguageToggleButton()],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildTextField(
                localizations.add_emergency_contact_first_name,
                _firstNameController,
              ),
              _buildTextField(
                localizations.add_emergency_contact_last_name,
                _lastNameController,
              ),
              PhoneNumberInputWithCountry(
                phoneController: _phoneController,
                selectedCountry: _selectedCountry,
                onCountryChanged:
                    (value) => setState(() => _selectedCountry = value),
              ),
              // _buildTextField("Phone", _phoneController),
              _buildTextField(
                localizations.add_emergency_contact_email,
                _emailController,
              ),
              _buildTextField(
                localizations.add_emergency_contact_message_title,
                _messageController,
                maxLines: 3,
              ),
              Row(
                children: [
                  Checkbox(
                    value: isConsulateContact,
                    onChanged: (value) {
                      setState(() {
                        isConsulateContact = value ?? false;
                      });
                    },
                  ),
                  SizedBox(height: 12),
                  Flexible(
                    child: Text(
                      localizations.add_emergency_contact_consulate_title,
                      style: const TextStyle(
                        fontFamily: 'Open Sans',
                        fontSize: 14.0,
                        fontWeight: FontWeight.normal,
                        color: Color(0xFF000000),
                        wordSpacing: 0.0,
                      ),
                      softWrap: true,
                      maxLines: 2,
                      textAlign: TextAlign.start,
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  // fixedSize: Size(120, 50),
                  // maximumSize: Size(120, 50),
                  // minimumSize: Size(120, 50),
                  backgroundColor: Colors.blue,
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.cancel, color: Colors.white),
                    SizedBox(width: 5),
                    Center(
                      child: Text(
                        localizations.edit_emergency_contact_cancel,
                        style: TextStyle(
                          fontFamily: 'Open Sans',
                          fontSize: 16.0,
                          fontWeight: FontWeight.normal,
                          color: Colors.black87,
                        ),
                        // softWrap: true,
                        // maxLines: 2,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () async {
                  await _saveChanges();
                  if (!mounted) return;

                  await showDialog<ContactSuccessDialog>(
                    context: context,
                    builder:
                        (context) => const ContactSuccessDialog(
                          title: '✅ Contact Updated Successfully!',
                          message:
                              'Your emergency contact has been updated and will be notified immediately...',
                        ),
                  );

                  // After user dismisses dialog, navigate back to view screen
                  if (mounted) {
                    Navigator.pop(context);
                  }
                },
                style: ElevatedButton.styleFrom(
                  // fixedSize: Size(140, 50),
                  // maximumSize: Size(120, 50),
                  // minimumSize: Size(120, 50),
                  backgroundColor: Colors.blue,
                  padding: EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.check, color: Colors.white),
                    SizedBox(width: 10),
                    Text(
                      localizations.edit_emergency_contact_add,
                      style: TextStyle(
                        fontFamily: 'Open Sans',
                        fontSize: 18.0,
                        fontWeight: FontWeight.normal,
                        color: Colors.black87,
                      ),
                      softWrap: true,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextField(
        style: TextStyle(
          fontFamily: 'Open Sans',
          fontSize: 14.0,
          fontWeight: FontWeight.normal,
          color: Color(0xFF000000),
          wordSpacing: 0.0,
        ),
        controller: controller,
        maxLines: maxLines,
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
          labelText: label,
          labelStyle: TextStyle(fontSize: 14, color: Colors.grey.shade700),
        ),
      ),
    );
  }
}
