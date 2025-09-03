import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_controller.dart';
import 'package:graduation_project/modules/Budget/budget-screen.dart';
import 'package:graduation_project/modules/Budget/budget_controller.dart';
import 'package:graduation_project/modules/Consultants/consultant-screen.dart';
import 'package:graduation_project/modules/Profile/edit_profile/edit_profile_view.dart';
import 'package:graduation_project/modules/Profile/profile_controller.dart';
import 'package:graduation_project/modules/about_us/about_us_view.dart';
import 'package:graduation_project/modules/appointments_view/getx/appointments_binding.dart';
import 'package:graduation_project/modules/appointments_view/view/appointment_view.dart';
import 'package:iconly/iconly.dart';

import '../../app_themes/themes_view.dart';

class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.lazyPut(() => ProfileController());
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () {
              if (Get.isDarkMode) {
                controller.themesController.changeThemeMode(ThemeMode.light);
                controller.themesController.saveTheme(false);
              } else {
                controller.themesController.changeThemeMode(ThemeMode.dark);
                controller.themesController.saveTheme(true);
              }
            },
            icon: Icon(Get.isDarkMode ? Icons.dark_mode : Icons.light_mode),
            color: Colors.white,
          )
        ],
        title: Text(
          "Profile".tr,
          textAlign: TextAlign.center,
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async => controller.getProfile(),
        child: ListView(
          children: [
            const SizedBox(height: 20),
            Column(
              children: [
                Stack(
                  children: [
                    Obx(
                      () => Container(
                        width: 100,
                        height: 100,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(50),
                          child: CachedNetworkImage(
                            imageUrl: Get.find<AppController>().user.image ??
                                'https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_640.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                Obx(
                  () => Text(
                    controller.appController.user.fullName ?? '',
                    style: TextStyle(
                      fontSize: 20.sp,
                      color: Themes.lightButtonColor,
                      fontWeight: FontWeight.bold,
                      fontFamily: "Anta",
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 20.h,
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (BuildContext context, int index) {
                switch (index) {
                  // case 0:
                  //   return SwitchListTile(
                  //     value: SettingsController.isEn,
                  //     onChanged: (v) {
                  //       controller.settingController.changeLanguage();
                  //     },
                  //     activeColor: Themes.lightThemeColor,
                  //     title: Text(
                  //       'English'.tr,
                  //       style: TextStyle(color: Themes.lightThemeColor),
                  //     ),
                  //     secondary: const Icon(Icons.translate),
                  //   );
                  case 1:
                    return ListTile(
                      onTap: () => Get.to(const EditProfileView()),
                      title: Text(
                        "Edit Profile".tr,
                        style: TextStyle(color: Themes.lightThemeColor),
                      ),
                      trailing: Icon(
                        Icons.arrow_forward,
                        size: 25.sp,
                      ),
                      leading: const Icon(
                        IconlyBold.profile,
                      ),
                    );
                  case 2:
                    return ListTile(
                      title: Text(
                        "Appointments".tr,
                        style: TextStyle(color: Themes.lightThemeColor),
                      ),
                      onTap: () => Get.to(
                        const AppointmentView(),
                        binding: AppointmentsBinding(),
                      ),
                      trailing: Icon(
                        Icons.arrow_forward,
                        size: 25.sp,
                      ),
                      leading: const Icon(
                        IconlyBold.calendar,
                      ),
                    );
                  case 3:
                    return ListTile(
                      title: Text(
                        "Consultants".tr,
                        style: TextStyle(color: Themes.lightThemeColor),
                      ),
                      onTap: () => Get.to(const ConsultantsScreen()),
                      trailing: Icon(
                        Icons.arrow_forward,
                        size: 25.sp,
                      ),
                      leading: const Icon(
                        IconlyBold.activity,
                      ),
                    );
                  case 4:
                    return ListTile(
                      title: Text(
                        "Wallet".tr,
                        style: TextStyle(color: Themes.lightThemeColor),
                      ),
                      onTap: () => Get.to(
                        const BudgetScreen(),
                        binding: BudgetBinding(),
                      ),
                      trailing: Icon(
                        Icons.arrow_forward,
                        size: 25.sp,
                      ),
                      leading: const Icon(
                        IconlyBold.wallet,
                      ),
                    );
                  // case 4:
                  //   return ListTile(
                  //     title: Text(
                  //       "Complaint".tr,
                  //       style: TextStyle(color: Themes.lightThemeColor),
                  //     ),
                  //     onTap: () {
                  //       Get.to(const ComplaintScreen());
                  //     },
                  //     trailing: Icon(
                  //       Icons.arrow_forward,
                  //       size: 25.sp,
                  //     ),
                  //     leading: const Icon(
                  //       Icons.help_outline,
                  //     ),
                  //   );
                  // case 5:
                  //   return ListTile(
                  //     title: Text(
                  //       "Help and support".tr,
                  //       style: TextStyle(color: Themes.lightThemeColor),
                  //     ),
                  //     onTap: () {},
                  //     trailing: DropdownButton<String>(
                  //       underline: Container(), // Remove default underline
                  //       items: menuItems
                  //           .map((menuItem) => DropdownMenuItem<String>(
                  //                 value: menuItem.routeName,
                  //                 child: Text(menuItem.title),
                  //               ))
                  //           .toList(),
                  //       onChanged: (value) {
                  //         if (value != null) {
                  //           Get.toNamed(value); // Navigate using GetX
                  //         }
                  //       },
                  //     ),
                  //     leading: const Icon(
                  //       Icons.settings,
                  //     ),
                  //   );

                  case 6:
                    return ListTile(
                      title: Text(
                        "About Us".tr,
                        style: TextStyle(color: Themes.lightThemeColor),
                      ),
                      onTap: () => Get.to(const AboutUsView()),
                      trailing: Icon(
                        Icons.arrow_forward,
                        size: 25.sp,
                      ),
                      leading: const Icon(
                        Icons.info,
                      ),
                    );
                  // case 6:
                  //   return ListTile(
                  //     title: Text(
                  //       "budget".tr,
                  //       style: TextStyle(color: Themes.lightThemeColor),
                  //     ),
                  //     trailing: IconButton(
                  //       icon: Icon(
                  //         Icons.arrow_forward,
                  //         size: 25,
                  //         color: Themes.lightButtonColor,
                  //       ),
                  //       onPressed: () {},
                  //     ),
                  //     leading: Icon(
                  //       Icons.settings,
                  //       color: Themes.lightButtonColor,
                  //     ),
                  //   );
                  case 7:
                    return ListTile(
                      trailing: Icon(
                        Icons.arrow_forward,
                        size: 25.sp,
                      ),
                      onTap: () => controller.logOut(),
                      title: Text(
                        'Log out'.tr,
                        style: TextStyle(color: Themes.lightThemeColor),
                      ),
                      leading: const Icon(
                        Icons.logout,
                      ),
                    );
                  default:
                    return const SizedBox.shrink();
                }
              },
              itemCount: 8,
            ),
          ],
        ),
      ),
    );
  }
}
