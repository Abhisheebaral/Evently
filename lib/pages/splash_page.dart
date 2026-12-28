import 'package:material_ui/material_ui.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    // after 3 seconds, go to onboarding
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/onboarding');
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.primary,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // logo
            Icon(
              Icons.celebration_outlined,
              color: colors.secondary,
              size: 80,
            ),
            const SizedBox(height: 24),
            const Text(
              'Evently',
              style: TextStyle(
                fontSize: 46,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              'Celebrate every moment.',
              style: TextStyle(
                fontSize: 17,
                color: colors.secondary,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 48),
            CircularProgressIndicator(color: colors.secondary),
          ],
        ),
      ),
    );
  }
}