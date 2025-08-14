import 'package:flutter/material.dart';
import 'package:flutter_minia_app/presentation/resources/text_styles.dart';

class OnboardingAppBar extends StatelessWidget {
  const OnboardingAppBar({super.key, required this.pageNumber, required this.totalPages});
  final int pageNumber;
  final int totalPages;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text.rich(
          TextSpan(
            text: '$pageNumber',
            style: TextStyles.blackColor18SemiBold,
            children: [
              TextSpan(text: '/$totalPages', style: TextStyles.greyA0Color18SemiBold),
            ],
          ),
        ),
        Text('Skip', style: TextStyles.blackColor18SemiBold),
      ],
    );
  }
}
