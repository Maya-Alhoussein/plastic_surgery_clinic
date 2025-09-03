//import 'package:curved_navigation_bar/curved_navigation_bar.dart';
// import 'package:ecomm/Modules/Categories/productsmodel.dart';
// import 'package:ecomm/Modules/NavBar/nav-controller.dart';
//
// import 'package:ecomm/Modules/Screens/add.dart';
// import 'package:ecomm/Modules/Screens/favoitre.dart';
// import 'package:ecomm/Modules/Screens/home.dart';
//
// import 'package:ecomm/Modules/Screens/profile.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:iconly/iconly.dart';
//
// import '../Categories/productsscreen.dart';
// class NavBar extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     Get.put(NavBarController());
//     return GetBuilder<NavBarController>(
//       builder: (controller) => Scaffold(
//         body: IndexedStack(
//           index: controller.tabindex,
//           children: [
//             Home(),
//             Categoryee(),
//             Notify(),
//             Favorite(),
//             Add(),
//           ],
//         ),
//         bottomNavigationBar: CurvedNavigationBar(
//           backgroundColor: Colors.transparent,
//           color: Color(0xFF662d91),
//           buttonBackgroundColor: Colors.white,
//           height: 70,
//           animationDuration: Duration(milliseconds: 200),
//           index: controller.tabindex,
//           onTap: controller.chagetabindex,
//           items: [
//             Icon(IconlyBold.home, size: 30, color: controller.tabindex == 0 ? Color(0xFF662d91) : Colors.grey),
//             Icon(IconlyBold.category, size: 30, color: controller.tabindex == 1 ? Color(0xFF662d91) : Colors.grey),
//             Icon(IconlyBold.plus, size: 30, color: controller.tabindex == 2 ? Color(0xFF662d91) : Colors.grey),
//             Icon(IconlyBold.notification, size: 30, color: controller.tabindex == 3 ? Color(0xFF662d91) : Colors.grey),
//             Icon(IconlyBold.profile, size: 30, color: controller.tabindex == 4 ? Color(0xFF662d91) : Colors.grey),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graduation_project/modules/Appointments/booking/book_appointment_view.dart';
import 'package:graduation_project/modules/Consultants/all_consultants/all_consultants_view.dart';
import 'package:graduation_project/modules/Profile/profile_view.dart';
import 'package:graduation_project/modules/home_page/home_view.dart';
import 'package:graduation_project/modules/treatments/treatments_list/treatments_view.dart';
import 'package:iconly/iconly.dart';

import '../../app_themes/themes_view.dart';

import 'landing_page_controller.dart';

class NavBar extends StatelessWidget {
  const NavBar({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(NavBarController());
    return GetBuilder<NavBarController>(
      builder: (controller) => Scaffold(
        body: Column(
          children: [
            Expanded(
              child: PageView(
                controller: controller.pageController,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _buildPage(const ConsultantsView()),
                  _buildPage(const BookingAppointment()),
                  _buildPage(const HomeView()),
                  _buildPage(const TreatmentsView()),
                  const ProfileScreen(),
                ],
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            if (MediaQuery.viewInsetsOf(context).bottom == 0)
              CurvedNavigationBar(
                backgroundColor: Colors.transparent,
                // خلفية شفافة
                color: Themes.lightButtonColor,
                buttonBackgroundColor: Colors.white,
                height: 70,
                animationDuration: const Duration(milliseconds: 200),
                index: controller.tabindex,
                onTap: controller.chagetabindex,
                items: [
                  _buildNavigationItem(
                    controller: controller,
                    icon: IconlyBold.activity,
                    isSelected: controller.tabindex == 0,
                    label: 'Consultants'.tr,
                  ),
                  _buildNavigationItem(
                    controller: controller,
                    icon: IconlyBold.calendar,
                    isSelected: controller.tabindex == 1,
                    label: 'Appointment'.tr,
                  ),
                  _buildNavigationItem(
                    controller: controller,
                    icon: IconlyBold.home,
                    isSelected: controller.tabindex == 2,
                    label: 'Home'.tr,
                  ),
                  _buildNavigationItem(
                    controller: controller,
                    icon: Icons.medical_information,
                    isSelected: controller.tabindex == 3,
                    label: 'Treatment'.tr,
                  ),
                  _buildNavigationItem(
                    controller: controller,
                    icon: Icons.person,
                    isSelected: controller.tabindex == 4,
                    label: 'Profile'.tr,
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(Widget page) {
    return Container(
      color: Colors.transparent, // خلفية شفافة لكل شاشة
      child: page,
    );
  }

  Widget _buildNavigationItem({
    required NavBarController controller,
    required IconData icon,
    required bool isSelected,
    required String label,
  }) {
    return ScaleTransition(
      scale: isSelected
          ? Tween<double>(begin: 0.8, end: 1.0).animate(
              CurvedAnimation(
                parent: controller.animationController,
                curve: Curves.slowMiddle,
              ),
            )
          : const AlwaysStoppedAnimation<double>(1.0),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: isSelected
            ? Column(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    height: 35, // تعيين حجم أكبر للأيقونة المحددة
                    width: 35, // تعيين حجم أكبر للأيقونة المحددة
                    child: Icon(
                      icon,
                      size: 30,
                      color: Themes.lightThemeColor,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 10,
                      color: Themes.lightThemeColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              )
            : Icon(
                icon,
                size: 30,
                color: Colors.blueGrey.shade100,
              ),
      ),
    );
  }
}
