//
// import '../translations/translations_keys.dart';
// import 'base_validator.dart';
// import 'package:easy_localization/easy_localization.dart';
//
// class PasswordValidator extends BaseValidator {
//   final int minLength;
//
//   PasswordValidator({required this.minLength});
//
//   @override
//   String getValidateMessage() {
//     return passwordNotValidKey.tr();
//   }
//
//   @override
//   bool validateFunction(String value) {
//     String  pattern = r'^(?=.*[A-Z])(?=.*?[0-9])';
//     RegExp regExp = RegExp(pattern);
//     return value.length >= minLength&&regExp.hasMatch(value) ? true : false;
//   }
// }
