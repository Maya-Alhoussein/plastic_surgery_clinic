

import 'base_validator.dart';
// import 'package:easy_localization/easy_localization.dart';

class NameValidator extends BaseValidator {
  final int length;
  NameValidator({required this.length});

  @override
  String getValidateMessage() {
    return "input must be than $length character";
    // return AppStrings.nameLengthNotValid.tr(args: [length.toString()]);
  }

  @override
  bool validateFunction(String value) {
    return value.length >= length ? true : false;
  }
}
