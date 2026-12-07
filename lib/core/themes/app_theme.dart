import 'package:flutter/material.dart';
import 'package:wateen/core/themes/app_colors_schemes.dart';
import 'package:wateen/core/utils/app_constants.dart';
import 'package:wateen/core/utils/app_text_styles.dart';
import 'package:wateen/core/utils/font_sizes.dart';

abstract class AppTheme {
  static ThemeData get lightTheme => ThemeData(
    fontFamily: AppConstants.appFont,
    extensions: [AppColorsSchemes.light],
    scaffoldBackgroundColor: AppColorsSchemes.light.background,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStatePropertyAll(AppColorsSchemes.light.primary),
        foregroundColor: WidgetStatePropertyAll(AppColorsSchemes.light.white),
        padding: WidgetStatePropertyAll(
          EdgeInsets.symmetric(horizontal: 100, vertical: 8),
        ),
        textStyle: WidgetStatePropertyAll(
          TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    ),
    textTheme: TextTheme(
      displayLarge: AppTextStyles.getBoldStyle(
        fontSize: FontSizes.s64,
        color: AppColorsSchemes.light.black,
      ),
      displayMedium: AppTextStyles.getBoldStyle(
        fontSize: FontSizes.s32,
        color: AppColorsSchemes.light.black,
      ),
      displaySmall: AppTextStyles.getBoldStyle(
        fontSize: FontSizes.s24,
        color: AppColorsSchemes.light.black,
      ),
      headlineLarge: AppTextStyles.getSemiBoldStyle(
        fontSize: FontSizes.s32,
        color: AppColorsSchemes.light.black,
      ),
      headlineMedium: AppTextStyles.getSemiBoldStyle(
        fontSize: FontSizes.s24,
        color: AppColorsSchemes.light.black,
      ),
      headlineSmall: AppTextStyles.getSemiBoldStyle(
        fontSize: FontSizes.s20,
        color: AppColorsSchemes.light.black,
      ),
      titleLarge: AppTextStyles.getMediumStyle(
        fontSize: FontSizes.s22,
        color: AppColorsSchemes.light.black,
      ),
      titleMedium: AppTextStyles.getMediumStyle(
        fontSize: FontSizes.s18,
        color: AppColorsSchemes.light.black,
      ),
      titleSmall: AppTextStyles.getMediumStyle(
        fontSize: FontSizes.s14,
        color: AppColorsSchemes.light.black,
      ),
      bodyLarge: AppTextStyles.getRegularStyle(
        fontSize: FontSizes.s16,
        color: AppColorsSchemes.light.black,
      ),
      bodyMedium: AppTextStyles.getRegularStyle(
        fontSize: FontSizes.s14,
        color: AppColorsSchemes.light.grey,
      ),
      bodySmall: AppTextStyles.getRegularStyle(
        fontSize: FontSizes.s12,
        color: AppColorsSchemes.light.black,
      ),
      labelLarge: AppTextStyles.getMediumStyle(
        fontSize: FontSizes.s14,
        color: AppColorsSchemes.light.black,
      ),
      labelMedium: AppTextStyles.getMediumStyle(
        fontSize: FontSizes.s12,
        color: AppColorsSchemes.light.black,
      ),
      labelSmall: AppTextStyles.getRegularStyle(
        fontSize: FontSizes.s12,
        color: AppColorsSchemes.light.black,
      ),
    ),
  );
}
