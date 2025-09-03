import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_themes/themes_view.dart';

import '../../core/datasourse/remote/end_points.dart';
import '../../core/datasourse/remote/requests_helper.dart';
import '../../core/enums/enums.dart';

class VerificationCode extends StatefulWidget {
  const VerificationCode({super.key});

  @override
  State<VerificationCode> createState() => _VerificationCodeState();
}

class _VerificationCodeState extends State<VerificationCode> {
  bool isLoading = false;

  _checkCode(String code) async {
    setState(() {
      isLoading = true;
    });
    try {
      var response = await RequestsHelper.sendRequest(
          type: RequestType.post,
          withAuthentication: true,
          url: Urls.checkCode,
          data: {"code": code});
      setState(() {
        isLoading = false;
      });
      if (response["message"] == "success") {
        Get.snackbar("success", response["message"]);

        // Get.to(const ResetPassword());
      }
    } catch (e) {
      if (e is CustomErrorException) {
        Get.snackbar(
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.redAccent,
            "error",
            e.message);
      } else {
        print(e.toString());
      }

      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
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
                          fontSize: 30.sp)),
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
              isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : OtpTextField(
                      borderRadius: BorderRadius.circular(15),
                      focusedBorderColor: Themes.lightThemeColor,
                      enabledBorderColor:
                          Get.isDarkMode ? Themes.white : Colors.grey,
                      fieldWidth: 55.w,
                      numberOfFields: 5,

                      showFieldAsBox: true,
                      onCodeChanged: (String code) {},
                      onSubmit: (String verificationCode) {
                        _checkCode(verificationCode);
                      }, // end onSubmit
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
