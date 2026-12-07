import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wateen/core/themes/theme_extentions.dart';

import '../../../../../generated/assets.dart';
import '../../../../../generated/locale_keys.g.dart';

class OnBoardingSkipHeaderWidget extends StatelessWidget {
  const OnBoardingSkipHeaderWidget({
    super.key,
    this.onTap,
  });

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                LocaleKeys.onboarding_skip.tr(),
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colors.grey,
                ),
              ),
              const SizedBox(width: 4),
              SvgPicture.asset(Assets.next),
            ],
          ),
        ),
      ],
    );
  }
}
