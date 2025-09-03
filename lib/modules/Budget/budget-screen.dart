import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_themes/themes_view.dart';
import 'package:graduation_project/core/constants/app_colors.dart';
import 'package:graduation_project/models/budget_model.dart';
import 'package:graduation_project/modules/Budget/budget-pages/deleted_payment.dart';
import 'package:graduation_project/modules/Budget/budget-pages/done_payment.dart';
import 'package:graduation_project/modules/Budget/budget-pages/pending_payment.dart';
import 'package:graduation_project/modules/Budget/budget_controller.dart';
import 'package:graduation_project/modules/appointments_view/getx/appointment_details_controller.dart';
import 'package:graduation_project/modules/appointments_view/widgets/appointments_details_page.dart';
import 'package:intl/intl.dart';

class BudgetScreen extends GetView<BudgetController> {
  const BudgetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SizedBox(
              width: double.infinity,
              height: screenHeight * 0.20,
              child: Padding(
                padding: const EdgeInsets.only(top: 0.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 1.0),
                          child: IconButton(
                            onPressed: () {
                              Get.back();
                            },
                            icon: const Icon(
                              Icons.arrow_back,
                            ),
                          ),
                        ),
                        Text(
                          'Hello, ${controller.appController.user.fullName}',
                          style: TextStyle(
                              fontSize: 20.sp, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    Container(
                      width: 60,
                      height: 60,
                      margin: const EdgeInsetsDirectional.only(end: 16),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(50),
                        child: CachedNetworkImage(
                          imageUrl: controller.appController.user.image ?? '',
                          fit: BoxFit.cover,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: screenHeight * 0.15,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                color: Get.isDarkMode ? Themes.black : Themes.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  Container(
                    height: 70.h,
                    width: screenWidth * 0.8,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Get.isDarkMode
                              ? Themes.lightThemeColor.withOpacity(0.8)
                              : Themes.lightThemeColor.withOpacity(0.1),
                          Get.isDarkMode
                              ? Themes.lightThemeColor.withOpacity(0.5)
                              : Themes.lightThemeColor.withOpacity(0.5),
                        ],
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Your Current budget",
                          style: TextStyle(
                              color: Themes.lightButtonColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 20.sp),
                        ),
                        Text(
                          "${controller.appController.user.userable?.wallet ?? 0} sp",
                          style: TextStyle(
                              color: Themes.black.withOpacity(0.5),
                              fontWeight: FontWeight.bold,
                              fontSize: 20),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  SizedBox(
                    width: double.infinity,
                    height: 50, // Adjust the height here
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: const BouncingScrollPhysics(),
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (BuildContext context, int index) {
                        return Obx(
                          () => InkWell(
                            onTap: () {
                              controller.changeMyProfIndex(index);
                            },
                            child: Container(
                              width: 100,
                              height: 50,
                              margin: const EdgeInsetsDirectional.symmetric(
                                  horizontal: 10),
                              decoration: BoxDecoration(
                                color: controller.myProfIndex == index
                                    ? Themes.lightThemeColor
                                    : Get.isDarkMode
                                        ? Themes.black
                                        : Themes.white,
                                borderRadius: BorderRadius.circular(30),
                                border: Border.all(
                                  width: controller.myProfIndex == index
                                      ? 3.0
                                      : 1.0,
                                  color: controller.myProfIndex == index
                                      ? Themes.lightThemeColor
                                      : Colors.grey.withOpacity(0.1),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.withOpacity(0.1),
                                    spreadRadius: 2,
                                    blurRadius: 7,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      controller.budgets[index]["icon"],
                                      color: controller.myProfIndex == index
                                          ? Themes.lightButtonColor
                                          : Get.isDarkMode
                                              ? Themes.white
                                              : Themes.lightButtonColor,
                                    ),
                                    const SizedBox(width: 5),
                                    // Add some space between icon and text
                                    Text(
                                      controller.budgets[index]["name"],
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: controller.myProfIndex == index
                                            ? Themes.lightButtonColor
                                            : Get.isDarkMode
                                                ? Themes.white
                                                : Themes.lightButtonColor,
                                        fontWeight:
                                            controller.myProfIndex == index
                                                ? FontWeight.bold
                                                : FontWeight.bold,
                                        fontSize:
                                            controller.myProfIndex == index
                                                ? 17
                                                : 15,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                      itemCount: controller.budgets.length,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Obx(
                    () => Expanded(
                      child: controller.loading
                          ? const Center(child: CircularProgressIndicator())
                          : PageView(
                              controller: controller.pageController,
                              onPageChanged: (index) {
                                controller.changeMyProfIndex(index);
                              },
                              children: const [
                                DonePaymentsScreen(),
                                PendingPaymentsScreen(),
                                DeletedPaymentScreen()
                              ],
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BudgetItem extends StatelessWidget {
  final BudgetDataModel model;

  const BudgetItem({required this.model, super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Get.to(
        () => const AppointmentsDetailsPage(),
        binding: AppointmentDetailsBinding(),
        arguments: model.reservation?.id ?? 0,
      ),
      child: ListTile(
        leading: Icon(
          Icons.paypal_rounded,
          color: AppColors.primary,
          size: 30.sp,
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "${model.reservation?.treatment?.type ?? ''} ${model.reservation?.treatment?.name ?? ''}",
              style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
            ),
            Text(
              '#${model.reservation?.number ?? ''}',
              style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 15,
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
        subtitle: Text(
          DateFormat('yyyy-MM-dd').format(
              DateTime.parse(model.updatedAt ?? DateTime.now().toString())),
          style: TextStyle(fontSize: 12.sp, color: Colors.grey),
        ),
        trailing: SizedBox(
          width: 90.w, // Adjust the width as needed
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                model.amount!.toStringAsFixed(0),
                style: const TextStyle(
                  color: AppColors.secondary,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
              // Add some spacing between price and rating stars
            ],
          ),
        ),
      ),
    );
  }
}
