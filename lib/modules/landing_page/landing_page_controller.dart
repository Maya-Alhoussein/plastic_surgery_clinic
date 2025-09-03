import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NavBarController extends GetxController with SingleGetTickerProviderMixin {
  late int tabindex;
  late PageController pageController;
  late AnimationController animationController;

  @override
  void onInit() {
    super.onInit();
    tabindex = 2;
    pageController = PageController(initialPage: tabindex);
    animationController = AnimationController(
      vsync: this, // Use `this` since NavBarController now extends SingleGetTickerProviderMixin
      duration: const Duration(milliseconds: 200), // Set the duration as needed
    );
  }

  void chagetabindex(int index) {
    tabindex = index;
    pageController.animateToPage(index,
        duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    update();
  }

  @override
  void dispose() {
    pageController.dispose();
    animationController.dispose();
    super.dispose();
  }
}
