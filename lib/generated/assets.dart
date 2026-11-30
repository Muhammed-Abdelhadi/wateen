import 'package:flutter/material.dart';

class Assets {
  static const String wateenLogo = 'assets/images/wateen_logo.png';
  static const String splashBottomCurves =
      'assets/svgs/splash_bottom_curves.svg';
}

Future<void> myPrecacheImage(BuildContext context) async {
  await Future.wait([
    precacheImage(const AssetImage(Assets.splashBottomCurves), context),
  ]);
}
