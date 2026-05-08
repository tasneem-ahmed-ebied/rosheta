import 'package:flutter/material.dart';
import 'package:rosheta/core/assets_manager.dart';
import 'package:rosheta/core/color_manager.dart';
import 'package:rosheta/core/utils.dart';

import '../../../controller/onbourding_controller.dart';
import '../../../core/height_manager.dart';
import '../widget/button_section.dart';
import '../widget/onbourding_item.dart';
import '../widget/skip_button.dart';

class OnboardingModel {
  final String image;
  final String text;

  OnboardingModel({required this.image, required this.text});
}

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final controller = OnboardingController();
  int currentIndex = 0;

  final List<OnboardingModel> pages = [
    OnboardingModel(image: AssetsValuesManager.onBoarding1, text: Utils.onboarding1),
    OnboardingModel(image: AssetsValuesManager.onBoarding2, text: Utils.onboarding2),
    OnboardingModel(image: AssetsValuesManager.onBoarding3, text: Utils.onboarding3),
    OnboardingModel(image: AssetsValuesManager.onBoarding4, text: Utils.onboarding4),
  ];

  @override
  void dispose() {
    controller.pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      body: Column(
        children: [

           SizedBox(height: HeightManager.h30),

          SkipButton(
            onTap: () => controller.skip(context),
          ),

          Expanded(
            child: PageView.builder(
              controller: controller.pageController,
              itemCount: pages.length,
              onPageChanged: (index) {
                setState(() {
                  currentIndex = index;
                });
              },
              itemBuilder: (context, index) {
                final page = pages[index];
                return OnboardingItem(
                  image: page.image,
                  text: page.text,
                );
              },
            ),
          ),

          BottomNavigationSection(
            controller: controller.pageController,
            count: pages.length,
            onNext: () {
              controller.nextPage(
                context,
                currentIndex,
                pages.length - 1,
              );
            },
          ),

           SizedBox(height: HeightManager.h55),
        ],
      ),
    );
  }
}