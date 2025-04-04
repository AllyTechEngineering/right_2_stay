import 'package:right_2_stay/bloc/language_cubit/language_cubit.dart';
import 'package:right_2_stay/screens_utilities.dart';

class LanguageToggleButton extends StatelessWidget {
  const LanguageToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    //final localizations = AppLocalizations.of(context)!;
    //final double screenWidth = MediaQuery.of(context).size.width;
    return BlocBuilder<LanguageCubit, LanguageState>(
      builder: (context, state) {
        final buttonText =
            state.locale.languageCode == 'en' ? 'Español' : 'English';
        return TextButton(
          onPressed: () {
            context.read<LanguageCubit>().toggleLanguage();
          },
          child: Text(
            buttonText,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Theme.of(context).colorScheme.surface,
            ),
          ),
        );
      },
    );
  }
}
