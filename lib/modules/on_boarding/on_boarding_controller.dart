import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:graduation_project/core/datasourse/local/shared_prefrences_helper.dart';
import 'package:graduation_project/modules/login/login_screen.dart';

import 'on_boarding_info.dart';

class OnBoardingController extends GetxController {
  var pageController = PageController();

  bool get isLastPage => selectedPageIndex.value == onboardingPages.length - 1;

  forwardAction() {
    if (isLastPage) {
      Get.offAll(const LoginView());
      SharedPreferencesHelper.setOnBoarding();
    } else {
      pageController.nextPage(duration: 300.milliseconds, curve: Curves.ease);
    }
  }

  var selectedPageIndex = 0.obs;
  List<OnBoardingInfo> onboardingPages = [
    OnBoardingInfo("assets/images/booking.svg", 'Appointments',
        "you can book your appointment with our application and see all your appointments with details."),
    OnBoardingInfo("assets/images/virtual.svg", "virtual consulting",
        "you can consult the doctor about whatever you want through our application."),
    OnBoardingInfo("assets/images/communication.svg", "interacting with doctor",
        "you can see what we provide in our clinic and interacts with doctor's post."),
  ];
}
