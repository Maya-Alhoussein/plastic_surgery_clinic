import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_controller.dart';
import 'package:graduation_project/app_themes/themes_controller.dart';
import 'package:graduation_project/core/datasourse/local/shared_prefrences_helper.dart';
import 'package:graduation_project/core/datasourse/remote/end_points.dart';
import 'package:graduation_project/core/datasourse/remote/requests_helper.dart';
import 'package:graduation_project/core/enums/enums.dart';
import 'package:graduation_project/models/profile_model.dart';
import 'package:graduation_project/modules/SettingsFolder/Settings.dart';
import 'package:graduation_project/modules/login/login_screen.dart';
import 'package:image_picker/image_picker.dart';

import '../../app_themes/themes_view.dart';

class ProfileController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late AnimationController animationController;
  late File? imageFile;
  final themesController = Get.put(ThemesController());
  final SettingsController settingController = Get.put(SettingsController());
  final appController = Get.find<AppController>();
  bool showContactIcons = false;

// Initialize imageFile with null

  Future<File?> pickImage() async {
    if (await requestPhotoPermission() || await requestStoragePermission()) {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        imageFile = File(pickedFile.path);
        update(); // Update the UI to reflect the selected image
      } else {
        if (kDebugMode) {
          print('No image selected.');
        }
      }
    }
    return null;
  }

  Future<bool> logOut() async {
    try {
      Get.dialog(
          const PopScope(
            canPop: false,
            child: Center(
              child: CircularProgressIndicator(),
            ),
          ),
          barrierDismissible: false);
      await RequestsHelper.sendRequest(
        type: RequestType.post,
        url: Urls.logout,
        withAuthentication: true,
      );
      SharedPreferencesHelper.logout();
      Get.back();
      Get.snackbar("Good bye", "Logged out successfully",
          backgroundColor: Themes.lightThemeColor.withOpacity(0.5),
          colorText: Themes.white);
      Get.offAll(const LoginView());
      appController.isGuest = true;
      return true;
    } catch (e) {
      Get.back();
      return false;
    }
  }

  getProfile() async {
    try {
      var response = await RequestsHelper.sendRequest(
        type: RequestType.get,
        withAuthentication: true,
        url: Urls.getProfile,
        queryParameter: {"type": "general"},
      );

      Profile profileModel = Profile.fromJson(response);
      appController.user = profileModel.data.toDomain();
    } catch (e) {
      if (e is CustomErrorException) {
        Get.snackbar(
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
          "error",
          e.message,
        );
      } else {
        print(e.toString());
      }
    }
  }

  @override
  void onInit() async {
    super.onInit();

    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    await getProfile();
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }
}
