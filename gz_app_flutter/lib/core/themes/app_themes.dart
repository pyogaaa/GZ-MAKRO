import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  // ==========================================
  // ☀️ TEMA TERANG (LIGHT MODE)
  // ==========================================
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.light,
      primary: AppColors.primary, 
      
      // 🥈 Menambahkan pengaturan warna sekunder untuk mode terang
      secondary: AppColors.lightSecondary,
      onSecondary: AppColors.lightOnSecondary,
      
      // 🧊 Menambahkan pengaturan warna permukaan (Card, Dialog) untuk mode terang
      surface: AppColors.lightSurface,
      onSurface: AppColors.lightOnSurface,
    ),
    
    scaffoldBackgroundColor: AppColors.lightBackground,

    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: AppColors.lightAppBar,
      foregroundColor: AppColors.lightText,
    ),
  );

  // ==========================================
  // 🌙 TEMA GELAP (DARK MODE)
  // ==========================================
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.darkBackground,
      brightness: Brightness.dark,
      primary: AppColors.darkBackground, 
      
      // 🥈 Menambahkan pengaturan warna sekunder untuk mode gelap
      secondary: AppColors.darkSecondary,
      onSecondary: AppColors.darkOnSecondary,
      
      // 🧊 Menambahkan pengaturan warna permukaan (Card, Dialog) untuk mode gelap
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkOnSurface,
    ),
    
    scaffoldBackgroundColor: AppColors.darkBackground,

    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: AppColors.darkAppBar,
      foregroundColor: AppColors.darkText,
    ),
  );
}