import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_themes/themes_view.dart';
import 'package:graduation_project/modules/Budget/budget-screen.dart';
import 'package:graduation_project/modules/Budget/budget_controller.dart';

class DeletedPaymentScreen extends GetView<BudgetController> {
  const DeletedPaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => RefreshIndicator(
        onRefresh: () => controller.getBudgets(status: 'Cancelled'),
        child: ListView.separated(
          controller: controller.scrollController2,
          itemBuilder: (context, index) {
            if (index == controller.cancelBudgets.length) {
              return const Center(child: CircularProgressIndicator());
            }
            return BudgetItem(model: controller.cancelBudgets[index]);
          },
          itemCount: controller.loadingPaginate
              ? controller.cancelBudgets.length + 1
              : controller.cancelBudgets.length,
          separatorBuilder: (BuildContext context, int index) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Divider(
                color: Themes.black.withOpacity(0.1),
              ),
            );
          },
        ),
      ),
    );
  }
}
