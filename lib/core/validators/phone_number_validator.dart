
import 'base_validator.dart';


class PhoneNumValidator extends BaseValidator {

  final int length;


  PhoneNumValidator({required this.length});

  @override
  String getValidateMessage() {
    return "phone Number Not Valid";
  }

  @override
  bool validateFunction(String value) {
    return value.length == length ? true : false;
  }

}