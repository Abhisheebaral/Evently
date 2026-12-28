import 'package:evently/pages/dashboard_page.dart';
import 'package:evently/pages/login_page.dart';
import 'package:evently/pages/onboarding_page.dart';
import 'package:evently/pages/registration_page.dart';
import 'package:evently/pages/splash_page.dart';
import 'package:evently/themes/theme_data.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: '/',
      theme: getApplicationTheme(),

      routes: {
        '/': (context) => const SplashPage(),
        '/onboarding': (context) => const OnboardingPage(),
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const RegistrationPage(),
        '/dashboard': (context) => const DashboardPage(),
      },
    );
  }
}