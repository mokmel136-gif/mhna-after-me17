import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class FontManager {
  static const String defaultFontFamily = 'Tajawal';

  static TextStyle h1_50_500({
    Color? color,
    String? fontFamily,
    FontWeight? fontWeight,
  }) =>
      TextStyle(
        fontSize: 50.sp,
        fontWeight: fontWeight ?? FontWeight.w500,
        color: color ?? Get.theme.colorScheme.onSurface,
        fontFamily: fontFamily ?? defaultFontFamily,
        height: 1.25,
      );

  static TextStyle h1_40_500({
    Color? color,
    String? fontFamily,
    FontWeight? fontWeight,
  }) =>
      TextStyle(
        fontSize: 40.sp,
        fontWeight: fontWeight ?? FontWeight.w500,
        color: color ?? Get.theme.colorScheme.onSurface,
        fontFamily: fontFamily ?? defaultFontFamily,
        height: 1.25,
      );

  static TextStyle h1_32_500({
    Color? color,
    String? fontFamily,
    FontWeight? fontWeight,
  }) =>
      TextStyle(
        fontSize: 32.sp,
        fontWeight: fontWeight ?? FontWeight.w500,
        color: color ?? Get.theme.colorScheme.onSurface,
        fontFamily: fontFamily ?? defaultFontFamily,
        height: 1.3,
      );

  static TextStyle h1_28_600({
    Color? color,
    String? fontFamily,
    FontWeight? fontWeight,
  }) =>
      TextStyle(
        fontSize: 28.sp,
        fontWeight: fontWeight ?? FontWeight.w600,
        color: color ?? Get.theme.colorScheme.onSurface,
        fontFamily: fontFamily ?? defaultFontFamily,
        height: 1.3,
      );

  static TextStyle h1_26_600({
    Color? color,
    String? fontFamily,
    FontWeight? fontWeight,
  }) =>
      TextStyle(
        fontSize: 26.sp,
        fontWeight: fontWeight ?? FontWeight.w600,
        color: color ?? Get.theme.colorScheme.onSurface,
        fontFamily: fontFamily ?? defaultFontFamily,
        height: 1.3,
      );

  static TextStyle h1_24_700({
    Color? color,
    String? fontFamily,
    FontWeight? fontWeight,
  }) =>
      TextStyle(
        fontSize: 24.sp,
        fontWeight: fontWeight ?? FontWeight.w700,
        color: color ?? Get.theme.colorScheme.onSurface,
        fontFamily: fontFamily ?? defaultFontFamily,
        height: 1.4,
      );

  static TextStyle h2_22_700({
    Color? color,
    String? fontFamily,
    FontWeight? fontWeight,
  }) =>
      TextStyle(
        fontSize: 22.sp,
        fontWeight: fontWeight ?? FontWeight.w700,
        color: color ?? Get.theme.colorScheme.onSurface,
        fontFamily: fontFamily ?? defaultFontFamily,
      );

  static TextStyle h2_20_600({
    Color? color,
    String? fontFamily,
    FontWeight? fontWeight,
  }) =>
      TextStyle(
        fontSize: 20.sp,
        fontWeight: fontWeight ?? FontWeight.w600,
        color: color ?? Get.theme.colorScheme.onSurface,
        fontFamily: fontFamily ?? defaultFontFamily,
        height: 1.4,
      );

  static TextStyle h2_18_700({
    Color? color,
    String? fontFamily,
    FontWeight? fontWeight,
  }) =>
      TextStyle(
        fontSize: 18.sp,
        fontWeight: fontWeight ?? FontWeight.w700,
        color: color ?? Get.theme.colorScheme.onSurface,
        fontFamily: fontFamily ?? defaultFontFamily,
        height: 1.2,
      );

  static TextStyle h2_16_400({
    Color? color,
    String? fontFamily,
    FontWeight? fontWeight,
  }) =>
      TextStyle(
        fontSize: 16.sp,
        fontWeight: fontWeight ?? FontWeight.w400,
        color: color ?? Get.theme.colorScheme.onSurface,
        fontFamily: fontFamily ?? defaultFontFamily,
      );

  static TextStyle h2_14_400({
    Color? color,
    String? fontFamily,
    FontWeight? fontWeight,
  }) =>
      TextStyle(
        fontSize: 14.sp,
        fontWeight: fontWeight ?? FontWeight.w400,
        color: color ?? Get.theme.colorScheme.onSurface.withOpacity(0.8),
        fontFamily: fontFamily ?? defaultFontFamily,
        height: 1.5,
      );

  static TextStyle h3_12_400({
    Color? color,
    String? fontFamily,
    FontWeight? fontWeight,
  }) =>
      TextStyle(
        fontSize: 12.sp,
        fontWeight: fontWeight ?? FontWeight.w400,
        color: color ?? Get.theme.colorScheme.onSurface.withOpacity(0.7),
        fontFamily: fontFamily ?? defaultFontFamily,
        height: 1.2,
      );

  static TextStyle h3_10_400({
    Color? color,
    String? fontFamily,
    FontWeight? fontWeight,
  }) =>
      TextStyle(
        fontSize: 10.sp,
        fontWeight: fontWeight ?? FontWeight.w400,
        color: color ?? Get.theme.colorScheme.onSurface.withOpacity(0.6),
        fontFamily: fontFamily ?? defaultFontFamily,
        height: 1.4,
      );

  static TextStyle h3_8_400({
    Color? color,
    String? fontFamily,
    FontWeight? fontWeight,
  }) =>
      TextStyle(
        fontSize: 8.sp,
        fontWeight: fontWeight ?? FontWeight.w400,
        color: color ?? Get.theme.colorScheme.onSurface.withOpacity(0.5),
        fontFamily: fontFamily ?? defaultFontFamily,
        height: 1.4,
      );
}
