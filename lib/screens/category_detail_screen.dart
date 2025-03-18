import 'package:flutter/material.dart';
import 'package:right_2_stay/utilities/url_launcher_helpers.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
// import 'package:right_2_stay/widgets/language_toggle_button_widget.dart';

class CategoryDetailScreen extends StatelessWidget {
  final String menu;
  final String title;
  final String content;
  final String urlString;

  const CategoryDetailScreen({
    super.key,
    required this.menu,
    required this.title,
    required this.content,
    required this.urlString,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Color(0xffF8FAFC),
      appBar: AppBar(
        // actions: const [LanguageToggleButton()],
        toolbarHeight: MediaQuery.of(context).size.height * 0.08,
        title: SizedBox(
          width: MediaQuery.of(context).size.width * 1.0,
          child: Text(
            menu,
            textAlign: TextAlign.left,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            softWrap: true,
          ),
        ),
        // The AppBar automatically includes a back button when there's a Navigator.
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  textAlign: TextAlign.left,
                  title,
                  style: const TextStyle(
                    fontSize: 18.0,
                    color: Colors.black,
                    fontFamily: 'OpenSans',
                    fontWeight: FontWeight.bold,
                    wordSpacing: 0.0,
                    letterSpacing: 0.0,
                  ),
                ),
              ),
              const SizedBox(height: 8.0),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  textAlign: TextAlign.left,
                  content,
                  style: const TextStyle(
                    fontSize: 16.0,
                    color: Colors.black,
                    fontFamily: 'OpenSans',
                    wordSpacing: 0.0,
                    letterSpacing: 0.0,
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () async {
                  debugPrint('URL: $urlString');
                  await UrlLauncherHelper.tryLaunchAction(
                    () => UrlLauncherHelper.launchWebsite(urlString),
                    context,
                    'Could not launch website',
                  );
                },
                child: const Text(
                  'Additional Information',
                  style: TextStyle(
                    fontSize: 16.0,
                    color: Colors.black,
                    fontFamily: 'OpenSans',
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
