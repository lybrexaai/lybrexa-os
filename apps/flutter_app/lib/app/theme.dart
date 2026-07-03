import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LybrexaTheme {
  static const Color bg        = Color(0xFF07070B);
  static const Color surface   = Color(0xFF0F0F17);
  static const Color panel     = Color(0xFF14141F);
  static const Color purple    = Color(0xFF9D4BFF);
  static const Color purpleDim = Color(0xFF6A2FC9);
  static const Color silver    = Color(0xFFC9C9D6);
  static const Color accent    = Color(0xFF00E5FF);

  static ThemeData dark() {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: bg,
      colorScheme: const ColorScheme.dark(
        primary: purple,
        secondary: accent,
        surface: surface,
        onSurface: silver,
      ),
      textTheme: GoogleFonts.orbitronTextTheme(base.textTheme).apply(
        bodyColor: silver,
        displayColor: Colors.white,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        color: panel,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: purpleDim, width: 1),
        ),
      ),
    );
  }
}
