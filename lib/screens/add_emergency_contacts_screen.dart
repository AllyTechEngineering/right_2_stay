// ignore_for_file: avoid_string_literals_inside_widget
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/models/emergency_contacts_model.dart';
import 'package:right_2_stay/utilities/constants.dart';
import 'package:right_2_stay/utilities/custom_error.dart';
import 'package:right_2_stay/utilities/emergency_contacts_services.dart';
import 'package:right_2_stay/widgets/contact_success_dialog.dart';
import 'package:right_2_stay/widgets/custom_app_bar_widget.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
import 'package:right_2_stay/widgets/custom_drawer_widget.dart';
import 'package:right_2_stay/widgets/phone_number_input_with_country.dart';
import 'package:right_2_stay/enums/app_screen.dart';
import 'package:right_2_stay/widgets/document_capture_widget.dart';
import 'dart:io';
import 'package:right_2_stay/widgets/custom_text_field.dart';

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
  late FocusNode _focusNode;
  String? _selectedCountry;
  bool _isChecked = false;
  // ignore: unused_field
  File? _uploadedDocument;
  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneNumberController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    // final double buttonSize = screenWidth * 0.30;
    double iconSize = screenWidth * 0.055;
    iconSize = iconSize.clamp(18.0, 26.0);
    final double getToolBarHeight = screenHeight * Constants.kToolbarHeight;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.onTertiaryFixed,
      appBar: CustomAppBarWidget(
        title: localizations.contacts_title,
        getToolBarHeight: getToolBarHeight,
      ),
      drawer: const CustomDrawerWidget(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              screenWidth * 0.02, // left
              screenHeight * 0.02, // top
              screenWidth * 0.02, // right
              MediaQuery.of(context).viewInsets.bottom +
                  16.0, // dynamic bottom padding
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // View My Contacts Button
                Container(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.of(
                        context,
                      ).pushReplacementNamed('/viewContacts');
                    },
                    icon: Icon(
                      Icons.visibility_outlined,
                      color: Theme.of(context).colorScheme.surface,
                      size: iconSize * 1.5,
                    ),
                    label: Text(
                      //View Your Contacts
                      localizations.add_emergency_view_button_title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Theme.of(context).colorScheme.surface,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.all(8.0),
                      backgroundColor:
                          Theme.of(context).colorScheme.onPrimaryFixedVariant,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 8),

                // Contact Message
                Container(
                  padding: EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.onTertiaryFixed,
                    borderRadius: BorderRadius.circular(8.0),
                    border: Border.all(
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withAlpha(150),
                      width: 2.0,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        //Set Up Your Emergency Contacts
                        localizations.add_emergency_contacts_title,
                        style: Theme.of(context).textTheme.titleLarge,
                        textAlign: TextAlign.center,
                        softWrap: true,
                        overflow: TextOverflow.visible,
                        maxLines: null,
                      ),
                      SizedBox(height: 8),
                      Text(
                        localizations.add_emergency_contacts_subtitle_1,
                        style: Theme.of(context).textTheme.bodySmall,
                        textAlign: TextAlign.center,
                        maxLines: 6,
                        softWrap: true,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 12),
                      Text(
                        localizations.add_emergency_contacts_subtitle_2,
                        style: Theme.of(context).textTheme.bodySmall,
                        textAlign: TextAlign.left,
                        maxLines: 10,
                        softWrap: true,
                        overflow: TextOverflow.ellipsis,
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
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                SizedBox(height: 8),

                // Use the modular DocumentCapture widget
                DocumentCaptureWidget(
                  onFileSelected: (file) {
                    setState(() {
                      _uploadedDocument = file;
                      // debugPrint("File path: ${_uploadedDocument!.path}");
                    });
                  },
                ),
                SizedBox(height: 20),
                //_saveContact
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      showDialog<ContactSuccessDialog>(
                        context: context,
                        builder:
                            (context) => ContactSuccessDialog(
                              title:
                                  localizations
                                      .add_emergency_contact_upload_desc,
                              message: localizations.add_emergency_contact_msg,
                            ),
                      );
                      _saveContact();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          Theme.of(context).colorScheme.onPrimaryFixedVariant,
                      padding: EdgeInsets.all(8.0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                    child: Text(
                      //Add Contact
                      localizations.add_emergency_add_contact,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: Theme.of(context).colorScheme.surface,
                      ),
                    ),
                  ),
                ),
                //Cancel button
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/home');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        Theme.of(context).colorScheme.onPrimaryFixedVariant,
                    padding: EdgeInsets.all(8.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.cancel,
                        color: Theme.of(context).colorScheme.surface,
                      ),
                      SizedBox(width: 5),
                      Center(
                        child: Text(
                          // Cancel
                          localizations.edit_emergency_contact_cancel,
                          style: Theme.of(
                            context,
                          ).textTheme.titleMedium?.copyWith(
                            color: Theme.of(context).colorScheme.surface,
                          ),
                          softWrap: true,
                          maxLines: 2,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomNavBar(
        currentScreen: AppScreen.addContacts,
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
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: Theme.of(context).colorScheme.onSurface.withAlpha(150),
          ),
        ),
        // First Name
        CustomTextField(
          controller: _firstNameController,
          labelText: localizations.add_emergency_contact_first_name,
          textCapitalization: TextCapitalization.words,
          keyboardType: TextInputType.name,
        ),
        SizedBox(height: 12),
        // Last Name
        CustomTextField(
          controller: _lastNameController,
          labelText: localizations.add_emergency_contact_last_name,
          textCapitalization: TextCapitalization.words,
          keyboardType: TextInputType.name,
        ),
        SizedBox(height: 12),
        // Phone Number
        PhoneNumberInputWithCountry(
          phoneController: _phoneNumberController,
          selectedCountry: _selectedCountry,
          onCountryChanged: (value) => setState(() => _selectedCountry = value),
        ),
        SizedBox(height: 12),
        //Email
        CustomTextField(
          controller: _emailController,
          labelText: localizations.add_emergency_contact_email,
          keyboardType: TextInputType.emailAddress,
        ),
        SizedBox(height: 12),
        // Consulate Checkbox
        Row(
          children: [
            Checkbox(
              value: _isChecked,
              onChanged: (value) {
                setState(() {
                  _isChecked = value ?? false;
                });
              },
            ),
            SizedBox(height: 12),
            Text(
              localizations.add_emergency_contact_consulate_title,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withAlpha(150),
              ),
            ),
          ],
        ),
        SizedBox(height: 12),
        TextButton(
          style: TextButton.styleFrom(
            padding: EdgeInsets.all(4.0),
            backgroundColor: const Color(0x920771FC),
            elevation: 3.0,
            shadowColor: Theme.of(context).colorScheme.onSurface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
          ),
          onPressed: () => _focusNode.unfocus(),
          child: Text(
            localizations.edit_emergency_contact_done,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Theme.of(context).colorScheme.surface,
            ),
          ),
        ),
        // Message
        CustomTextField(
          controller: _messageController,
          labelText: localizations.add_emergency_contact_message_title,
          hintText: localizations.add_emergency_contact_message,
          maxLines: 4,
          maxLength: 350,
          focusNode: _focusNode,
          keyboardType: TextInputType.multiline,
        ),
      ],
    );
  }
  /*
                            style: TextButton.styleFrom(
                            fixedSize: Size(
                              screenWidth * 0.6,
                              screenHeight * 0.05,
                            ),
                            padding: EdgeInsets.all(8.0),
                            backgroundColor: Colors.white70,
                            elevation: 3.0,
                            shadowColor:
                                Theme.of(context).colorScheme.onSurface,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.0),
                              side: BorderSide(
                                color: Theme.of(context).colorScheme.onSurface,
                                width: 1.0,
                              ),
                            ),
                          ),
  */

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
      country: _selectedCountry ?? 'USA',
      emergencyMessage: _messageController.text.trim(),
    );

    // Save to SharedPreferences
    try {
      await service.addContact(
        newContact,
        onError: (message) {
          if (!mounted) return; // Prevents context usage if widget is disposed
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(message),
              backgroundColor: Theme.of(context).colorScheme.onError,
            ),
          );
        },
      );
    } on Exception catch (error) {
      if (!mounted) return;
      CustomError.show(context, error);
    }

    // Check if widget is still mounted before using context
    if (!mounted) return;

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          AppLocalizations.of(context)!.add_emergency_contact_upload_desc,
        ),
        backgroundColor: Theme.of(context).colorScheme.onPrimaryFixedVariant,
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
