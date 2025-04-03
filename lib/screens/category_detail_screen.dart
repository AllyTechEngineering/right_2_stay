import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:right_2_stay/utilities/url_launcher_helpers.dart';
import 'package:right_2_stay/widgets/custom_drawer_widget.dart';

class CategoryDetailScreen extends StatelessWidget {
  final String title;
  final String subtitle;
  final String content;
  final String urlString;

  const CategoryDetailScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.content,
    required this.urlString,
  });

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        // actions: const [LanguageToggleButton()],
        toolbarHeight: MediaQuery.of(context).size.height * 0.10,
        title: SizedBox(
          width: screenWidth * 1.0,
          child: Text(
            title,
            textAlign: TextAlign.left,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            softWrap: true,
          ),
        ),
        // The AppBar automatically includes a back button when there's a Navigator.
      ),
      drawer: const CustomDrawerWidget(),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    textAlign: TextAlign.left,
                    subtitle,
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
                   // debugPrint('URL: $urlString');
                    await UrlLauncherHelper.tryLaunchAction(
                      () => UrlLauncherHelper.launchWebsite(urlString),
                      context,
                      localizations.label_could_not_launch_website,
                    );
                  },
                  child: Text(
                    localizations.label_additional_info,
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
