

import '../constants/app_string.dart';
import 'base_validator.dart';
// import 'package:easy_localization/easy_localization.dart';
class EmailValidator extends BaseValidator {
  @override
  String getValidateMessage() {
    return AppStrings.emailNotValid;
  }

  @override
  bool validateFunction(String value) {
    final regex = RegExp(
        r"^[a-zA-Z\d.a-zA-Z\d.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z\d]+\.[a-zA-Z]+");
    return regex.hasMatch(value);
  }
}
