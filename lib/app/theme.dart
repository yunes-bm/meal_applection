import 'package:flutter/material.dart';

class AppTheme {
  // MATCH screenshots
  static const Color primary = Color(0xFF004050); // title + main accents
  static const Color border  = Color(0xFF7AA5A9); // card borders
  static const Color softFill = Color(0xFFDFF3F2); // button + selected areas
  static const Color bg = Color(0xFFFFFFFF); // inside phone is white

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: bg,

    colorScheme: const ColorScheme.light(
      primary: primary,
      onPrimary: Colors.white,
      surface: Colors.white,
      onSurface: Colors.black,
    ),

    // AppBar like screenshots: no title style heavy, just back icon
    appBarTheme: const AppBarTheme(
      backgroundColor: bg,
      elevation: 0,
      scrolledUnderElevation: 0,
      iconTheme: IconThemeData(color: primary),
    ),

    textTheme: const TextTheme(
      headlineSmall: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: primary),
      bodyMedium: TextStyle(fontSize: 14, color: Color(0xFF7A8A8C)),
    ),
  );
}
