
import 'package:flutter/material.dart';

class AppColors extends ThemeExtension<AppColors> {
  // Primary
  final Color primary;
  final Color primaryTint;

  // General
  final Color black;
  final Color white;
  final Color background;
  final Color grey;

  // Status
  final Color success;
  final Color warning;
  final Color urgent;
  final Color disable;

  // Gray
  final Color stroke;
  final Color placeholder;
  final Color grayBackground;
  final Color counters;
  final Color grayNotes;

  // Notes
  final Color pinkNotes;
  final Color greenNotes;
  final Color yellowNotes;

  // Icons
  final Color previousIcon;

  const AppColors({
    required this.primary,
    required this.primaryTint,
    required this.black,
    required this.white,
    required this.background,
    required this.grey,
    required this.success,
    required this.warning,
    required this.urgent,
    required this.disable,
    required this.stroke,
    required this.placeholder,
    required this.grayBackground,
    required this.counters,
    required this.grayNotes,
    required this.pinkNotes,
    required this.greenNotes,
    required this.yellowNotes,
    required this.previousIcon,
  });

  @override
  AppColors copyWith({
    Color? primary,
    Color? primaryTint,
    Color? black,
    Color? white,
    Color? background,
    Color? grey,
    Color? success,
    Color? warning,
    Color? urgent,
    Color? disable,
    Color? stroke,
    Color? placeholder,
    Color? grayBackground,
    Color? counters,
    Color? grayNotes,
    Color? pinkNotes,
    Color? greenNotes,
    Color? yellowNotes,
    Color? previousIcon,
  }) {
    return AppColors(
      primary: primary ?? this.primary,
      primaryTint: primaryTint ?? this.primaryTint,
      black: black ?? this.black,
      white: white ?? this.white,
      background: background ?? this.background,
      grey: grey ?? this.grey,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      urgent: urgent ?? this.urgent,
      disable: disable ?? this.disable,
      stroke: stroke ?? this.stroke,
      placeholder: placeholder ?? this.placeholder,
      grayBackground: grayBackground ?? this.grayBackground,
      counters: counters ?? this.counters,
      grayNotes: grayNotes ?? this.grayNotes,
      pinkNotes: pinkNotes ?? this.pinkNotes,
      greenNotes: greenNotes ?? this.greenNotes,
      yellowNotes: yellowNotes ?? this.yellowNotes,
      previousIcon: previousIcon ?? this.previousIcon,
    );
  }

  @override
  AppColors lerp(covariant AppColors? other, double t) {
    if (other == null) return this;

    return AppColors(
      primary: Color.lerp(primary, other.primary, t)!,
      primaryTint: Color.lerp(primaryTint, other.primaryTint, t)!,
      black: Color.lerp(black, other.black, t)!,
      white: Color.lerp(white, other.white, t)!,
      background: Color.lerp(background, other.background, t)!,
      grey: Color.lerp(grey, other.grey, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      urgent: Color.lerp(urgent, other.urgent, t)!,
      disable: Color.lerp(disable, other.disable, t)!,
      stroke: Color.lerp(stroke, other.stroke, t)!,
      placeholder: Color.lerp(placeholder, other.placeholder, t)!,
      grayBackground: Color.lerp(
        grayBackground,
        other.grayBackground,
        t,
      )!,
      counters: Color.lerp(counters, other.counters, t)!,
      grayNotes: Color.lerp(grayNotes, other.grayNotes, t)!,
      pinkNotes: Color.lerp(pinkNotes, other.pinkNotes, t)!,
      greenNotes: Color.lerp(greenNotes, other.greenNotes, t)!,
      yellowNotes: Color.lerp(yellowNotes, other.yellowNotes, t)!,
      previousIcon: Color.lerp(previousIcon, other.previousIcon, t)!,
    );
  }
}
