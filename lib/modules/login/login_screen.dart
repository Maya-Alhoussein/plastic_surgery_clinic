import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:graduation_project/app_controller.dart';
import 'package:graduation_project/app_themes/themes_view.dart';
import 'package:graduation_project/core/constants/app_image.dart';
import 'package:graduation_project/core/datasourse/local/local_cash_keys.dart';
import 'package:graduation_project/core/datasourse/local/shared_prefrences_helper.dart';
import 'package:graduation_project/core/utils/widgets/custom_textfield.dart';
import 'package:graduation_project/core/validators/name_validator.dart';
import 'package:graduation_project/core/validators/phone_number_validator.dart';
import 'package:graduation_project/core/validators/required_validator.dart';
import 'package:graduation_project/models/auth/user_model.dart';
import 'package:graduation_project/modules/forget_password/add_number.dart';

import 'package:graduation_project/modules/signup/presentation/screens/sign_up_screen.dart';

import '../../core/datasourse/remote/end_points.dart';
import '../../core/datasourse/remote/requests_helper.dart';
import '../../core/enums/enums.dart';
import '../landing_page/landing_page.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  bool isLoading = false;
  bool isPassword = true;

  _login() async {
    if (formKey.currentState?.validate() ?? false) {
      setState(() {
        isLoading = true;
      });
      try {
        String? fcmToken;
        if (SharedPreferencesHelper.containsKey(PrefKeys.fcmToken)) {
          fcmToken =
              await SharedPreferencesHelper.getData(key: PrefKeys.fcmToken);
        } else {
          fcmToken = await FirebaseMessaging.instance.getToken();
          log(fcmToken.toString(), name: "fcm token");
          SharedPreferencesHelper.saveData(
              key: PrefKeys.fcmToken, value: fcmToken);
        }

        var response = await RequestsHelper.sendRequest(
            type: RequestType.post,
            url: Urls.login,
            data: {
              "phone": phoneNumberController.text,
              "password": passwordController.text,
              "device_token": fcmToken
            });
        setState(() {
          isLoading = false;
        });
        UserModel userModel = UserModel.fromJson(response);
        if (userModel.success ?? false) {
          Get.find<AppController>().isGuest = false;
          SharedPreferencesHelper.login(user: userModel);
          Get.find<AppController>().user = userModel.data?.user ?? User();
          Get.offAll(const NavBar());
        } else {
          Get.snackbar(
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.redAccent,
              "error",
              response["message"]);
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
  }

  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Form(
      autovalidateMode: AutovalidateMode.onUserInteraction,
      key: formKey,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text('Login',
              style: Theme.of(context).primaryTextTheme.displayLarge?.copyWith(
                  color:
                      Get.isDarkMode ? Themes.white : Themes.lightButtonColor,
                  fontSize: 30.sp)),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image.asset(
                  AppImages.logo,
                  width: 200,
                ),
                const SizedBox(height: 25),
                Text(
                  'Welcome Back!',
                  style: Theme.of(context).primaryTextTheme.displayLarge,
                ),
                SizedBox(height: 16.0.h),
                CustomTextField(
                  controller: phoneNumberController,
                  labelText: "Phone Number",
                  keyboardType: TextInputType.phone,
                  validators: [
                    RequiredValidator(),
                    PhoneNumValidator(length: 10)
                  ],
                ),
                SizedBox(height: 16.0.h),
                CustomTextField(
                  controller: passwordController,
                  isPassword: isPassword,
                  minLines: 1,
                  maxLines: 1,
                  labelText: "Password",
                  validators: [RequiredValidator(), NameValidator(length: 8)],
                ),
                const SizedBox(height: 30.0),
                // Login button
                (isLoading)
                    ? const CircularProgressIndicator()
                    : SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: _login,
                          child: const Text('login'),
                        ),
                      ),

                // Forgot password button
                Align(
                  alignment: Alignment.bottomRight,
                  child: TextButton(
                    onPressed: () => {Get.to(const AddNumber())},
                    // print('Forgot password pressed'),
                    child: const Text(
                      'Forgot Password ?',
                    ),
                  ),
                ),
                SizedBox(height: 0.12.sh),
                TextButton(
                  onPressed: () => (Get.to(const SignUpScreen())),
                  child: const Text(
                    'Don\'t have an account? Register',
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
