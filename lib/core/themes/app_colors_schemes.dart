
import 'package:flutter/material.dart';
import 'package:wateen/core/themes/app_colors.dart';

abstract class AppColorsSchemes {
  static const light = AppColors(
    // Primary
    primary: Color(0xFFA3111B),
    primaryTint: Color(0xFFF6E7E8),

    // General
    black: Color(0xFF000000),
    white: Color(0xFFFFFFFF),
    background: Color(0xFFFDFCFA),
    grey: Color(0xFF1F3D5D),

    // Status
    success: Color(0xFF058707),
    warning: Color(0xFFF2955B),
    urgent: Color(0xFFFFF3CD),
    disable: Color(0xFFB3B3B3),

    // Gray
    stroke: Color(0xFFE2E8F0),
    placeholder: Color(0xFFB8BCC2),
    grayBackground: Color(0xFFEFF0F2),
    counters: Color(0xFFE4E5E9),
    grayNotes: Color(0xFFEBF0F5),

    // Notes
    pinkNotes: Color(0xFFF6E7E8),
    greenNotes: Color(0xFFE4F1EA),
    yellowNotes: Color(0xFFFFF3CD),

    // Icons
    previousIcon: Color(0xFF1F3D5D),
  );

  static const dark = light;
}
