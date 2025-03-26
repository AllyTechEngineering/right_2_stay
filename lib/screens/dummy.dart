import 'package:flutter/material.dart';
import 'package:right_2_stay/models/get_started_model.dart';

class GetStartedScreen extends StatelessWidget {
  GetStartedScreen({super.key});

  final List<GetStartedModel> options = [
    GetStartedModel(
      color: Colors.blue,
      icon: Icons.person_add_alt_1,
      title: 'Add Emergency Contacts',
      subtitle:
          'Tap to add trusted contacts who will be notified in case of an emergency.',
      onTap: (context) => Navigator.pushNamed(context, '/addContact'),
    ),
    GetStartedModel(
      color: Colors.green,
      icon: Icons.picture_as_pdf,
      title: 'View Your Rights Now',
      subtitle: 'Tap to access a printable Know Your Rights card.',
      onTap: (context) => showDialog<AlertDialog>(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Know Your Rights Card'),
          content: Image.asset('assets/images/kyr_card.png'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        ),
      ),
    ),
    GetStartedModel(
      color: Colors.purple,
      icon: Icons.location_on,
      title: 'Find the Nearest Consulate',
      subtitle: 'Tap to locate your nearest consular office.',
      onTap: (context) => Navigator.pushNamed(context, '/resources',
          arguments: 'consulate'),
    ),
    GetStartedModel(
      color: Colors.red,
      icon: Icons.phone,
      title: 'Call for Immediate Legal Help',
      subtitle: 'Tap to connect with a 24/7 legal support service.',
      onTap: (context) => Navigator.pushNamed(context, '/liveSupport'),
    ),
    GetStartedModel(
      color: Colors.blue.shade800,
      icon: Icons.privacy_tip,
      title: 'Learn About Your Privacy',
      subtitle:
          'Tap to see how MyRightToStay protects your data & anonymity.',
      onTap: (context) => Navigator.pushNamed(context, '/privacy'),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Get Started"),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: options.length,
        itemBuilder: (context, index) {
          final option = options[index];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Card(
              color: option.color,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 20,
                ),
                leading: Icon(option.icon, color: Colors.white),
                title: Text(
                  option.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                subtitle: Text(
                  option.subtitle,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
                onTap: () => option.onTap(context),
              ),
            ),
          );
        },
      ),
    );
  }
}