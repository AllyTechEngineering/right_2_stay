import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:right_2_stay/utilities/custom_app_theme.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import 'app.dart'; // Import the barrel file

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LanguageCubit>(create: (_) => LanguageCubit()),
        BlocProvider<NavigatorAppCubit>(create: (_) => NavigatorAppCubit()),
      ],
      child: BlocBuilder<LanguageCubit, LanguageState>(
        builder: (context, languageState) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'RightToStay',
            theme: CustomAppTheme.appTheme,
            locale: languageState.locale,
            supportedLocales: const [Locale('en', 'US'), Locale('es', 'ES')],
            localizationsDelegates: [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: const AppNavigator(),
          );
        },
      ),
    );
  }
}

class AppNavigator extends StatelessWidget {
  const AppNavigator({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigatorAppCubit, NavigatorAppState>(
      builder: (context, navigatorState) {
        switch (navigatorState.currentScreen) {
          case AppScreen.home:
            return const HomeScreen();
          case AppScreen.contacts:
            return const ContactsScreen();
          case AppScreen.knowYourRights:
            return const KnowYourRightsScreen();
          case AppScreen.services:
            return const ServiceProvidersScreen();
          case AppScreen.resources:
            return const ResourcesScreen();
          case AppScreen.findJobs:
            return const FindJobsScreen();
          case AppScreen.aboutUs:
            return const AboutUsScreen();
          case AppScreen.settings:
            return const SettingsScreen();
        }
      },
    );
  }
}
