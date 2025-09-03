import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_controller.dart';
import 'package:graduation_project/app_themes/themes_controller.dart';
import 'package:graduation_project/app_themes/themes_view.dart';
import 'package:graduation_project/core/constants/bloc_observer/bloc_observer.dart';
import 'package:graduation_project/core/datasourse/local/shared_prefrences_helper.dart';
import 'package:graduation_project/modules/splash_page/splash_view.dart';

import 'core/constants/app_colors.dart';
import 'core/service/firebase_notifiction.dart';

void main() async {
  Bloc.observer = MyBlocObserver();
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseService.init();
  await ScreenUtil.ensureScreenSize();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      systemNavigationBarColor: AppColors.secondary));

  await SharedPreferencesHelper.init();

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final themesController = Get.put(ThemesController());

  final themeController = Get.find<ThemesController>();

  @override
  void initState() {
    Get.put(AppController(), permanent: true);
    super.initState();
  }

  // This widgets is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return GetMaterialApp(
          title: 'Patient',
          debugShowCheckedModeBanner: false,
          darkTheme: Themes.darkTheme,
          theme: Themes.lightTheme,
          themeMode: themeController.themes,
          home: const SplashView(),
        );
      },
    );
  }
}
