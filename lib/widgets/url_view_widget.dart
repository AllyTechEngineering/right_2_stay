import 'package:right_2_stay/models/data_display_model.dart';
import 'package:right_2_stay/screens_utilities.dart';
import 'package:right_2_stay/utilities/custom_decorations.dart';
import 'package:right_2_stay/utilities/url_launcher_helpers.dart';
import 'package:right_2_stay/widgets/custom_alert_dialog.dart';

class UrlViewWidget extends StatelessWidget {
  const UrlViewWidget({super.key, required this.rights});

  final List<DataDisplayModel> rights;

  @override
  Widget build(BuildContext context) {
    // final localizations = AppLocalizations.of(context)!;
    final double screenWidth = MediaQuery.of(context).size.width;
    // final double screenHeight = MediaQuery.of(context).size.height;
    // final double buttonSize = screenWidth * 0.30;
    double iconSize = screenWidth * 0.055;
    iconSize = iconSize.clamp(18.0, 26.0);
    return ListView.builder(
      padding: EdgeInsets.fromLTRB(
        screenWidth * 0.02, // left
        0, // top
        screenWidth * 0.02, // right
        MediaQuery.of(context).viewInsets.bottom +
            16.0, // dynamic bottom padding
      ),
      itemCount: rights.length,
      itemBuilder: (context, index) {
        final item = rights[index];
        return Card(
          margin: const EdgeInsets.all(8.0),
          child: Container(
            width: screenWidth * 0.9,
            decoration: CustomDecorations.customGradientContainer(
              color1: Theme.of(context).colorScheme.onPrimaryFixed,
              color2: Theme.of(context).colorScheme.onSecondaryContainer,
              color3: Theme.of(context).colorScheme.onPrimaryFixed,
              alpha1: 255,
              alpha2: 255,
              alpha3: 255,
              stop1: 0.0,
              stop2: 0.5,
              stop3: 1.0,
              context: context,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            child: ListTile(
              leading: Icon(
                item.icon,
                size: iconSize * 1.5,
                color: Theme.of(context).colorScheme.onSurface,
              ),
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
                color: Theme.of(context).colorScheme.onSurface,
                size: iconSize * 1.5,
              ),
              onTap: () {
                if (item.urlString != null) {
                  UrlLauncherHelper.launchWebsite(item.urlString!, context);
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
