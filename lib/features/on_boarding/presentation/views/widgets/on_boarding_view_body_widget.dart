
import 'package:flutter/material.dart';

import 'on_boarding_item_widget.dart';

class OnBoardingViewBodyWidget extends StatefulWidget {
  const OnBoardingViewBodyWidget({super.key});

  @override
  State<OnBoardingViewBodyWidget> createState() =>
      _OnBoardingViewBodyWidgetState();
}

class _OnBoardingViewBodyWidgetState
    extends State<OnBoardingViewBodyWidget> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: OnBoardingItemWidget(
          pageController: _pageController,
        ),
      ),
    );
  }
}
