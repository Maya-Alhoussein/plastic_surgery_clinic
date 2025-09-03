import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:graduation_project/core/constants/app_colors.dart';

import 'on_boarding_controller.dart';

class OnBoardingPage extends StatelessWidget {
  OnBoardingPage({super.key});

  final controller = OnBoardingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            PageView.builder(
                controller: controller.pageController,
                onPageChanged: controller.selectedPageIndex,
                itemCount: controller.onboardingPages.length,
                itemBuilder: (context, index) {
                  return Container(
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SvgPicture.asset(
                            controller.onboardingPages[index].imageAsset,
                            height: 400,
                            width: 400,
                          ),
                          Center(
                            child: Text(
                              controller.onboardingPages[index].title,
                              style: const TextStyle(
                                  fontSize: 30,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Center(
                            child: Text(
                              controller.onboardingPages[index].description,
                              style: const TextStyle(
                                fontSize: 20,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
            Positioned(
              bottom: 20,
              left: 20,
              child: Row(
                  children: List.generate(
                      controller.onboardingPages.length,
                      (index) => Obx(
                            () => Container(
                              margin: const EdgeInsets.all(4),
                              width: 12,
                              height: 12,
                              decoration: BoxDecoration(
                                  color: controller.selectedPageIndex.value ==
                                          index
                                      ? AppColors.secondary
                                      : Colors.grey,
                                  shape: BoxShape.circle),
                            ),
                          ))),
            ),
            Positioned(
                right: 20,
                bottom: 20,
                child: Obx(
                  () => FloatingActionButton(
                      backgroundColor: AppColors.secondary,
                      onPressed: controller.forwardAction,
                      child: controller.isLastPage
                          ? const Text(
                              'start',
                              style: TextStyle(color: Colors.white),
                            )
                          : const Text(
                              'Next',
                              style: TextStyle(color: Colors.white),
                            )),
                ))
          ],
        ),
      ),
    );
  }
}
