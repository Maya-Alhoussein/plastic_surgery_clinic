
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_controller.dart';
import 'package:graduation_project/providers/auth_provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';


class SignupController extends GetxController {
  RxString imagePath = ''.obs;
  var selectedGender = "".obs;
  final Rx<DateTime> selectedDate = DateTime
      .now()
      .obs;
  RxBool isPasswordVisible = false.obs;
  final GlobalKey<FormState> signupFormKey = GlobalKey<FormState>();
  late TextEditingController firstNameController,
      lastNameController,
      passwordController,
      confirmPasswordController,
      phoneController,
      genderController,
      reportsController;
  var phone = '0968468082';
  var password = 'mayamaya';
  bool isLoading = false;
  late AuthProvider authProvider;
  bool isValidationEnabled = false;

  final Future<SharedPreferences> _prefs = SharedPreferences.getInstance();

  enableValidation() {
    isValidationEnabled = true;
    update();
  }

  //image picker
  Future getImage() async {
    if(await requestStoragePermission() || await requestPhotoPermission()) {
      final ImagePicker picker = ImagePicker();
      final image = await picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        imagePath.value = image.path.toString();
      }
    }
  }

  //gender
  void setGender(value) {
    print(value);
    selectedGender.value = value;
    update();
  }

  //password
  void togglePasswordVisibility() {
    isPasswordVisible.value = isPasswordVisible.value;
  }

  // Date of birth

  void pickDate(BuildContext context) async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate.value,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (pickedDate != null) {
      selectedDate.value = pickedDate;
    }
  }
}

