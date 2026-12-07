import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wateen/features/on_boarding/models/on_boarding_item_model.dart';
import 'package:wateen/features/on_boarding/presentation/views/widgets/on_boarding_skip_header_widget.dart';

class OnBoardingPageViewWidget extends StatelessWidget {
  const OnBoardingPageViewWidget({
    super.key,
    required this.pageController,
    required this.pages,
    required this.onPageChanged,
    required this.onSkip,
  });

  final PageController pageController;
  final List<OnBoardingItemModel> pages;
  final ValueChanged<int> onPageChanged;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      // physics: const NeverScrollableScrollPhysics(),
      controller: pageController,
      itemCount: pages.length,
      onPageChanged: onPageChanged,
      itemBuilder: (context, index) {
        return Column(
          children: [
            OnBoardingSkipHeaderWidget(
              onTap: onSkip,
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
    );
  }
}
