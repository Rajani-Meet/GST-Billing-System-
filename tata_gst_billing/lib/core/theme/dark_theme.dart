import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';

final ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  colorScheme: const ColorScheme.dark(
    primary: AppColors.darkPrimary,
    onPrimary: AppColors.onPrimary,
    primaryContainer: AppColors.darkPrimaryContainer,
    secondary: AppColors.secondary,
    onSecondary: AppColors.onSecondary,
    background: AppColors.darkBackground,
    surface: AppColors.darkSurface,
    error: AppColors.error,
  ),
  scaffoldBackgroundColor: AppColors.darkBackground,
  textTheme: TextTheme(
    displayLarge: GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.bold),
    headlineMedium: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.w600),
    titleLarge: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600),
    bodyLarge: GoogleFonts.notoSans(fontSize: 16, fontWeight: FontWeight.normal),
    bodyMedium: GoogleFonts.notoSans(fontSize: 14, fontWeight: FontWeight.normal),
    labelSmall: GoogleFonts.notoSans(fontSize: 11, fontWeight: FontWeight.w500),
  ),
  cardTheme: const CardThemeData(
    // Copy your CardTheme properties here
    // For example:
    // color: AppColors.darkSurface,
    // elevation: AppDimensions.elevationMD,
    // shape: RoundedRectangleBorder(
    //   borderRadius: BorderRadius.all(Radius.circular(AppDimensions.radiusMD)),
    // ),
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      minimumSize: const Size.fromHeight(48),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusMD)),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      minimumSize: const Size.fromHeight(48),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppDimensions.radiusMD)),
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      minimumSize: const Size.fromHeight(48),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppDimensions.radiusSM),
    ),
    filled: true,
    fillColor: const Color(0xFF2C2C2C),
  ),
);
