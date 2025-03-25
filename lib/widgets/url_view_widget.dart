import 'package:flutter/material.dart';
import 'package:right_2_stay/models/data_display_model.dart';
import 'package:right_2_stay/screens_utilities.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:right_2_stay/utilities/url_launcher_helpers.dart';

class UrlViewWidget extends StatelessWidget {
  const UrlViewWidget({super.key, required this.rights});

  final List<DataDisplayModel> rights;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    return ListView.builder(
      itemCount: rights.length,
      itemBuilder: (context, index) {
        final item = rights[index];
        return Card(
          margin: const EdgeInsets.all(8.0),
          child: Container(
            width: screenWidth * 0.9,
            decoration: CustomDecorations.gradientContainer(isActive: true),
            child: ListTile(
              leading: Icon(item.icon, size: 40, color: Colors.black),
              title: Text(
                item.title,
                style: const TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              trailing: const Icon(Icons.chevron_right, color: Colors.black),
              onTap: () async {
                await UrlLauncherHelper.tryLaunchAction(
                  () => UrlLauncherHelper.launchWebsite(item.urlString),
                  context,
                  localizations.label_could_not_launch_website,
                );
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder:
                //         (context) => CardDetailScreen(
                //           title: item.title,
                //           subtitle: item.subtitle,
                //           content: item.content,
                //         ),
                //   ),
                // );
              },
            ),
          ),
        );
      },
    );
  }
}
