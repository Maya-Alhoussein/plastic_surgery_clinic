import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_themes/themes_view.dart';
import 'package:graduation_project/core/constants/app_colors.dart';
import 'package:graduation_project/modules/appointments_view/getx/pays_controller.dart';
import 'package:lottie/lottie.dart';
import 'package:pinput/pinput.dart';

class PaymentVerificationCode extends GetView<PaysController> {
  const PaymentVerificationCode({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Get.isDarkMode ? Themes.black : Themes.white,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        child: SingleChildScrollView(
          child: Form(
            key: controller.paymentFormKey,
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
                            fontSize: 30.sp)),
                Lottie.asset('assets/animation/u2xtqRN8Kj.json'),
                Text('We \'ve sent you a code to your number',
                    style: Theme.of(context)
                        .primaryTextTheme
                        .displayLarge
                        ?.copyWith(
                            color: Get.isDarkMode
                                ? Themes.white
                                : Themes.lightButtonColor,
                            fontSize: 20.sp)),
                SizedBox(height: 16.0.h),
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
                    controller.verifyPayment();
                  },
                ),
                SizedBox(height: 10.h),
                Obx(
                  () => controller.loadingReSendCode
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
                SizedBox(height: 10.h),
                Obx(
                  () => controller.loadingConfirmPayment
                      ? const Center(child: CircularProgressIndicator())
                      : SizedBox(
                          width: 200,
                          child: ElevatedButton(
                            onPressed: controller.verifyPayment,
                            // _sendCode,
                            child: const Text('Next'),
                          ),
                        ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
