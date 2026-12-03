import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:wateen/generated/locale_keys.g.dart';

class OnBoardingViewBodyWidget extends StatelessWidget {
  const OnBoardingViewBodyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(LocaleKeys.onboarding_screen1_title.tr()),
          ],
        )
      ],
    );
  }
}
