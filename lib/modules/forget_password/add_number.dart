import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:graduation_project/core/datasourse/remote/end_points.dart';
import 'package:graduation_project/core/datasourse/remote/requests_helper.dart';
import 'package:graduation_project/core/enums/enums.dart';
import 'package:graduation_project/core/utils/widgets/custom_textfield.dart';
import 'package:graduation_project/core/validators/phone_number_validator.dart';
import 'package:graduation_project/modules/verify_account/verify_account.dart';
import 'package:graduation_project/modules/verify_account/verify_account_controller.dart';

import '../../app_themes/themes_view.dart';

class AddNumber extends StatefulWidget {
  const AddNumber({super.key});

  @override
  State<AddNumber> createState() => _AddNumberState();
}

class _AddNumberState extends State<AddNumber> {
  bool isLoading = false;

  _sendCode() async {
    if (formKey.currentState!.validate()) {
      setState(() {
        isLoading = true;
      });
      try {
        var response = await RequestsHelper.sendRequest(
            type: RequestType.post,
            withAuthentication: true,
            url: Urls.sendCode,
            data: {"phone": phoneNumberController.text});
        if (response["message"] == "success") {
          Get.snackbar("success", response["message"]);

          Get.to(
            const VerifyAccount(),
            binding: VerifyAccountBinding(),
            arguments: {
              'phone': phoneNumberController.text,
              'isRegister': false,
            },
          );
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
      }

      setState(() {
        isLoading = false;
      });
    }
  }

  TextEditingController phoneNumberController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              children: [
                Text('Forgot Your password ?',
                    style: Theme.of(context)
                        .primaryTextTheme
                        .displayLarge
                        ?.copyWith(
                            color: Get.isDarkMode
                                ? Themes.white
                                : Themes.lightButtonColor,
                            fontSize: 30.sp)),
                Text('add your number and we will send you a verification code',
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
                  controller: phoneNumberController,
                  keyboardType: TextInputType.number,
                  labelText: 'Phone Number',
                  hintText: "09********",
                  validators: [PhoneNumValidator(length: 10)],
                ),
                SizedBox(height: 50.h),
                isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : ElevatedButton(
                        onPressed: _sendCode,
                        child: const Text('Next'),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
