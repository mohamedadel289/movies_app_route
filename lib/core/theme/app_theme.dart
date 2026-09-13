import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// --- Colors ---
class AppColors {
  // Backgrounds
  static const Color primaryDark = Color(0xFF121312);
  static const Color secondaryDark = Color(0xFF1A1A1A);
  static const Color cardDark = Color(0xFF282A28);

  // Accents
  static const Color yellow = Color(0xFFF6BD00);
  static const Color red = Color(0xFFE82626);

  // Texts
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textGrey = Color(0xFFB5B4B4);
  static const Color textMuted = Color(0xFF707070);

  // Borders & Dividers
  static const Color borderGrey = Color(0xFF282A28);
}

// --- Theme ---
class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      scaffoldBackgroundColor: AppColors.primaryDark,
      primaryColor: AppColors.yellow,
      brightness: Brightness.dark,
      fontFamily: GoogleFonts.inter().fontFamily,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primaryDark,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: AppColors.yellow),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.secondaryDark,
        selectedItemColor: AppColors.yellow,
        unselectedItemColor: AppColors.textMuted,
        type: BottomNavigationBarType.fixed,
      ),
      colorScheme: const ColorScheme.dark(
        primary: AppColors.yellow,
        surface: AppColors.cardDark,
        error: AppColors.red,
      ),
    );
  }
}
