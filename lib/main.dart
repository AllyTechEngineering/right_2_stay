// import 'package:right_2_stay/screens/health_care_detail_screen.dart';

import 'package:right_2_stay/screens/add_emergency_contacts_screen.dart';
import 'package:right_2_stay/screens/view_emergency_contacts_screen.dart';
import 'package:flutter_libphonenumber/flutter_libphonenumber.dart';
import 'app.dart'; // Import the barrel file

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: init(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          return MultiBlocProvider(
            providers: [
              BlocProvider<LanguageCubit>(create: (_) => LanguageCubit()),
              BlocProvider<NavigatorAppCubit>(
                create: (_) => NavigatorAppCubit(),
              ),
            ],
            child: BlocBuilder<LanguageCubit, LanguageState>(
              builder: (context, languageState) {
                return MaterialApp(
                  debugShowCheckedModeBanner: false,
                  title: 'MyRightToStay',
                  theme: CustomAppTheme.appTheme,
                  locale: languageState.locale,
                  supportedLocales: const [
                    Locale('en', 'US'),
                    Locale('es', 'ES'),
                  ],
                  localizationsDelegates: [
                    AppLocalizations.delegate,
                    GlobalMaterialLocalizations.delegate,
                    GlobalWidgetsLocalizations.delegate,
                    GlobalCupertinoLocalizations.delegate,
                  ],
                  initialRoute: '/',
                  routes: {
                    '/': (context) => const HomeScreen(),
                    '/home': (context) => const HomeScreen(),
                    '/contacts': (context) => AddEmergencyContactsScreen(),
                    '/viewContacts': (context) => ViewEmergencyContactsScreen(),
                    '/rights': (context) => const KnowYourRightsScreen(),
                    '/legal': (context) => LegalHelpScreen(),
                    '/resources': (context) => ResourcesScreen(),
                    '/services': (context) => const ServiceProvidersScreen(),
                    '/jobs': (context) => FindJobsScreen(),
                    '/about': (context) => AboutUsScreen(),
                    '/settings': (context) => const SettingsScreen(),
                    '/community': (context) => CommunitySupportScreen(),
                    '/education': (context) => EducationScreen(),
                    '/emergencies': (context) => EmergenciesScreen(),
                    '/financial': (context) => FinancialHelpScreen(),
                    '/health': (context) => HealthCareScreen(),
                    '/ice': (context) => IceRaidsScreen(),
                  },
                );
              },
            ),
          );
        } else if (snapshot.hasError) {
          return const MaterialApp(
            home: Scaffold(
              body: Center(
                child: Text('Failed to initialize phone formatting'),
              ),
            ),
          );
        } else {
          return const MaterialApp(
            home: Scaffold(body: Center(child: CircularProgressIndicator())),
          );
        }
      },
    );
  }
}
