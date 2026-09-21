import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Backgrounds
  static const Color primaryDark = Color(0xFF121312);
  static const Color secondaryDark = Color(0xFF1A1A1A);
  static const Color cardDark = Color(0xFF282A28);

  // Accents
  static const Color yellow = Color(0xFFF6BD00);
  static const Color red = Color(0xFFE82626);
  static const Color green = Color(0xFF00C853);
  static const Color white = Color(0xFFFFFFFF);

  // Texts
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textGrey = Color(0xFFB5B4B4);
  static const Color textMuted = Color(0xFF707070);
  static const Color textWhite60 = Color(0x99FFFFFF);

  // Borders & Dividers
  static const Color borderGrey = Color(0xFF282A28);
}

class AppStyles {
  // Onboarding Main Title (36px, w500, Inter)
  static TextStyle get font36WhiteMedium => GoogleFonts.inter(
    fontSize: 36.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.textWhite,
    height: 1.0,
  );
  static TextStyle get font40WhiteMedium => GoogleFonts.inter(
    fontSize: 40.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.textWhite,
    height: 1.0,
  );

  // Section / Page Title (24px, w700 Bold, Inter)
  static TextStyle get font24WhiteBold => GoogleFonts.inter(
    fontSize: 24.sp,
    fontWeight: FontWeight.w700,
    color: AppColors.textWhite,
    height: 1.0,
  );

  // Buttons: Explore Now, Next, Back (20px, w600 SemiBold, Inter)
  static TextStyle get font20BlackSemiBold => GoogleFonts.inter(
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.primaryDark,
    height: 1.0,
  );

  static TextStyle get font20WhiteSemiBold => GoogleFonts.inter(
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
    color: AppColors.textWhite,
    height: 1.0,
  );

  // Onboarding Subtitle / Description (20px, w400 Regular, Inter, 60% White)
  static TextStyle get font20White60Regular => GoogleFonts.inter(
    fontSize: 20.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.textWhite60,
    height: 1.6,
  );

  // Onboarding Subtitle Variant (100% line height)
  static TextStyle get font20WhiteRegular => GoogleFonts.inter(
    fontSize: 20.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.textWhite,
    height: 1.0,
  );

  // Inputs & TextFields (15px, w400 Regular, Roboto)
  static TextStyle get font15WhiteRegularRoboto => GoogleFonts.roboto(
    fontSize: 15.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.textWhite,
    height: 1.2,
  );

  // Tabs: Adventure, Watch List (14px - 16px, Regular/Medium, Inter)
  static TextStyle get font14WhiteRegular => GoogleFonts.inter(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.textWhite,
  );

  static TextStyle font14YellowMedium = GoogleFonts.inter(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    color: AppColors.yellow,
  );
  static TextStyle font16WhiteMedium = GoogleFonts.inter(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.textWhite,
  );
}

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
      textTheme: TextTheme(
        displayLarge: AppStyles.font36WhiteMedium,
        headlineMedium: AppStyles.font24WhiteBold,
        titleMedium: AppStyles.font20WhiteSemiBold,
        bodyLarge: AppStyles.font20WhiteRegular,
        bodyMedium: AppStyles.font15WhiteRegularRoboto,
        bodySmall: AppStyles.font14WhiteRegular,
        labelLarge: AppStyles.font20BlackSemiBold,
        labelMedium: AppStyles.font16WhiteMedium,
        labelSmall: AppStyles.font14YellowMedium,
      ),
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: AppStyles.font15WhiteRegularRoboto,
        labelStyle: AppStyles.font15WhiteRegularRoboto,
        filled: true,
        fillColor: AppColors.cardDark,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: AppColors.cardDark),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: AppColors.cardDark),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: AppColors.cardDark),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: AppColors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: AppColors.red),
        ),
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
