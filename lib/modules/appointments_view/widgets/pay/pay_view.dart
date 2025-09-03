import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_themes/themes_view.dart';
import 'package:graduation_project/core/utils/widgets/custom_textfield.dart';
import 'package:graduation_project/core/validators/required_validator.dart';
import 'package:graduation_project/modules/appointments_view/getx/pays_controller.dart';
import 'package:lottie/lottie.dart';

class PayView extends GetView<PaysController> {
  const PayView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Get.isDarkMode ? Themes.black : Themes.white,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: Form(
            key: controller.storeFormKey,
            child: Column(
              children: [
                Text('Do you want to pay ? ',
                    style: Theme.of(context)
                        .primaryTextTheme
                        .displayLarge
                        ?.copyWith(
                            color: Get.isDarkMode
                                ? Themes.white
                                : Themes.lightButtonColor,
                            fontSize: 30.sp)),
                SizedBox(height: 16.0.h),
                Lottie.asset('assets/animation/payment-done.json', height: 250),
                SizedBox(
                  height: 16.h,
                ),
                Container(
                  height: 60,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.grey.withOpacity(0.2)),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Your Budget',
                            style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: Get.isDarkMode
                                    ? Themes.darkThemeColor
                                    : Themes.lightButtonColor)),
                        Text(
                            '${controller.appController.user.userable?.wallet?.toStringAsFixed(0)} sp',
                            style: TextStyle(fontSize: 16.sp)),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 16.h,
                ),
                Container(
                  height: 60,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.grey.withOpacity(0.2)),
                  child: Padding(
                    padding: const EdgeInsets.all(15),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Total Appointment cost',
                            style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: Get.isDarkMode
                                    ? Themes.darkThemeColor
                                    : Themes.lightButtonColor)),
                        Text(
                            '${controller.paysResponse.data?.rest?.toStringAsFixed(0)} sp',
                            style: TextStyle(fontSize: 16.sp)),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: 16.h,
                ),
                Text('Enter the amount you want to pay',
                    style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: Get.isDarkMode
                            ? Themes.white
                            : Themes.lightButtonColor)),
                SizedBox(
                  height: 16.h,
                ),
                CustomTextField(
                  controller: controller.amountController,
                  keyboardType: TextInputType.number,
                  labelText: 'Amount',
                  hintText: "***\$",
                  validators: [RequiredValidator()],
                ),
                SizedBox(
                  height: 16.h,
                ),
                Obx(
                  () => controller.loadingStorePay
                      ? const Center(child: CircularProgressIndicator())
                      : SizedBox(
                          width: 200,
                          child: ElevatedButton(
                            onPressed: controller.storePay,
                            // _sendCode,
                            child: const Text('Next'),
                          ),
                        ),
                ),
                const SizedBox(height: 20)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
