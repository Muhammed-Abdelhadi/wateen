import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../generated/assets.dart';
import '../../../../../generated/locale_keys.g.dart';

class OnBoardingSkipHeaderWidget extends StatelessWidget {
  const OnBoardingSkipHeaderWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Text(LocaleKeys.onboarding_skip.tr()),
        SvgPicture.asset(Assets.next),
      ],
    );
  }
}
