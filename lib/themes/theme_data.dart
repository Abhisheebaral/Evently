import 'package:material_ui/material_ui.dart';

OutlineInputBorder _inputBorder(Color color){
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(30),
    borderSide: BorderSide(color: color),
  );
}

ThemeData getApplicationTheme(){
  return ThemeData(
    colorScheme: const ColorScheme.light(
      primary: Color(0xFF0F2A1F), // dark green
      secondary: Color(0xFFD5A056), // gold
      surface: Color(0xFFF7F3EA), // cream
      tertiary: Color(0xFFC4683C), // terracotta
    ),
    scaffoldBackgroundColor: const Color(0xFFF7F3EA),
    fontFamily: 'Inter',

    useMaterial3: true,
    inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      fillColor: const Color(0xFFF7F4ED),
      hintStyle: const TextStyle(color: Colors.black45),
      enabledBorder: _inputBorder(const Color(0xFFE5DED0)),
      focusedBorder: _inputBorder(const Color(0xFF0F2A1F)),
      errorBorder: _inputBorder(Colors.red),
      focusedErrorBorder: _inputBorder(Colors.red),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          fontFamily: 'Inter',
        ),
        backgroundColor: const Color(0xFF0F2A1F),
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      backgroundColor: Color(0xFF0F2A1F),
      selectedItemColor: Color(0xFFD5A056),
      unselectedItemColor: Colors.white70,
      selectedLabelStyle: TextStyle(fontFamily: 'Inter', fontSize: 11),
      unselectedLabelStyle: TextStyle(fontFamily: 'Inter', fontSize: 11),
    ),
    appBarTheme: const AppBarTheme(
      centerTitle: false,
      backgroundColor: Color(0xFF0F2A1F),
      foregroundColor: Colors.white,
      elevation: 0,
      titleTextStyle: TextStyle(
        fontSize: 24,
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontFamily: 'Inter',
      ),
    ),
  );
}