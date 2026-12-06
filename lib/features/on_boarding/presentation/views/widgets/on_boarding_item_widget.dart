import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import 'package:wateen/features/on_boarding/models/on_boarding_item_model.dart';

import '../../../../../generated/assets.dart';
import '../../../../../generated/locale_keys.g.dart';
import 'on_boarding_dots_widget.dart';
import 'on_boarding_item_content_widget.dart';
import 'on_boarding_skip_header_widget.dart';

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
          child: PageView.builder(
            // physics: const NeverScrollableScrollPhysics(),
            controller: widget.pageController,
            itemCount: pages.length,
            onPageChanged: (index) {
              setState(() {
                currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              return Column(
                children: [
                  OnBoardingSkipHeaderWidget(
                    onTap: skipToLastPage,
                  ),
                  const SizedBox(height: 56),
                  Expanded(
                    child: SvgPicture.asset(
                      pages[index].image,
                      fit: BoxFit.contain,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 40),

        OnBoardingDots(pageController: widget.pageController),

        const SizedBox(height: 38),

        OnBoardingItemContentWidget(page: page),

        const SizedBox(height: 20),

        ElevatedButton(
          onPressed: nextPage,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(LocaleKeys.onboarding_continue.tr()),
              const SizedBox(width: 8),
              const FaIcon(FontAwesomeIcons.arrowLeft),
            ],
          ),
        ),
        SizedBox(height: 42),
      ],
    );
  }
}
