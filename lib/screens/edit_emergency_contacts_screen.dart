// ignore_for_file: avoid_string_literals_inside_widget
// import 'package:flutter/material.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/enums/app_screen.dart';
import 'package:right_2_stay/models/emergency_contacts_model.dart';
import 'package:right_2_stay/utilities/constants.dart';
import 'package:right_2_stay/utilities/emergency_contacts_services.dart';
import 'package:right_2_stay/widgets/contact_success_dialog.dart';
import 'package:right_2_stay/widgets/custom_app_bar_widget.dart';
import 'package:right_2_stay/widgets/custom_bottom_nav_bar.dart';
import 'package:right_2_stay/widgets/custom_drawer_widget.dart';
import 'package:right_2_stay/widgets/phone_number_input_with_country.dart';
import 'package:right_2_stay/screens_utilities.dart';
import 'package:right_2_stay/widgets/custom_text_field.dart';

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
  late FocusNode _focusNode;
  bool isConsulateContact = false;
  String? _selectedCountry;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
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
    _focusNode.dispose();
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
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    final double getToolBarHeight = screenHeight * Constants.kToolbarHeight;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.onTertiaryFixed,
      appBar: CustomAppBarWidget(
        title: localizations.edit_emergency_contact_title,
        getToolBarHeight: getToolBarHeight,
      ),
      drawer: CustomDrawerWidget(),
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
                SizedBox(height: screenHeight * 0.015),
                CustomTextField(
                  controller: _firstNameController,
                  labelText: localizations.add_emergency_contact_first_name,
                  textCapitalization: TextCapitalization.words,
                  keyboardType: TextInputType.name,
                ),
                SizedBox(height: screenHeight * 0.015),
                CustomTextField(
                  controller: _lastNameController,
                  labelText: localizations.add_emergency_contact_last_name,
                  textCapitalization: TextCapitalization.words,
                  keyboardType: TextInputType.name,
                ),
                SizedBox(height: screenHeight * 0.015),
                PhoneNumberInputWithCountry(
                  phoneController: _phoneController,
                  selectedCountry: _selectedCountry,
                  onCountryChanged:
                      (value) => setState(() => _selectedCountry = value),
                ),
                SizedBox(height: screenHeight * 0.015),
                CustomTextField(
                  controller: _emailController,
                  labelText: localizations.add_emergency_contact_email,
                  keyboardType: TextInputType.emailAddress,
                ),
                SizedBox(height: screenHeight * 0.015),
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
                SizedBox(height: screenHeight * 0.01),
                CustomTextField(
                  controller: _messageController,
                  labelText: localizations.add_emergency_contact_message_title,
                  hintText: localizations.add_emergency_contact_message,
                  maxLines: 4,
                  maxLength: 350,
                  focusNode: _focusNode,
                  keyboardType: TextInputType.multiline,
                ),
                SizedBox(height: screenHeight * 0.015),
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
                    SizedBox(height: screenHeight * 0.015),
                    Flexible(
                      child: Text(
                        //This is a consulate contact.
                        localizations.add_emergency_contact_consulate_title,
                        style: Theme.of(context).textTheme.labelSmall,
                        softWrap: true,
                        maxLines: 2,
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: screenHeight * 0.015),
                // Save Changes button
                ElevatedButton(
                  onPressed: () async {
                    await _saveChanges();
                    if (!mounted) return;

                    await showDialog<ContactSuccessDialog>(
                      context: context,
                      builder:
                          (context) => ContactSuccessDialog(
                            title:
                                localizations
                                    .edit_emergency_contact_success_title,
                            message:
                                localizations
                                    .edit_emergency_contact_success_msg,
                          ),
                    );

                    // After user dismisses dialog, navigate back to view screen
                    if (mounted) {
                      Navigator.pop(context);
                    }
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
                        Icons.check,
                        color: Theme.of(context).colorScheme.surface,
                      ),
                      SizedBox(width: 10),
                      Text(
                        // Save Changes
                        localizations.edit_emergency_contact_add,
                        style: Theme.of(
                          context,
                        ).textTheme.titleMedium?.copyWith(
                          color: Theme.of(context).colorScheme.surface,
                        ),
                        softWrap: true,
                        maxLines: 2,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: screenHeight * 0.015),
                //Cancel button
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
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
        currentScreen: AppScreen.viewContacts,
      ),
    );
  }
}
