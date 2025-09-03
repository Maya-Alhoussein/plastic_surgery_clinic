import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart' hide FormData, MultipartFile;
import 'package:graduation_project/app_controller.dart';
import 'package:graduation_project/core/constants/app_colors.dart';
import 'package:graduation_project/models/data_mining_model.dart';
import 'package:graduation_project/models/posts_model.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/datasourse/remote/end_points.dart';
import '../../../../core/datasourse/remote/requests_helper.dart';
import '../../../../core/enums/enums.dart';
import '../../../models/sliders_model.dart';

class HomeController extends GetxController {
  final Rx<DataMiningModel> _dataMiningModel = DataMiningModel().obs;
  final RxBool _isLoading = false.obs;
  final RxList<Data> _sliders = <Data>[].obs;
  RxList<Map<String, dynamic>> stories = <Map<String, dynamic>>[].obs;
  final RxInt _notificationCount = 0.obs;
  final RxList<PostData> _posts = <PostData>[].obs;
  final RxString image = ''.obs;
  Uint8List aiImageData = Uint8List.fromList([]);
  RxBool loadingAi = false.obs;

  int get notificationCount => _notificationCount.value;

  bool get isLoading => _isLoading.value;

  List<Data> get sliders => _sliders;

  List<PostData> get posts => _posts;

  DataMiningModel get dataMiningModel => _dataMiningModel.value;

  set notificationCount(value) => _notificationCount.value = value;

  set isLoading(value) => _isLoading.value = value;

  set sliders(List<Data> value) => _sliders.value = value;

  set posts(List<PostData> value) => _posts.value = value;

  set dataMiningModel(DataMiningModel value) => _dataMiningModel.value = value;

  getNotificationCount() async {
    try {
      var response = await RequestsHelper.sendRequest(
        type: RequestType.get,
        withAuthentication: true,
        url: Urls.getNotificationCount,
      );

      response;
      notificationCount = response['data']['count_unread_notifications'] ?? 0;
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
    }
  }

  // getSliders() async {
  //     isLoading = true;
  //   try {
  //     var response = await RequestsHelper.sendRequest(
  //       type: RequestType.get,
  //       withAuthentication: true,
  //       url: Urls.getSlider,
  //     );
  //
  //     SlidersModel slidersModel = SlidersModel.fromJson(response);
  //       sliders = slidersModel.data ?? [];
  //       isLoading = false;
  //
  //     print(":::::::::::::::");
  //     print(sliders.length);
  //     print(":::::::::::::::");
  //   } catch (e) {
  //     if (e is CustomErrorException) {
  //       Get.snackbar(
  //           snackPosition: SnackPosition.BOTTOM,
  //           backgroundColor: Colors.redAccent,
  //           "error",
  //           e.message);
  //     } else {
  //       print(e.toString());
  //     }
  //
  //       isLoading = false;
  //   }
  // }

  getDataMining() async {
    try {
      var response = await RequestsHelper.sendRequest(
        type: RequestType.get,
        withAuthentication: true,
        url: Urls.recommendations,
      );

      dataMiningModel = DataMiningModel.fromJson(response);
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
    }
  }

  @override
  void onInit() {
    getHome();
    super.onInit();
  }

  getHome() {
    getSliders();
    getDataMining();
    fetchStories();
    getNotificationCount();
    getPosts();
  }

  // Fetch sliders
  getSliders() async {
    isLoading = true;
    try {
      var response = await RequestsHelper.sendRequest(
        type: RequestType.get,
        withAuthentication: true,
        url: Urls.getSlider,
      );

      SlidersModel slidersModel = SlidersModel.fromJson(response);
      sliders = slidersModel.data ?? [];
      isLoading = false;

      print(":::::::::::::::");
      print(sliders.length);
      print(":::::::::::::::");
    } catch (e) {
      if (e is CustomErrorException) {
        Get.snackbar(
          "error",
          e.message,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
        );
      } else {
        print(e.toString());
      }
      isLoading = false;
    }
  }

  // Fetch stories
  fetchStories() async {
    isLoading = true;
    try {
      var response = await RequestsHelper.sendRequest(
        type: RequestType.get,
        withAuthentication: true,
        url: Urls.getStories,
      );

      if (response['success'] == true) {
        stories.value =
            List<Map<String, dynamic>>.from(response['data']['stories']);
      }
    } catch (e) {
      if (e is CustomErrorException) {
        Get.snackbar(
          "error",
          e.message,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
        );
      } else {
        print(e.toString());
      }
    } finally {
      isLoading = false;
    }
  }

  getPosts() async {
    isLoading = true;
    try {
      var response = await RequestsHelper.sendRequest(
          type: RequestType.get,
          withAuthentication: true,
          url: Urls.getPosts,
          queryParameter: {"type": "general"});
      print(":::::::::::::::");
      print(response);
      print(":::::::::::::::");
      PostsModel postsModel = PostsModel.fromJson(response);
      posts = postsModel.data ?? [];
      isLoading = false;

      print(":::::::::::::::");
      // print(posts.length);
      print(":::::::::::::::");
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

      isLoading = false;
    }
  }

  // Like functionality
  RxBool isLiked = false.obs;
  RxInt likeCount = 0.obs;

  void toggleLike() {
    isLiked.value = !isLiked.value;
    if (isLiked.value) {
      likeCount.value++;
    } else {
      likeCount.value--;
    }
  }

  Future<bool> onTapLike(bool like, int id) async {
    try {
      RequestsHelper.sendRequest(
        type: RequestType.post,
        url: Urls.addLike(id),
        withAuthentication: true,
      );
      return !like;
    } catch (e) {
      if (e is CustomErrorException) {
        Get.snackbar(
          "error",
          e.message,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
        );
      } else {}
      return like;
    } finally {}
  }

  getImage() async {
    Get.bottomSheet(
      AppPickImageBottomSheet(
        onTapCamera: () async {
          if (await requestCameraPermission()) {
            final picker =
                await ImagePicker().pickImage(source: ImageSource.camera);
            if (picker != null) {
              image.value = picker.path;
            }
          }
        },
        onTapGallery: () async {
          if (await requestPhotoPermission() ||
              await requestStoragePermission()) {
            final picker =
                await ImagePicker().pickImage(source: ImageSource.gallery);
            if (picker != null) {
              image.value = picker.path;
            }
          }
        },
      ),
    );
  }

  aiImage() async {
    try {
      loadingAi.value = true;
      final response = await RequestsHelper.sendRequest(
        type: RequestType.post,
        url: Urls.getAiImage,
        withAuthentication: true,
        data: FormData.fromMap(
          {
            'image': await MultipartFile.fromFile(image.value),
          },
        ),
      );

      aiImageData = base64Decode(response['data']['image']);
      loadingAi.value = false;
      Get.dialog(const AiImagesDialog()).whenComplete(
        () {
          image.value = '';
        },
      );
    } catch (e) {
      loadingAi.value = false;
      if (e is CustomErrorException) {
        Get.snackbar(
          "error",
          e.message,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
        );
      }
    }
  }
}

class AiImagesDialog extends GetView<HomeController> {
  const AiImagesDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      surfaceTintColor: Colors.white,
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        width: MediaQuery.sizeOf(context).width * 0.93,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Before',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 10),
            Image.file(
              File(controller.image.value),
              height: 200,
              width: MediaQuery.sizeOf(context).width,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 20),
            const Text(
              'After',
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 10),
            Image.memory(
              controller.aiImageData,
              height: 200,
              width: MediaQuery.sizeOf(context).width,
              fit: BoxFit.cover,
            ),
          ],
        ),
      ),
    );
  }
}

class AppPickImageBottomSheet extends StatelessWidget {
  final void Function()? onTapCamera;
  final void Function()? onTapGallery;

  const AppPickImageBottomSheet(
      {this.onTapCamera, this.onTapGallery, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sw,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(30),
          topLeft: Radius.circular(30),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Pick From',
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          20.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  GestureDetector(
                    onTap: () => {Get.back(), onTapGallery!()},
                    child: Container(
                      width: 68,
                      height: 68,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: const Icon(
                        FontAwesomeIcons.image,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  5.verticalSpace,
                  const Text(
                    'Gallery',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  )
                ],
              ),
              Column(
                children: [
                  GestureDetector(
                    onTap: () => {Get.back(), onTapCamera!()},
                    child: Container(
                      width: 68,
                      height: 68,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: const Icon(
                        FontAwesomeIcons.cameraRetro,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  5.verticalSpace,
                  const Text(
                    'Camera',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  )
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
