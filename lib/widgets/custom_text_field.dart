import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final int maxLines;
  final int? maxLength;
  final String? hintText;
  final FocusNode? focusNode;
  final TextInputType? keyboardType;
final TextCapitalization? textCapitalization;
  const CustomTextField({
    super.key,
    required this.controller,
    required this.labelText,
    this.maxLines = 1,
    this.maxLength,
    this.hintText,
    this.focusNode,
    this.keyboardType,
    this.textCapitalization,
  });

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return TextField(
      controller: controller,
      maxLines: maxLines,
      maxLength: maxLength,
      textCapitalization: textCapitalization ?? TextCapitalization.none,
      keyboardType: keyboardType ?? TextInputType.text,
      textInputAction:
          maxLines == 1 ? TextInputAction.done : TextInputAction.newline,
      style: Theme.of(context).textTheme.labelLarge?.copyWith(
        color: Theme.of(context).colorScheme.onSurface.withAlpha(150),
      ),
      focusNode: focusNode,
      onEditingComplete: () {
        focusNode?.unfocus();
      },
      onSubmitted: (_) {
        FocusScope.of(context).unfocus();
      },
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: const BorderSide(color: Colors.blue, width: 2.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: const BorderSide(color: Colors.blueAccent, width: 2.5),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: const BorderSide(color: Colors.grey, width: 1.5),
        ),
        labelText: labelText,
        labelStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: Theme.of(context).colorScheme.onSurface.withAlpha(150),
        ),
        hintText: hintText,
        hintStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: Theme.of(context).colorScheme.onSurface.withAlpha(150),
        ),
        helperText:
            maxLength != null
                ? localizations.add_emergency_contact_char_cnt
                : null,
        helperStyle:
            maxLength != null
                ? Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface.withAlpha(150),
                )
                : null,
        counterStyle:
            maxLength != null
                ? Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurface.withAlpha(150),
                )
                : null,
      ),
    );
  }
}
