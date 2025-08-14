import 'package:flutter_minia_app/presentation/features/onboarding/model/onboarding_data.dart';
import 'package:flutter_minia_app/presentation/resources/image_manager.dart';

final onboardingList = [
  OnboardingData(
    title: 'Choose Products',
    description:
        'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.',
    imagePath: ImageManager.onboarding1,
  ),
  OnboardingData(
    title: 'Make Payment',
    description:
        'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.',
    imagePath: ImageManager.onboarding2,
  ),
  OnboardingData(
    title: 'Get Your Order',
    description:
        'Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit officia consequat duis enim velit mollit.',
    imagePath: ImageManager.onboarding3,
  ),
];
