import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
// import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';

class CardDetailScreen extends StatelessWidget {
  final String title;
  final String content;
  final String subtitle;

  const CardDetailScreen({
    super.key,
    required this.title,
    required this.content,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    // ignore: unused_local_variable
    final localizations = AppLocalizations.of(context)!;
    // ignore: unused_local_variable
    final double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      //appBar: CustomAppBarWidget(title: localizations.contacts_title),
      appBar: AppBar(
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        // actions: const [LanguageToggleButton()],
        title: Text(title, textAlign: TextAlign.center),
        // The AppBar automatically includes a back button when there's a Navigator.
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    textAlign: TextAlign.center,
                    subtitle,
                    style:  TextStyle(
                      fontSize: 16.0,
                      color: Theme.of(context).colorScheme.onSurface,
                      fontFamily: 'OpenSans',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  Text(
                    content,
                    style:  TextStyle(
                      fontSize: 16.0,
                      color: Theme.of(context).colorScheme.onSurface,
                      fontFamily: 'OpenSans',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
