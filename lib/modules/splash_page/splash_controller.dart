import 'package:get/get.dart';
import 'package:graduation_project/app_themes/themes_view.dart';
import 'package:graduation_project/core/datasourse/local/local_cash_keys.dart';
import 'package:graduation_project/core/datasourse/local/shared_prefrences_helper.dart';
import 'package:graduation_project/modules/landing_page/landing_page.dart';
import 'package:graduation_project/modules/login/login_screen.dart';
import 'package:graduation_project/modules/on_boarding/on_boarding_page.dart';

class SplashController extends GetxController {
  Duration splashDelay = const Duration(seconds: 2);

  Future<void> doDelays() async {
    await Future.delayed(splashDelay);

    if (SharedPreferencesHelper.getData(key: PrefKeys.token) != null) {
      Get.snackbar("Welcome", "welcome Back",
          backgroundColor: Themes.lightThemeColor.withOpacity(0.5),
          colorText: Themes.white);
      Get.offAll(const NavBar());
    } else {
      if (!SharedPreferencesHelper.getOnBoarding()) {
        Get.offAll(OnBoardingPage());
      } else {
        Get.snackbar("Welcome", "Login first please",
            backgroundColor: Themes.lightThemeColor.withOpacity(0.5),
            colorText: Themes.white);
        Get.offAll(const LoginView());
      }
    }
  }

  initApp() async {
    await doDelays();
  }


  @override
  void onReady() {
    initApp();
    super.onReady();
  }

}
