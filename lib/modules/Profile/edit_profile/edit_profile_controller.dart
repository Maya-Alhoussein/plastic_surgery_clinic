import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide FormData, MultipartFile;
import 'package:graduation_project/app_controller.dart';
import 'package:graduation_project/core/datasourse/local/shared_prefrences_helper.dart';
import 'package:graduation_project/core/datasourse/remote/end_points.dart';
import 'package:graduation_project/core/datasourse/remote/requests_helper.dart';
import 'package:graduation_project/core/enums/enums.dart';
import 'package:graduation_project/models/auth/medical_goals_model.dart';
import 'package:graduation_project/modules/home_page/home_controller.dart';
import 'package:image_picker/image_picker.dart';

import '../../../models/profile_model.dart';

class EditProfileController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final appController = Get.find<AppController>();
  final RxString _imagePath = ''.obs;
  final RxString _gender = ''.obs;
  final RxBool _isLoading = false.obs;
  final RxBool _isLoadingGoals = false.obs;
  Data posts = Data();
  List<MedicalGoalsDataModel> data = [];
  MedicalGoalsModel model = MedicalGoalsModel();
  final RxList<int> _goalsIds = <int>[].obs;

  bool get isLoading => _isLoading.value;

  bool get isLoadingGoals => _isLoadingGoals.value;

  String get imagePath => _imagePath.value;

  String get gender => _gender.value;

  List<int> get goalsIds => _goalsIds;

  set isLoading(value) => _isLoading.value = value;

  set imagePath(value) => _imagePath.value = value;

  set gender(value) => _gender.value = value;

  set isLoadingGoals(value) => _isLoadingGoals.value = value;

  set goalsIds(List<int> value) => _goalsIds.value = value;

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final birthdayController = TextEditingController();
  final nationalNumberController = TextEditingController();

  updateProfile() async {
    if (formKey.currentState!.validate()) {
      final map = <String, dynamic>{
        'first_name': firstNameController.text,
        'last_name': lastNameController.text,
        'gender': gender,
        'birth_date': birthdayController.text,
        // 'national_number': nationalNumberController.text,
        '_method': 'PUT',
        if (imagePath.isNotEmpty)
          'image': await MultipartFile.fromFile(imagePath),
      };

      if (goalsIds.isNotEmpty) {
        for (int i = 0; i < goalsIds.length; i++) {
          map.addAll({
            'goals[$i]': goalsIds[i],
          });
        }
      }

      final FormData formData = FormData.fromMap(map);

      isLoading = true;
      try {
        var response = await RequestsHelper.sendRequest(
          type: RequestType.post,
          withAuthentication: true,
          url: Urls.getProfile,
          data: formData,
        );

        Profile profileModel = Profile.fromJson(response);
        posts = profileModel.data!;
        appController.user = posts.toDomain();
        SharedPreferencesHelper.setUser(appController.user);
        Get.back();
        isLoading = false;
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

        isLoading = false;
      }
    }
  }

  Future getImage() async {
    Get.bottomSheet(
      AppPickImageBottomSheet(
        onTapGallery: () async {
          if (await requestStoragePermission() ||
              await requestPhotoPermission()) {
            final ImagePicker picker = ImagePicker();
            final image = await picker.pickImage(source: ImageSource.gallery);
            if (image != null) {
              imagePath = image.path.toString();
            }
          }
        },
        onTapCamera: () async {
          if (await requestCameraPermission()) {
            final ImagePicker picker = ImagePicker();
            final image = await picker.pickImage(source: ImageSource.camera);
            if (image != null) {
              imagePath = image.path.toString();
            }
          }
        },
      ),
    );
  }

  getMedicalGoals() async {
    try {
      isLoadingGoals = true;
      final response = await RequestsHelper.sendRequest(
        type: RequestType.get,
        url: Urls.getGoals,
      );
      model = MedicalGoalsModel.fromJson(response);
      data = model.data ?? [];
    } catch (e) {
      if (e is CustomErrorException) {
        Get.snackbar(
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.redAccent,
            "error",
            e.message);
      } else {
        print(e.toString());
      }
    } finally {
      isLoadingGoals = false;
    }
  }

  onChangeGoalsValue(bool value, int index) {
    if (!goalsIds.contains(data[index].id)) {
      goalsIds.add(data[index].id ?? 0);
    } else {
      goalsIds.remove(data[index].id);
    }
    print(goalsIds);
    _goalsIds.refresh();
  }

  @override
  void onInit() async {
    await getMedicalGoals();
    firstNameController.text = appController.user.firstName ?? '';
    lastNameController.text = appController.user.lastName ?? '';
    gender = appController.user.gender ?? '';
    birthdayController.text = appController.user.userable?.birthDate ?? '';
    nationalNumberController.text =
        appController.user.userable?.nationalNumber ?? '';
    appController.user.userable?.goals?.forEach((element) {
      goalsIds.add(element.id ?? 0);
    });
    super.onInit();
  }
}
