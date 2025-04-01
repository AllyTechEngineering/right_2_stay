import 'package:right_2_stay/models/data_display_model.dart';
import 'package:right_2_stay/screens_utilities.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:right_2_stay/utilities/custom_error.dart';
import 'package:right_2_stay/utilities/url_launcher_helpers.dart';
import 'package:right_2_stay/widgets/custom_alert_dialog.dart';

class UrlViewWidget extends StatelessWidget {
  const UrlViewWidget({super.key, required this.rights});

  final List<DataDisplayModel> rights;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    // final double screenHeight = MediaQuery.of(context).size.height;
    // final double buttonSize = screenWidth * 0.30;
    double iconSize = screenWidth * 0.055;
    iconSize = iconSize.clamp(18.0, 26.0);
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
              leading: Icon(
                item.icon,
                size: iconSize * 1.5,
                color: Colors.black,
              ),
              /*
                            Flexible(
                child: Text(
                  //How It Works - Stay Safe. Stay Informed. Stay in Control.
                  localizations.mrts_home_screen_content_5,
                  style:
                      Theme.of(context).textTheme.titleMedium,
                  softWrap:
                      true, // Ensures text wraps properly
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.left,
                ),
              ),
              */
              title: Text(
                item.title,
                style: Theme.of(context).textTheme.titleMedium,
                softWrap: true,
                maxLines: null,
                overflow: TextOverflow.visible,
                textAlign: TextAlign.left,
              ),
              trailing: Icon(
                Icons.chevron_right,
                color: Colors.black,
                size: iconSize * 1.5,
              ),
              onTap: () async {
                if (item.urlString != null) {
                  try {
                    await UrlLauncherHelper.launchWebsite(item.urlString!);
                  } catch (e) {
                    CustomError.show(
                      context,
                      localizations.label_could_not_launch_website,
                    );
                  }
                } else {
                  showDialog<CustomAlertDialog>(
                    context: context,
                    builder:
                        (context) => CustomAlertDialog(
                          title: item.title,
                          content: item.content,
                          onOkPressed: () => Navigator.of(context).pop(),
                        ),
                  );
                }
              },
            ),
          ),
        );
      },
    );
  }
}
