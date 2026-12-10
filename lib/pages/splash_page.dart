import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    // after 3 seconds, go to onboarding
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, '/onboarding');
    });

    return Scaffold(
      backgroundColor: const Color(0xFF0E2B20),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // arch shaped logo
            Container(
              width: 100,
              height: 130,
              decoration: BoxDecoration(
                color: Colors.white10,
                border: Border.all(color: const Color(0xFFD5A056)),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(50),
                  bottom: Radius.circular(16),
                ),
              ),
              child: const Icon(
                Icons.celebration_outlined,
                color: Color(0xFFD5A056),
                size: 46,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Evently',
              style: GoogleFonts.playfairDisplay(
                fontSize: 46,
                color: Colors.white,
              ),
            ),
            Text(
              'Celebrate every moment.',
              style: GoogleFonts.playfairDisplay(
                fontSize: 17,
                color: const Color(0xFFD5A056),
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 48),
            const CircularProgressIndicator(color: Color(0xFFD5A056)),
          ],
        ),
      ),
    );
  }
}