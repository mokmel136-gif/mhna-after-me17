import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../resources/color_manager.dart';

class AppTheme {
  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: ColorManager.primary,
      primary: ColorManager.primary,
      secondary: ColorManager.secondaryAccent,
      surface: ColorManager.surfaceLight,
      background: ColorManager.backgroundLight,
      error: ColorManager.error,
      onPrimary: Colors.white,
      onSecondary: ColorManager.textMainLight,
      onSurface: ColorManager.textMainLight,
      onBackground: ColorManager.textMainLight,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: ColorManager.backgroundLight,
      fontFamily: 'Tajawal',
      
      // --- AppBar Theme ---
      appBarTheme: AppBarTheme(
        backgroundColor: ColorManager.backgroundLight,
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: const IconThemeData(color: ColorManager.textMainLight),
        titleTextStyle: TextStyle(
          color: ColorManager.textMainLight,
          fontSize: 20.sp,
          fontWeight: FontWeight.bold,
          fontFamily: 'Tajawal',
        ),
      ),

      // --- Card Theme ---
      cardTheme: CardThemeData(
        color: ColorManager.cardLight,
        elevation: 2,
        shadowColor: Colors.black.withOpacity(0.1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24.r),
        ),
        margin: EdgeInsets.all(8.w),
      ),

      // --- Button Themes ---
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorManager.primary,
          foregroundColor: Colors.white,
          minimumSize: Size(double.infinity, 56.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          elevation: 2,
          textStyle: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            fontFamily: 'Tajawal',
          ),
        ),
      ),

      // --- Input Theme ---
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: ColorManager.surfaceLight,
        contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: const BorderSide(color: ColorManager.dividerLight),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: const BorderSide(color: ColorManager.dividerLight),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: const BorderSide(color: ColorManager.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: const BorderSide(color: ColorManager.error),
        ),
        hintStyle: TextStyle(
          color: ColorManager.textSecondaryLight,
          fontSize: 14.sp,
          fontFamily: 'Tajawal',
        ),
      ),

      dividerColor: ColorManager.dividerLight,
      cardColor: ColorManager.cardLight,
    );
  }

  static ThemeData get dark {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: ColorManager.primary,
      primary: ColorManager.primary,
      secondary: ColorManager.secondaryAccent,
      surface: ColorManager.surfaceDark,
      background: ColorManager.backgroundDark,
      error: ColorManager.error,
      onPrimary: Colors.white,
      onSecondary: ColorManager.textMainDark,
      onSurface: ColorManager.textMainDark,
      onBackground: ColorManager.textMainDark,
      brightness: Brightness.dark,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: ColorManager.backgroundDark,
      fontFamily: 'Tajawal',

      // --- AppBar Theme ---
      appBarTheme: AppBarTheme(
        backgroundColor: ColorManager.backgroundDark,
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: const IconThemeData(color: ColorManager.textMainDark),
        titleTextStyle: TextStyle(
          color: ColorManager.textMainDark,
          fontSize: 20.sp,
          fontWeight: FontWeight.bold,
          fontFamily: 'Tajawal',
        ),
      ),

      // --- Card Theme ---
      cardTheme: CardThemeData(
        color: ColorManager.cardDark,
        elevation: 4,
        shadowColor: Colors.black.withOpacity(0.3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24.r),
        ),
        margin: EdgeInsets.all(8.w),
      ),

      // --- Button Themes ---
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ColorManager.primary,
          foregroundColor: Colors.white,
          minimumSize: Size(double.infinity, 56.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          elevation: 4,
          textStyle: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            fontFamily: 'Tajawal',
          ),
        ),
      ),

      // --- Input Theme ---
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: ColorManager.surfaceDark,
        contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: const BorderSide(color: ColorManager.dividerDark),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: const BorderSide(color: ColorManager.dividerDark),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: const BorderSide(color: ColorManager.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.r),
          borderSide: const BorderSide(color: ColorManager.error),
        ),
        hintStyle: TextStyle(
          color: ColorManager.textSecondaryDark,
          fontSize: 14.sp,
          fontFamily: 'Tajawal',
        ),
      ),

      dividerColor: ColorManager.dividerDark,
      cardColor: ColorManager.cardDark,
    );
  }

  static bool get tabletWidth => 1.sw > 600;

  static TextTheme getBaseTheme(BuildContext context) {
    return Theme.of(context).textTheme;
  }

  static ThemeData baseTheme(BuildContext context) {
    return Theme.of(context);
  }
}

ThemeData get baseTheme => Get.theme;

TextTheme get getBaseTheme => Get.textTheme;
