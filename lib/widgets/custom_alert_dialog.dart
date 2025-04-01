import 'package:right_2_stay/screens_utilities.dart';

class CustomAlertDialog extends StatelessWidget {
  final String title;
  final String content;
  final VoidCallback onOkPressed;

  const CustomAlertDialog({
    super.key,
    required this.title,
    required this.content,
    required this.onOkPressed,
  });

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: AlertDialog(
        title: Text(
          title,
          style: Theme.of(context).textTheme.titleLarge,
          softWrap: true,
          maxLines: null,
          overflow: TextOverflow.visible,
          textAlign: TextAlign.center,
        ),
        content: Text(
          content,
          style: Theme.of(context).textTheme.labelLarge,
          softWrap: true,
          maxLines: null,
          overflow: TextOverflow.visible,
          textAlign: TextAlign.left,
        ),
        actions: [
          TextButton(
            onPressed: onOkPressed,
            child: Text(
              localizations.label_close_dialog,
              style: Theme.of(context).textTheme.titleMedium,
              softWrap: true,
              maxLines: null,
              overflow: TextOverflow.visible,
              textAlign: TextAlign.left,
            ),
          ),
        ],
      ),
    );
  }
}
