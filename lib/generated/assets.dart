import 'package:flutter/material.dart';

class Assets {
  static const String wateenLogo = 'assets/images/wateen_logo.png';
  static const String next = 'assets/svgs/next.svg';
  static const String onBoarding1 = 'assets/svgs/on_boarding_1.svg';
  static const String onBoarding2 = 'assets/svgs/on_boarding_2.svg';
  static const String onBoarding3 = 'assets/svgs/on_boarding_3.svg';
  static const String splashBottomCurves =
      'assets/svgs/splash_bottom_curves.svg';
}

Future<void> myPrecacheImage(BuildContext context) async {
  await Future.wait([
    precacheImage(const AssetImage(Assets.next), context),
    precacheImage(const AssetImage(Assets.onBoarding1), context),
    precacheImage(const AssetImage(Assets.onBoarding2), context),
    precacheImage(const AssetImage(Assets.onBoarding3), context),
    precacheImage(const AssetImage(Assets.splashBottomCurves), context),
  ]);
}
