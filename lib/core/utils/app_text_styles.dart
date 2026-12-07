import 'package:flutter/material.dart';
import 'package:wateen/core/utils/app_constants.dart';

import 'font_sizes.dart';

abstract class AppTextStyles {
  static TextStyle _getTextStyle(
    double fontSize,
    FontWeight fontWeight,
    Color color,
  ) {
    return TextStyle(
      fontSize: fontSize,
      color: color,
      fontWeight: fontWeight,
      fontFamily: AppConstants.appFont,
    );
  }

  // bold style
  static TextStyle getBoldStyle({double? fontSize, required Color color}) {
    return _getTextStyle(fontSize ?? FontSizes.s32, FontWeight.bold, color);
  }

  // semi-bold style
  static TextStyle getSemiBoldStyle({double? fontSize, required Color color}) {
    return _getTextStyle(fontSize ?? FontSizes.s24, FontWeight.w600, color);
  }

  // Medium style
  static TextStyle getMediumStyle({double? fontSize, required Color color}) {
    return _getTextStyle(fontSize ?? FontSizes.s16, FontWeight.w500, color);
  }

  // Regular style
  static TextStyle getRegularStyle({double? fontSize, required Color color}) {
    return _getTextStyle(fontSize ?? FontSizes.s14, FontWeight.w400, color);
  }
}
