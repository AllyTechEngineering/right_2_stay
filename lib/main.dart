// import 'package:right_2_stay/screens/health_care_detail_screen.dart';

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
            return HomeScreen();
          case AppScreen.contacts:
            return ContactsScreen();
          case AppScreen.knowYourRights:
            return KnowYourRightsScreen();
          case AppScreen.policeStops:
            return PoliceStopsScreen();
          case AppScreen.iceRaids:
            return IceRaidsScreen();
          case AppScreen.legalHelp:
            return LegalHelpScreen();
          case AppScreen.immigrationHelp:
            return ImmigrationHelpScreen();
          case AppScreen.workRights:
            return WorkRightsScreen();
          case AppScreen.healthCare:
            return HealthCareScreen();
          case AppScreen.emergencies:
            return EmergenciesScreen();
          case AppScreen.education:
            return EducationScreen();
          case AppScreen.financialHelp:
            return FinancialHelpScreen();
          case AppScreen.communitySupport:
            return CommunitySupportScreen();
          case AppScreen.services:
            return const ServiceProvidersScreen();
          case AppScreen.resources:
            return ResourcesScreen();
          case AppScreen.findJobs:
            return FindJobsScreen();
          case AppScreen.aboutUs:
            return AboutUsScreen();
          case AppScreen.settings:
            return const SettingsScreen();
        }
      },
    );
  }
}
