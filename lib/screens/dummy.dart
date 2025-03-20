import 'package:flutter/material.dart';

class AddEmergencyContactsScreen extends StatefulWidget {
  const AddEmergencyContactsScreen({super.key});

  @override
  State<AddEmergencyContactsScreen> createState() =>
      _AddEmergencyContactsScreenState();
}

class _AddEmergencyContactsScreenState
    extends State<AddEmergencyContactsScreen> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _messageController = TextEditingController(
    text:
        "When you press the 'Don't Deport Me' button, your emergency contacts will instantly receive an alert. Here, you can customize your message for each contact and attach important documents they may need to act on your behalf.",
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Set Up Your Emergency Contacts")),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // View My Contacts Button
              Container(
                alignment: Alignment.centerRight,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(context).pushNamed('/view-contacts');
                  },
                  icon: Icon(Icons.visibility),
                  label: Text("View My Contacts"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                ),
              ),
              SizedBox(height: 16),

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
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      _messageController.text,
                      style: TextStyle(fontSize: 16, color: Colors.black87),
                    ),
                    SizedBox(height: 12),
                    Text(
                      "• Add the people you trust to be notified in case of an emergency.\n"
                      "• Customize your emergency message for each contact or use the default message.\n"
                      "• Upload documents like a Power of Attorney (POA) or identification so they have what they need to help you immediately.",
                      style: TextStyle(fontSize: 14, color: Colors.black87),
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
    );
  } // End of build method

  // Contact Fields Form
  Widget _buildContactFields() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("First Name", style: TextStyle(fontWeight: FontWeight.bold)),
        TextField(
          controller: _firstNameController,
          decoration: InputDecoration(border: OutlineInputBorder()),
        ),
        SizedBox(height: 12),

        Text("Last Name", style: TextStyle(fontWeight: FontWeight.bold)),
        TextField(
          controller: _lastNameController,
          decoration: InputDecoration(border: OutlineInputBorder()),
        ),
        SizedBox(height: 12),

        Text("Phone Number", style: TextStyle(fontWeight: FontWeight.bold)),
        TextField(
          controller: _phoneNumberController,
          decoration: InputDecoration(border: OutlineInputBorder()),
        ),
        SizedBox(height: 12),

        Text("Email Address", style: TextStyle(fontWeight: FontWeight.bold)),
        TextField(
          controller: _emailController,
          decoration: InputDecoration(border: OutlineInputBorder()),
        ),
        SizedBox(height: 12),

        Text("Custom Message", style: TextStyle(fontWeight: FontWeight.bold)),
        TextField(
          controller: _messageController,
          maxLines: 3,
          decoration: InputDecoration(border: OutlineInputBorder()),
        ),
      ],
    );
  }

  // Save Contact Method
  void _saveContact() {
    // Logic to save the emergency contact goes here
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Contact saved successfully!"),
        backgroundColor: Colors.green,
      ),
    );
  }
}
