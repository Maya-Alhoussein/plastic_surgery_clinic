// import 'package:flutter/material.dart';
//
// import '../translations/translations_keys.dart';
// import 'base_validator.dart';
// import 'package:easy_localization/easy_localization.dart';
//
// class EqualValidator extends BaseValidator {
//   final GlobalKey<FormState> formFieldKey;
//
//   TextEditingController? confirmPassword;
//
//   EqualValidator({required this.formFieldKey, this.confirmPassword});
//
//   @override
//   String getValidateMessage() {
//     return passwordNotMatchKey.tr();
//   }
//
//   @override
//   bool validateFunction(String value) {
//     if (confirmPassword!.text.isNotEmpty) {
//       formFieldKey.currentState!.validate();
//     }
//
//     return true;
//   }
// }
