import 'package:right_2_stay/models/emergency_contacts_model.dart';
import 'package:right_2_stay/screens_utilities.dart';
import 'package:right_2_stay/utilities/emergency_contacts_services.dart';

class EditEmergencyContactDialog extends StatefulWidget {
  final EmergencyContactsModel contact;
  final VoidCallback onContactUpdated; // Callback to refresh list

  const EditEmergencyContactDialog({
    super.key,
    required this.contact,
    required this.onContactUpdated,
  });

  @override
  State<EditEmergencyContactDialog> createState() =>
      _EditEmergencyContactDialogState();
}

class _EditEmergencyContactDialogState
    extends State<EditEmergencyContactDialog> {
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
    _selectedCountry = widget.contact.consulateCountry;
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
      consulateCountry: _selectedCountry ?? '',
      emergencyMessage: _messageController.text.trim(),
    );

    await EmergencyContactsService().updateContact(updatedContact);
    widget.onContactUpdated();
    if (!mounted) return; // Guard against calling setState after dispose
    Navigator.pop(context); // Close the dialog
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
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
    return AlertDialog(
      title: const Text("Edit Contact"),
      content: SingleChildScrollView(
        child: Column(
          children: [
            _buildTextField("First Name", _firstNameController),
            _buildTextField("Last Name", _lastNameController),
            _buildTextField("Phone", _phoneController),
            _buildTextField("Email (Optional)", _emailController),
            DropdownButtonFormField<String>(
              style: const TextStyle(
                fontFamily: 'Open Sans',
                fontSize: 14.0,
                fontWeight: FontWeight.normal,
                color: Color(0xFF000000),
                wordSpacing: 0.0,
              ),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: const BorderSide(color: Colors.blue, width: 2.0),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: const BorderSide(
                    color: Colors.blueAccent,
                    width: 2.5,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: const BorderSide(color: Colors.grey, width: 1.5),
                ),
                labelText:
                    localizations.add_emergency_contact_consulate_country,
                labelStyle: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade700,
                ),
              ),
              value: _selectedCountry,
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
            _buildTextField(
              "Emergency Message",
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
          ],
        ),
      ),
      actions: [
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
            fixedSize: Size(120, 50),
            maximumSize: Size(120, 50),
            minimumSize: Size(120, 50),
            backgroundColor: Colors.blue,
            padding: EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.cancel, color: Colors.white),
              SizedBox(width: 5),
              Center(
                child: Text(
                  "Cancel",
                  style: TextStyle(
                    fontFamily: 'Open Sans',
                    fontSize: 16.0,
                    fontWeight: FontWeight.normal,
                    color: Colors.black87,
                  ),
                  softWrap: true,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 10),
        ElevatedButton(
          onPressed: _saveChanges,
          style: ElevatedButton.styleFrom(
            fixedSize: Size(140, 50),
            maximumSize: Size(120, 50),
            minimumSize: Size(120, 50),
            backgroundColor: Colors.blue,
            padding: EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
          ),
          child: const Row(
            children: [
              Icon(Icons.check, color: Colors.white),
              SizedBox(width: 2),
              Text(
                "Save Changes",
                style: TextStyle(
                  fontFamily: 'Open Sans',
                  fontSize: 14.0,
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
