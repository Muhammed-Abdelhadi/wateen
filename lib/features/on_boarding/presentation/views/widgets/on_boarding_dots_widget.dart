import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../../../core/themes/app_colors_schemes.dart';

class OnBoardingDots extends StatelessWidget {
  const OnBoardingDots({
    super.key,
    required this._pageController,
  });

  final PageController _pageController;

  @override
  Widget build(BuildContext context) {
    return SmoothPageIndicator(
      controller: _pageController,
      count: 3,
      effect: ExpandingDotsEffect(
        activeDotColor: AppColorsSchemes.light.primary,
        dotColor: AppColorsSchemes.light.counters,
        dotHeight: 8,
        dotWidth: 8,
        expansionFactor: 3,
        spacing: 6,
      ),
    );
  }
}
