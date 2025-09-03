import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_controller.dart';
import 'package:graduation_project/core/datasourse/remote/end_points.dart';
import 'package:graduation_project/core/datasourse/remote/requests_helper.dart';
import 'package:graduation_project/core/enums/enums.dart';
import 'package:graduation_project/modules/forget_password/reset_password.dart';
import 'package:graduation_project/modules/landing_page/landing_page.dart';

class VerifyAccountController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final TextEditingController otpController = TextEditingController();
  late String phone;
  late bool isRegister;
  final RxBool _loadingResendCode = false.obs;
  final RxBool _loadingVerifyCode = false.obs;
  late Timer timer;
  final Rx<Duration> _duration = const Duration(minutes: 2).obs;

  String towDigits(int n) => n.toString().padLeft(2, '0');

  Duration get duration => _duration.value;

  bool get loadingResendCode => _loadingResendCode.value;

  bool get loadingVerifyCode => _loadingVerifyCode.value;

  set loadingResendCode(value) => _loadingResendCode.value = value;

  set loadingVerifyCode(value) => _loadingVerifyCode.value = value;

  set duration(value) => _duration.value = value;

  resendCode() async {
    try {
      loadingResendCode = true;
      await RequestsHelper.sendRequest(
        type: RequestType.post,
        url: Urls.sendCode,
        data: {
          'phone': phone,
        },
      );
      duration = const Duration(minutes: 2);
      stopTimer();
      startTimer();
    } catch (e) {
      if (e is CustomErrorException) {
        Get.snackbar(
          'error',
          e.message.toString(),
          backgroundColor: Colors.red,
          snackPosition: SnackPosition.TOP,
          colorText: Colors.white,
        );
      }
    } finally {
      loadingResendCode = false;
    }
  }

  verifyCode() async {
    if (formKey.currentState!.validate()) {
      try {
        loadingVerifyCode = true;
        final response = await RequestsHelper.sendRequest(
          type: RequestType.post,
          url: Urls.checkCode,
          data: {
            'code': otpController.text,
            'for-register': isRegister ? 1 : 0,
          },
        );

        if (isRegister) {
          Get.find<AppController>().isGuest = false;
          Get.to(() => const NavBar());
        } else {
          Get.to(ResetPassword(code: otpController.text));
        }
      } catch (e) {
        if (e is CustomErrorException) {
          Get.snackbar(
            'error',
            e.message.toString(),
            backgroundColor: Colors.red,
            snackPosition: SnackPosition.TOP,
            colorText: Colors.white,
          );
        }
      } finally {
        loadingVerifyCode = false;
      }
    }
  }

  startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (duration.inSeconds > 0) {
        final durationInSecond = duration.inSeconds - 1;
        duration = Duration(seconds: durationInSecond);
      } else {
        stopTimer();
      }
    });
  }

  stopTimer() {
    timer.cancel();
  }

  @override
  void onInit() {
    phone = Get.arguments['phone'] ?? '';
    isRegister = Get.arguments['isRegister'] ?? false;
    startTimer();
    super.onInit();
  }

  @override
  void dispose() {
    stopTimer();
    super.dispose();
  }
}

class VerifyAccountBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => VerifyAccountController());
  }
}
