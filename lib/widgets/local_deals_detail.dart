import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class LocalDealsDetail extends StatelessWidget {
  final String title;
  final String description;
  final String price;
  final String image;
  final IconData icon;
  final String expirationDate;
  final String location;
  final String urlString;

  const LocalDealsDetail({
    super.key,
    required this.title,
    required this.description,
    required this.price,
    required this.image,
    required this.icon,
    required this.expirationDate,
    required this.location,
    required this.urlString,
  });

  void _launchUrl(BuildContext context) async {
    final Uri uri = Uri.parse(urlString);
    if (!await launchUrl(uri)) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Could not launch URL')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              width: double.infinity,
              height: 200, // fixed height
              child: Image.asset(image, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(icon),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  location,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            price,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Text(description, style: Theme.of(context).textTheme.bodyLarge),
          const SizedBox(height: 12),
          Text(
            'Expires on: $expirationDate',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontStyle: FontStyle.italic,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () => _launchUrl(context),
            icon: const Icon(Icons.link),
            label: const Text('View Deal'),
          ),
        ],
      ),
    );
  }
}
