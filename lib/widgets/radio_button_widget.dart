import 'package:get/get.dart';
import 'package:graduation_project/modules/signup/sign_up_controller.dart';

class RadioButtonWidget {
  SignupController controller = Get.put(SignupController());

  // Widget buildRadioButton(int value) {
  //   return Row(
  //     children: [
  //       Radio(
  //         value: value,
  //         groupValue: controller.selectedGender.value,
  //         onChanged: (String? newValue) {
  //           controller.setSelectedGender(newValue!);
  //         },
  //       ),
  //       Text('$value'),
  //     ],
  //   );
  // }
}
