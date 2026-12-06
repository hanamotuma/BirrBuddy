// ignore: deprecated_member_use
import 'package:flutter/material.dart';

class AppColors {
  static const forest = Color(0xFF153D32);
  static const green = Color(0xFF2F765A);
  static const cream = Color(0xFFF5F2E9);
  static const gold = Color(0xFFDDBB78);
  static const white = Colors.white;
  static const red = Color(0xFFD9534F);
  static const blue = Color(0xFF4DB6AC);
}

ThemeData buildAppTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.forest,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.forest,
      primary: AppColors.forest,
      secondary: AppColors.gold,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
    ),
  );
}