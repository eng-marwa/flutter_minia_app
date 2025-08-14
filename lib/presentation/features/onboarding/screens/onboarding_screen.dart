import 'package:flutter/material.dart';
import 'package:flutter_minia_app/core/ui_constants/onboarding.dart';
import 'package:flutter_minia_app/presentation/features/onboarding/widgets/onboarding_app_bar.dart';
import 'package:flutter_minia_app/presentation/resources/color_manager.dart';
import 'package:flutter_minia_app/presentation/resources/text_styles.dart';
import 'package:flutter_svg/flutter_svg.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              OnboardingAppBar(pageNumber: currentPage + 1, totalPages: 3),
              const SizedBox(height: 150.0),
              SvgPicture.asset(
                onboardingList[currentPage].imagePath,
                height: 230,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              SizedBox(height: 40),
              Text(
                onboardingList[currentPage].title,
                style: TextStyles.blackColor24ExtraBold,
              ),
              SizedBox(height: 10),
              Text(
                onboardingList[currentPage].description,
                style: TextStyles.greyA8Color14SemiBold,
                textAlign: TextAlign.center,
              ),
              Expanded(
                child: Container(
                  alignment: Alignment.bottomCenter,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Visibility(
                        visible: currentPage > 0,
                        maintainAnimation: true,
                        maintainState: true,
                        maintainSize: true,
                        child: TextButton(
                          onPressed: () {
                            setState(() {
                              currentPage--;
                            });
                          },
                          child: Text(
                            "Prev",
                            style: TextStyles.greyA0Color18SemiBold,
                          ),
                        ),
                      ),
                      Row(
                        children: List.generate(
                          onboardingList.length,
                          (index) => AnimatedContainer(
                            width: index == currentPage ? 40 : 10,
                            height: 10.0,
                            margin: EdgeInsetsDirectional.only(end: 10.0),
                            duration: Duration(seconds: 1),
                            decoration: BoxDecoration(
                              color: index == currentPage
                                  ? ColorManager.navy17Color
                                  : ColorManager.navy17ColorWithOpacity,
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            if (currentPage != onboardingList.length - 1)
                              currentPage++;
                          });
                        },
                        child: Text(
                          currentPage == onboardingList.length - 1
                              ? "Get Started"
                              : "Next",
                          style: TextStyles.pink83Color18SemiBold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
