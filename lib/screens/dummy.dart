import 'package:flutter/material.dart';
import 'package:right_2_stay/models/emergency_contacts_model.dart';
import 'package:right_2_stay/screens/add_emergency_contacts_screen.dart';
import 'package:right_2_stay/utilities/emergency_contacts_services.dart';

class ViewEmergencyContactsScreen extends StatefulWidget {
  const ViewEmergencyContactsScreen({super.key});

  @override
  State<ViewEmergencyContactsScreen> createState() => _ViewEmergencyContactsScreenState();
}

class _ViewEmergencyContactsScreenState extends State<ViewEmergencyContactsScreen> {
  late Future<List<EmergencyContactsModel>> _contactsFuture;

  @override
  void initState() {
    super.initState();
    _contactsFuture = EmergencyContactsService().loadContacts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('View Emergency Contacts')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Header text and Add New Contact button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Your Emergency Contacts',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                ElevatedButton.icon(
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Add New Contact'),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const AddEmergencyContactsScreen()),
                    );
                  },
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
                    return const Center(child: Text('No emergency contacts available.'));
                  } else {
                    final contacts = snapshot.data!;
                    return ListView.builder(
                      itemCount: contacts.length,
                      itemBuilder: (context, index) {
                        final contact = contacts[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 8.0),
                          elevation: 2,
                          child: ListTile(
                            title: Text('${contact.firstName} ${contact.lastName}'),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Phone: ${contact.mobilePhoneNumber}'),
                                Text('Email: ${contact.emailAddress}'),
                                Text('Country: ${contact.counsulateCountry}'),
                              ],
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit, color: Colors.blue),
                                  onPressed: () {
                                    // Edit logic will go here
                                  },
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.red),
                                  onPressed: () {
                                    // Delete logic will go here
                                  },
                                ),
                              ],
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
    );
  }
}