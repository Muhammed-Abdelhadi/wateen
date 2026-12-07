import 'package:flutter/material.dart';

import 'package:wateen/features/on_boarding/models/on_boarding_item_model.dart';
import 'package:wateen/features/on_boarding/presentation/views/widgets/on_boarding_button_widget.dart';
import 'package:wateen/features/on_boarding/presentation/views/widgets/on_boarding_page_view_widget.dart';

import '../../../../../generated/assets.dart';
import '../../../../../generated/locale_keys.g.dart';
import 'on_boarding_dots_widget.dart';
import 'on_boarding_item_content_widget.dart';

class OnBoardingItemWidget extends StatefulWidget {
  const OnBoardingItemWidget({super.key, required this.pageController});

  final PageController pageController;

  @override
  State<OnBoardingItemWidget> createState() => _OnBoardingItemWidgetState();
}

class _OnBoardingItemWidgetState extends State<OnBoardingItemWidget> {
  int currentPage = 0;

  late final List<OnBoardingItemModel> pages = [
    OnBoardingItemModel(
      title: LocaleKeys.onboarding_screen1_title,
      image: Assets.onBoarding1,
      description: LocaleKeys.onboarding_screen1_description,
    ),
    OnBoardingItemModel(
      title: LocaleKeys.onboarding_screen2_title,
      image: Assets.onBoarding2,
      description: LocaleKeys.onboarding_screen2_description,
    ),
    OnBoardingItemModel(
      title: LocaleKeys.onboarding_screen3_title,
      image: Assets.onBoarding3,
      description: LocaleKeys.onboarding_screen3_description,
    ),
  ];

  void nextPage() {
    if (currentPage < pages.length - 1) {
      widget.pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      // Navigate to the next screen
    }
  }

  void skipToLastPage() {
    widget.pageController.animateToPage(
      pages.length - 1,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final page = pages[currentPage];

    return Column(
      children: [
        Expanded(
          child: OnBoardingPageViewWidget(
            pageController: widget.pageController,
            pages: pages,
            onPageChanged: (index) {
              setState(() {
                currentPage = index;
              });
            },
            onSkip: skipToLastPage,
          ),
        ),
        const SizedBox(height: 40),
        OnBoardingDots(pageController: widget.pageController),
        const SizedBox(height: 38),
        OnBoardingItemContentWidget(page: page),
        const SizedBox(height: 20),
        OnBoardingButtonWidget(
          onPressed: nextPage,
        ),
        const SizedBox(height: 42),
      ],
    );
  }
}
