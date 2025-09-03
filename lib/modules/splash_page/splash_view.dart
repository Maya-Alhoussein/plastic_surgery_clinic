import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graduation_project/modules/splash_page/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SplashController>(
        init: SplashController(),
        builder: (controller) {
          return Scaffold(
              backgroundColor: Colors.white,
              body: Center(
                  child: Image.asset(
                'assets/images/logo.png',
                scale: 2,
              )));
        });
  }
}
