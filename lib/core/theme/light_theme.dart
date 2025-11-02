import 'package:flutter/material.dart';
import 'package:news/utils/app_colors.dart';

final ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,

  // Primary Colors
  primaryColor: AppColors.deepBlue,
  primaryColorLight: AppColors.indigo,
  scaffoldBackgroundColor: AppColors.lightGray,

  // Colors Scheme
  colorScheme: ColorScheme(
    brightness: Brightness.light,
    primary: AppColors.deepBlue,
    onPrimary: AppColors.white,
    secondary: AppColors.darkOrange,
    onSecondary: AppColors.white,
    error: AppColors.red,
    onError: AppColors.white,
    surface: AppColors.white,
    onSurface: AppColors.charcoal,
  ),

  // AppBarTheme
  appBarTheme: const AppBarTheme(
    backgroundColor: Color.fromRGBO(30, 58, 138, 1),
    foregroundColor: Color.fromRGBO(255, 255, 255, 1),
    elevation: 0,
    centerTitle: true,
  ),

  // TextTheme
  textTheme: const TextTheme(
    titleLarge: TextStyle(
      color: AppColors.darkText,
      fontSize: 28,
      fontWeight: FontWeight.w900,
    ),
    titleMedium: TextStyle(
      color: AppColors.charcoal,
      fontSize: 16,
      fontWeight: FontWeight.w900,
    ),
    displayLarge: TextStyle(
      color: AppColors.charcoal,
      fontSize: 32,
      fontWeight: FontWeight.bold,
    ),
    displayMedium: TextStyle(
      color: AppColors.charcoal,
      fontSize: 28,
      fontWeight: FontWeight.bold,
    ),
    bodyLarge: TextStyle(
      color: AppColors.charcoal,
      fontSize: 16,
      fontWeight: FontWeight.normal,
    ),
    bodyMedium: TextStyle(
      color: AppColors.slate,
      fontSize: 14,
      fontWeight: FontWeight.normal,
    ),
    bodySmall: TextStyle(
      color: AppColors.slate,
      fontSize: 12,
      fontWeight: FontWeight.normal,
    ),
    labelSmall: TextStyle(
      color: AppColors.slate,
      fontSize: 12,
      fontWeight: FontWeight.w500,
    ),
  ),

  // ElevatedButton Theme
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.deepBlue,
      foregroundColor: AppColors.white,
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(0.8),
      ),
    ),
  ),

  // OutlineButton Theme
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: AppColors.deepBlue,
      side: BorderSide(color: AppColors.deepBlue, width: 1),
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0.8)),
    ),
  ),

  // Text button
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(foregroundColor: AppColors.indigo),
  ),

  // Card theme
  cardTheme: CardThemeData(
    color: AppColors.white,
    elevation: 1,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0.8)),
  ),

  // Input Decoration theme
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: AppColors.lightGray,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(0.8),
      borderSide: BorderSide(color: AppColors.gray),
    ),

    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(0.8),
      borderSide: BorderSide(color: AppColors.gray),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(0.8),
      borderSide: BorderSide(color: AppColors.deepBlue, width: 2),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(0.8),
      borderSide: BorderSide(color: AppColors.red),
    ),
    labelStyle: TextStyle(color: AppColors.slate),
  ),

  // Divider
  dividerTheme: DividerThemeData(color: AppColors.gray, thickness: 1),

  // Icon
  iconTheme: IconThemeData(color: AppColors.charcoal),
);
