import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_themes/themes_view.dart';
import 'package:graduation_project/core/utils/widgets/custom_textfield.dart';
import 'package:graduation_project/core/validators/confirm_password_validator.dart';
import 'package:graduation_project/core/validators/name_validator.dart';
import 'package:graduation_project/modules/login/login_screen.dart';

import '../../core/datasourse/remote/end_points.dart';
import '../../core/datasourse/remote/requests_helper.dart';
import '../../core/enums/enums.dart';

class ResetPassword extends StatefulWidget {
  final String code;
  const ResetPassword({required this.code, super.key});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  bool isLoading = false;

  _resetPassword() async {
    setState(() {
      isLoading = true;
    });
    try {
      var response = await RequestsHelper.sendRequest(
          type: RequestType.post,
          withAuthentication: true,
          url: Urls.resetPassword,
          data: {
            "code": widget.code,
            "password": passwordController.text,
            "password_confirmation": confirmPasswordController.text,
          });
      setState(() {
        isLoading = false;
      });
      if (response["message"] == "success") {
        Get.snackbar("success", response["message"]);

        Get.offAll(const LoginView());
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

  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text('Add your new password',
                  style: Theme.of(context)
                      .primaryTextTheme
                      .displayLarge
                      ?.copyWith(
                          color: Get.isDarkMode
                              ? Themes.white
                              : Themes.lightButtonColor,
                          fontSize: 30)),
              Text('Add your new password',
                  style: Theme.of(context)
                      .primaryTextTheme
                      .displayLarge
                      ?.copyWith(
                          color: Get.isDarkMode
                              ? Themes.white
                              : Themes.lightButtonColor,
                          fontSize: 20.sp)),
              SizedBox(height: 16.0.h),
              CustomTextField(
                controller: passwordController,
                labelText: 'New Password',
                validators: [NameValidator(length: 8)],
              ),
              SizedBox(height: 10.h),
              CustomTextField(
                controller: confirmPasswordController,
                labelText: 'Confirm Password',
                validators: [
                  ConfirmPasswordValidator(password: passwordController)
                ],
              ),
              SizedBox(height: 50.h),
              isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : SizedBox(
                      width: 300.w,
                      height: 50.h,
                      child: ElevatedButton(
                        onPressed: _resetPassword,
                        child: const Text('Done'),
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
