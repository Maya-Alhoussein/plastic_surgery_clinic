import 'dart:io';
import 'package:get/get.dart';
import 'package:graduation_project/app_controller.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';

class AllConsultantsController extends GetxController {
  RxBool isLiked = false.obs; // Observable boolean for like state
  RxInt likeCount = 0.obs; // Observable integer for like count

  void toggleLike() {
    isLiked.value = !isLiked.value;
    if (isLiked.value) {
      likeCount.value++;
    } else {
      likeCount.value--;
    }
  }

  late int myProfIndex;
  late PageController pageController;
  late AnimationController animationController;
  late File? imageFile;

// Initialize imageFile with null

  Future<File?> pickImage() async {
    if (await requestStoragePermission() || await requestPhotoPermission()) {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        imageFile = File(pickedFile.path);
        update(); // Update the UI to reflect the selected image
      } else {
        print('No image selected.');
      }
    }
    return null;
  }

  @override
  void dispose() {
    pageController.dispose();
    animationController.dispose();
    super.dispose();
  }
}
