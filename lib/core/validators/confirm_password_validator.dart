import 'package:flutter/cupertino.dart';
import 'package:graduation_project/core/constants/app_string.dart';
import 'base_validator.dart';
// import 'package:easy_localization/easy_localization.dart';

class ConfirmPasswordValidator extends BaseValidator {
  TextEditingController? password;
  ConfirmPasswordValidator({this.password});

  @override
  String getValidateMessage() {
    return AppStrings.passwordNotMatch;
  }

  @override
  bool validateFunction(String value) {
    return value == password!.text ? true : false;
  }
}
