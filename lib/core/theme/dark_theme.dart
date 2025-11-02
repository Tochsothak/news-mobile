import 'package:flutter/material.dart';
import 'package:news/utils/app_colors.dart';

final ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,

  // Primary colors
  primaryColor: AppColors.indigo,
  primaryColorLight: AppColors.indigo,
  scaffoldBackgroundColor: AppColors.darkBg,

  // Color scheme
  colorScheme: ColorScheme.dark(
    primary: AppColors.indigo,
    secondary: AppColors.darkOrange,
    surface: AppColors.darkSurface,
    error: AppColors.red,
    onPrimary: AppColors.white,
    onSecondary: AppColors.white,
    onSurface: AppColors.darkText,
    onError: AppColors.white,
  ),

  // App bar theme
  appBarTheme: AppBarTheme(
    backgroundColor: AppColors.darkSurface,
    foregroundColor: AppColors.darkText,
    elevation: 0,
    centerTitle: true,
  ),

  // Text themes
  textTheme: TextTheme(
    titleLarge: TextStyle(
      color: AppColors.darkText,
      fontSize: 28,
      fontWeight: FontWeight.w900,
    ),
    titleMedium: TextStyle(
      color: AppColors.darkText,
      fontSize: 16,
      fontWeight: FontWeight.w900,
    ),
    displayLarge: TextStyle(
      color: AppColors.darkText,
      fontSize: 32,
      fontWeight: FontWeight.bold,
    ),
    displayMedium: TextStyle(
      color: AppColors.darkText,
      fontSize: 28,
      fontWeight: FontWeight.bold,
    ),
    bodyLarge: TextStyle(
      color: AppColors.darkText,
      fontSize: 16,
      fontWeight: FontWeight.normal,
    ),
    bodyMedium: TextStyle(
      color: AppColors.darkText,
      fontSize: 14,
      fontWeight: FontWeight.normal,
    ),
    bodySmall: TextStyle(
      color: AppColors.darkSecondaryText,
      fontSize: 12,
      fontWeight: FontWeight.normal,
    ),
    labelSmall: TextStyle(
      color: AppColors.darkSecondaryText,
      fontSize: 12,
      fontWeight: FontWeight.w500,
    ),
  ),

  // Button themes
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.indigo,
      foregroundColor: AppColors.white,
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
  ),

  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: AppColors.indigo,
      side: BorderSide(color: AppColors.indigo, width: 1),
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
  ),

  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(foregroundColor: AppColors.indigo),
  ),

  // Card theme
  cardTheme: CardThemeData(
    color: AppColors.darkCard,
    elevation: 1,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
  ),

  // Input decoration theme
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: AppColors.darkSurface,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: AppColors.darkCard),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: AppColors.darkCard),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: AppColors.indigo, width: 2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: AppColors.red),
    ),
    labelStyle: TextStyle(color: AppColors.darkSecondaryText),
  ),

  // Divider theme
  dividerTheme: DividerThemeData(color: AppColors.darkCard, thickness: 1),

  // Icon theme
  iconTheme: IconThemeData(color: AppColors.darkText),
);
