import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:graduation_project/app_themes/themes_view.dart';
import 'package:graduation_project/core/constants/app_colors.dart';
import 'package:graduation_project/core/constants/app_image.dart';
import 'package:graduation_project/models/reservations_model.dart';
import 'package:graduation_project/modules/appointments_view/getx/pays_controller.dart';
import 'package:graduation_project/modules/appointments_view/widgets/pay/pay_view.dart';
import 'package:intl/intl.dart';

import 'pay/payment_verification_code.dart';

class PaysDetailsView extends GetView<PaysController> {
  const PaysDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: () => Get.back(),
          child: const Icon(
            Icons.arrow_back_ios_new_outlined,
            color: AppColors.primary,
          ),
        ),
        title: const Text('Pays'),
        centerTitle: true,
      ),
      floatingActionButton: Obx(
        () => controller.pays.isEmpty
            ? const SizedBox()
            : GestureDetector(
                onTap: () => Get.to(() => const PayView()),
                child: Container(
                  width: 66,
                  height: 66,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.add,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
              ),
      ),
      body: Obx(
        () => controller.loadingGetPays
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : controller.pays.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'No Pays Found Add One ?',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        10.verticalSpace,
                        SizedBox(
                          width: 200,
                          child: ElevatedButton(
                            onPressed: () => Get.to(() => const PayView()),
                            child: const Text('Add Pay'),
                          ),
                        ),
                      ],
                    ),
                  )
                : RefreshIndicator(
                    onRefresh: () => controller.getPays(),
                    child: ListView(
                      padding: EdgeInsets.symmetric(
                          horizontal: 20.w, vertical: 20.h),
                      children: [
                        ...List.generate(
                          controller.pays.length,
                          (index) {
                            return PaysWidgetDetails(
                              model: controller.pays[index],
                              onTapCancel: () {
                                controller.payId =
                                    controller.pays[index].id ?? 0;
                                controller.cancelPay();
                              },
                              onTapComplete: () async {
                                controller.payId =
                                    controller.pays[index].id ?? 0;
                                controller.resendCode();
                                Get.to(const PaymentVerificationCode());
                              },
                            );
                          },
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 20.w, vertical: 20.h),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(
                                color: Get.isDarkMode
                                    ? Themes.darkThemeColor
                                    : Themes.lightThemeColor,
                                width: 2),
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  const Text(
                                    'Cost : ',
                                    style: TextStyle(
                                      color: AppColors.primary,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    '${controller.getCost()} sp',
                                    style: const TextStyle(
                                      color: AppColors.primary,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              10.verticalSpace,
                              Row(
                                children: [
                                  const Text(
                                    'Total Pays : ',
                                    style: TextStyle(
                                      color: AppColors.primary,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    '${controller.getTotalPays()} sp',
                                    style: const TextStyle(
                                      color: AppColors.primary,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              10.verticalSpace,
                              const Divider(
                                height: 0,
                              ),
                              10.verticalSpace,
                              Row(
                                children: [
                                  const Text(
                                    'Total : ',
                                    style: TextStyle(
                                      color: AppColors.primary,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    '${controller.paysResponse.data!.rest!.toStringAsFixed(2)} sp',
                                    style: const TextStyle(
                                      color: AppColors.primary,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
      ),
    );
  }
}

class PaysWidgetDetails extends StatelessWidget {
  final PaysModel model;
  final void Function()? onTapCancel;
  final void Function()? onTapComplete;

  const PaysWidgetDetails(
      {required this.model, this.onTapCancel, this.onTapComplete, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1.sw,
      margin: EdgeInsets.only(bottom: 20.h),
      decoration: BoxDecoration(
        color: Get.isDarkMode ? Colors.grey[700] : Colors.grey[200],
        borderRadius: BorderRadius.circular(30),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(
              width: 25,
              decoration: const BoxDecoration(
                borderRadius: BorderRadiusDirectional.only(
                  topStart: Radius.circular(30),
                  bottomStart: Radius.circular(30),
                ),
                color: AppColors.secondary,
              ),
            ),
            Flexible(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Image.asset(AppImages.date),
                        10.horizontalSpace,
                        Text(
                          DateFormat('dd/MM/yyyy').format(DateTime.parse(
                              model.createdAt ?? DateTime.now().toString())),
                        )
                      ],
                    ),
                    5.verticalSpace,
                    Row(
                      children: [
                        Image.asset(AppImages.time),
                        10.horizontalSpace,
                        Text(
                          DateFormat().add_jm().format(DateTime.parse(
                              model.createdAt ?? DateTime.now().toString())),
                        )
                      ],
                    ),
                    5.verticalSpace,
                    Row(
                      children: [
                        const Icon(
                          Icons.account_balance_wallet_outlined,
                          color: Color(0xFF0E3056),
                        ),
                        10.horizontalSpace,
                        Text(model.type ?? ''),
                      ],
                    ),
                    5.verticalSpace,
                    Row(
                      children: [
                        Image.asset(
                          AppImages.coins,
                          width: 24,
                          height: 24,
                        ),
                        10.horizontalSpace,
                        Text(model.amount?.toStringAsFixed(2) ?? ''),
                      ],
                    ),
                    5.verticalSpace,
                    Flexible(
                      child: Row(
                        children: [
                          Image.asset(AppImages.status),
                          10.horizontalSpace,
                          Text(model.status ?? ''),
                          const Spacer(),
                          if (model.status == 'Pending') ...[
                            InkWell(
                              onTap: onTapCancel,
                              child: const Text(
                                'Cancel',
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                            10.horizontalSpace,
                            ElevatedButton(
                              onPressed: onTapComplete,
                              child: const Text(
                                'Complete',
                                style: TextStyle(color: AppColors.white),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
