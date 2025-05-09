// ignore_for_file: avoid_string_literals_inside_widget
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/widgets/custom_drawer_widget.dart';
import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';
import 'package:right_2_stay/enums/app_screen.dart';

class SrvProvMenuScreen extends StatefulWidget {
  const SrvProvMenuScreen({super.key});
  @override
  State<SrvProvMenuScreen> createState() => _SrvProvMenuScreenState();
}

class _SrvProvMenuScreenState extends State<SrvProvMenuScreen> {
  AppScreen currentScreen = AppScreen.services;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: Text(localizations.service_providers_title),
        actions: const [LanguageToggleButton()],
      ),
      drawer: const CustomDrawerWidget(),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          screenWidth * 0.02, // left
          screenHeight * 0.02, // top
          screenWidth * 0.02, // right
          MediaQuery.of(context).viewInsets.bottom +
              16.0, // dynamic bottom padding
        ),
        children:
            [
              'legal',
              'food',
              'consulate',
              'benefits',
              'travel',
              'housing',
              'jobs',
              'immigration',
              'healthcare',
              'education',
              'transportation',
            ].map((type) {
              return Card(
                elevation: 2,
                margin: const EdgeInsets.symmetric(vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ListTile(
                  title: Text(
                    type[0].toUpperCase() + type.substring(1),
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Navigator.pushReplacementNamed(
                      context,
                      '/resources',
                      arguments: type,
                    );
                  },
                ),
              );
            }).toList(),
      ),
    );
  }
}
