import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:graduation_project/app_themes/themes_view.dart';
import 'package:graduation_project/modules/signup/sign_up_controller.dart';

import 'package:intl/intl.dart';

class SignUpView extends GetView<SignupController> {
  @override
  final SignupController controller = Get.put(SignupController());

  SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SignupController>(
      builder: (controller) {
        return Form(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          key: controller.signupFormKey,
          child: Scaffold(
            appBar: AppBar(
              title: Text('Sign Up',
                  style: Theme.of(context)
                      .primaryTextTheme
                      .displayLarge
                      ?.copyWith(
                          color: Get.isDarkMode
                              ? Themes.white
                              : Themes.lightButtonColor,
                          fontSize: 30.sp)),
            ),
            body: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Container(
                          height: 100.h,
                          width: 100.w,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(50),
                            child: controller.imagePath.isNotEmpty
                                ? Image.file(
                                    File(controller.imagePath.toString()),
                                    fit: BoxFit.cover,
                                  )
                                : CachedNetworkImage(
                                    imageUrl:
                                        'https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_640.png',
                                    fit: BoxFit.cover,
                                  ),
                          ),
                        ),
                        TextButton(
                            onPressed: () {
                              controller.getImage();
                            },
                            child: const Text('pick your image'))
                      ],
                    ),

                    SizedBox(height: 10.h),

                    Theme(
                      data: Theme.of(context).copyWith(
                        primaryColor:
                            const Color(0xFF6ECDC0), // Set border color
                      ),
                      child: Column(
                        children: [
                          SizedBox(
                            height: 40.h,
                            child: TextFormField(
                              // controller: controller.firstNameController,
                              decoration: InputDecoration(
                                labelText: 'First Name',
                                labelStyle: const TextStyle(color: Colors.grey),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30.0),
                                  borderSide:
                                      BorderSide(color: Themes.lightThemeColor),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 10.h),
                          SizedBox(
                            height: 40.h,
                            child: TextFormField(
                              // controller: controller.lastNameController,
                              decoration: InputDecoration(
                                labelText: 'Last Name',
                                labelStyle: const TextStyle(color: Colors.grey),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30.0),
                                  borderSide:
                                      BorderSide(color: Themes.lightThemeColor),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 10.h),
                          SizedBox(
                            height: 40.h,
                            child: TextFormField(
                              // controller: controller.phoneController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: 'Phone Number',
                                labelStyle: const TextStyle(color: Colors.grey),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30.0),
                                  borderSide:
                                      BorderSide(color: Themes.lightThemeColor),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 10.h),
                          SizedBox(
                            height: 40.h,
                            child: TextFormField(
                              autovalidateMode: controller.isValidationEnabled
                                  ? AutovalidateMode.always
                                  : AutovalidateMode.disabled,
                              // controller: controller.passwordController,
                              // obscureText: !controller.isPasswordHidden.value,
                              decoration: InputDecoration(
                                labelText: 'Password',
                                labelStyle: const TextStyle(color: Colors.grey),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30.0),
                                  borderSide:
                                      BorderSide(color: Themes.lightThemeColor),
                                ),
                                // suffixIcon: IconButton(
                                //   icon: Icon(controller.isPasswordHidden.value
                                //       ? Icons.visibility_off
                                //       : Icons.visibility),
                                //   color: Colors.grey,
                                //   onPressed: () {
                                //     controller.isPasswordHidden.value =
                                //         !controller.isPasswordHidden.value;
                                //   },
                                // ),
                              ),
                            ),
                          ),
                          SizedBox(height: 10.h),
                          SizedBox(
                            height: 40.h,
                            child: TextFormField(
                              autovalidateMode: controller.isValidationEnabled
                                  ? AutovalidateMode.always
                                  : AutovalidateMode.disabled,
                              // controller: controller.confirmPasswordController,
                              // obscureText: controller.isPasswordHidden.value,
                              decoration: InputDecoration(
                                labelText: 'Reset Password',
                                labelStyle: const TextStyle(color: Colors.grey),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30.0),
                                  borderSide:
                                      BorderSide(color: Themes.lightThemeColor),
                                ),
                                // suffixIcon: IconButton(
                                //   icon: Icon(controller.isPasswordHidden.value
                                //       ? Icons.visibility_off
                                //       : Icons.visibility),
                                //   color: Colors.grey,
                                //   onPressed: () {
                                //     controller.isPasswordHidden.value =
                                //         !controller.isPasswordHidden.value;
                                //   },
                                // ),
                              ),
                            ),
                          ),
                          SizedBox(height: 10.h),
                          Container(
                            height: 40.h,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: Themes.lightThemeColor),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Padding(
                                    padding: EdgeInsets.all(8.0),
                                    child: Text(
                                      'Date of Birth',
                                      style: TextStyle(
                                          color: Colors.grey, fontSize: 15),
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () =>
                                        controller.pickDate(context),
                                    child: Obx(
                                      () => Text(
                                        DateFormat('yMMMMd').format(
                                            controller.selectedDate.value),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 10.h),
                    Container(
                      height: 40.h,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Themes.lightThemeColor)),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Gender ',
                              style:
                                  TextStyle(color: Colors.grey, fontSize: 15),
                            ),
                            Row(
                              children: [
                                Obx(
                                  () => Radio(
                                    value: 'Male',
                                    groupValue: controller.selectedGender.value,
                                    onChanged: (value) {
                                      controller.selectedGender(value);
                                    },
                                    fillColor: WidgetStateProperty.all(
                                        Themes.lightThemeColor),
                                  ),
                                ),
                                const Text(
                                  'Male',
                                ),
                                Obx(
                                  () => Radio(
                                    value: 'Female',
                                    groupValue: controller.selectedGender.value,
                                    onChanged: (value) {
                                      controller.selectedGender(value);
                                    },
                                    fillColor: WidgetStateProperty.all(
                                        Themes.lightThemeColor),
                                  ),
                                ),
                                const Text(
                                  'Female',
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 30.h),
                    SizedBox(
                      width: 300.w,
                      height: 40.h,
                      child: ElevatedButton(
                        onPressed: () {
                          // Get.to(SignUp2View());
                        },
                        child: const Text('Next'),
                      ),
                    ),

                    // i have to wrap the elevated button with obx
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
