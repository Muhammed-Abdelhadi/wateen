import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../models/on_boarding_item_model.dart';

class OnBoardingItemContentWidget extends StatelessWidget {
  const OnBoardingItemContentWidget({
    super.key,
    required this.page,
  });

  final OnBoardingItemModel page;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(page.title.tr()),
        const SizedBox(height: 8),
        Text(page.description.tr()),
      ],
    );
  }
}
