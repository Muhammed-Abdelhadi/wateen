import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:wateen/core/themes/theme_extentions.dart';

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
        activeDotColor: context.colors.primary,
        dotColor: context.colors.counters,
        dotHeight: 8,
        dotWidth: 8,
        expansionFactor: 3,
        spacing: 6,
      ),
    );
  }
}
