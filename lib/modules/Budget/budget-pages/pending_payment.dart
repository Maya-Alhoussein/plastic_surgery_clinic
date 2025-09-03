import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_themes/themes_view.dart';
import 'package:graduation_project/modules/Budget/budget-screen.dart';
import 'package:graduation_project/modules/Budget/budget_controller.dart';

class PendingPaymentsScreen extends GetView<BudgetController> {
  const PendingPaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => RefreshIndicator(
        onRefresh: () => controller.getBudgets(status: 'Pending'),
        child: ListView.separated(
          controller: controller.scrollController1,
          itemBuilder: (context, index) {
            if (index == controller.pendingBudgets.length) {
              return const Center(child: CircularProgressIndicator());
            }
            return BudgetItem(model: controller.pendingBudgets[index]);
          },
          itemCount: controller.loadingPaginate
              ? controller.pendingBudgets.length + 1
              : controller.pendingBudgets.length,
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
