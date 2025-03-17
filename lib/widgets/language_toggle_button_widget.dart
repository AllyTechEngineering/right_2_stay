import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:right_2_stay/bloc/language_cubit/language_cubit.dart';


class LanguageToggleButton extends StatelessWidget {
  const LanguageToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, LanguageState>(
      builder: (context, state) {
        final buttonText = state.locale.languageCode == 'en' ? 'Español' : 'English';
        return TextButton(
          onPressed: () {
            context.read<LanguageCubit>().toggleLanguage();
          },
          child: Text(
            buttonText,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 16.0,
            ),
          ),
        );
      },
    );
  }
}
