import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_themes/themes_view.dart';
import 'package:graduation_project/core/constants/app_colors.dart';
import 'package:graduation_project/modules/verify_account/verify_account_controller.dart';
import 'package:pinput/pinput.dart';

class VerifyAccount extends GetView<VerifyAccountController> {
  const VerifyAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Form(
        key: controller.formKey,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text('verification Code',
                    style: Theme.of(context)
                        .primaryTextTheme
                        .displayLarge
                        ?.copyWith(
                            color: Get.isDarkMode
                                ? Themes.white
                                : Themes.lightButtonColor,
                            fontSize: 30)),
                Get.isDarkMode
                    ? Image.asset(
                        'assets/images/Forgetpass_dark.png',
                        scale: 0.2,
                      )
                    : Image.asset(
                        'assets/images/verification.png',
                        scale: 0.2,
                      ),
                Text(
                    'We\'ve sent you a code to your number to verify your account',
                    style: Theme.of(context)
                        .primaryTextTheme
                        .displayLarge
                        ?.copyWith(
                            color: Get.isDarkMode
                                ? Themes.white
                                : Themes.lightButtonColor,
                            fontSize: 20)),
                const SizedBox(height: 16.0),
                Pinput(
                  length: 5,
                  keyboardType: TextInputType.number,
                  controller: controller.otpController,
                  defaultPinTheme: PinTheme(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: AppColors.secondary, width: 2),
                    ),
                  ),
                  focusedPinTheme: PinTheme(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: AppColors.secondary, width: 2),
                    ),
                  ),
                  errorPinTheme: PinTheme(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: Colors.red, width: 2),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return '';
                    }
                    return null;
                  },
                  onCompleted: (value) {
                    controller.verifyCode();
                  },
                ),
                const SizedBox(height: 20),
                Obx(
                  () => controller.loadingResendCode
                      ? const Center(child: CircularProgressIndicator())
                      : InkWell(
                          onTap: () {
                            if (controller.duration.inSeconds <= 0) {
                              controller.resendCode();
                            }
                          },
                          child: Text(
                            controller.duration.inSeconds > 0
                                ? '${controller.towDigits(controller.duration.inMinutes)}:${controller.towDigits(controller.duration.inSeconds.remainder(60))}'
                                : 'Resend Again',
                            style: const TextStyle(
                              fontSize: 18,
                              color: AppColors.primary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                ),
                const SizedBox(height: 20),
                Obx(
                  () => controller.loadingVerifyCode
                      ? const Center(child: CircularProgressIndicator())
                      : SizedBox(
                          width: 300,
                          child: ElevatedButton(
                            onPressed: controller.verifyCode,
                            child: const Text('Submit'),
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
