import 'package:get/get.dart';
import 'package:graduation_project/core/datasourse/local/local_cash_keys.dart';
import 'package:graduation_project/core/datasourse/local/shared_prefrences_helper.dart';
import 'package:graduation_project/models/auth/user_model.dart';
import 'package:permission_handler/permission_handler.dart';

class AppController extends GetxController {
  final RxBool _isGuest = true.obs;
  final Rx<User> _user = User().obs;

  User get user => _user.value;

  bool get isGuest => _isGuest.value;

  set user(User value) => _user.value = value;

  set isGuest(value) => _isGuest.value = value;

  getUserFromLocalStorage() {
    user = SharedPreferencesHelper.getUser();
  }

  getTokenFromLocal() {
    isGuest = SharedPreferencesHelper.getData(key: PrefKeys.token) == null;
  }

  @override
  void onInit() {
    getUserFromLocalStorage();
    getTokenFromLocal();
    super.onInit();
  }
}

bool isGuest() {
  return Get.find<AppController>().isGuest;
}

Future<bool> requestStoragePermission() async {
  final storage = await Permission.storage.request();
  final externalStorage = await Permission.manageExternalStorage.request();

  return storage.isGranted || externalStorage.isGranted;
}

Future<bool> requestPhotoPermission() async {
  final photo = await Permission.photos.request();
  return photo.isGranted;
}

Future<bool> requestCameraPermission() async {
  final camera = await Permission.camera.request();
  return camera.isGranted;
}
