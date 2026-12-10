import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Text(
          "Welcome to Evently dashboard",
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 24,
            color: Color(0xFF0E2B20),
          ),
        ),
      ),
    );
  }
}