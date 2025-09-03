

// import 'package:easy_localization/easy_localization.dart';
import 'package:graduation_project/core/constants/app_string.dart';

import 'base_validator.dart';
class RequiredValidator extends BaseValidator {
  @override
  String getValidateMessage() {
    return AppStrings.requiredField;
  }

  @override
  bool validateFunction(String value) {
    return value.isNotEmpty;
  }

}