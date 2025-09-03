import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:graduation_project/core/constants/app_colors.dart';
import 'package:graduation_project/modules/appointments_view/getx/appointments_controller.dart';

class FilterDrawer extends GetView<AppointmentsController> {
  const FilterDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        width: 0.7.sw,
        height: 1.sh,
        child: Stack(
          children: [
            Container(
              width: 0.7.sw,
              height: 1.sh,
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 16),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(),
              ),
              child: SingleChildScrollView(
                child: Obx(
                  () => Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 10),
                      const Text(
                        'Filter Option',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Divider(
                        height: 10,
                        color: Colors.grey.withOpacity(0.4),
                      ),
                      const SizedBox(height: 10),
                      const Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          'Treatments',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: List.generate(
                          controller.treatment.length,
                          (index) => InkWell(
                            onTap: () => controller.treatmentId =
                                controller.treatment[index].id,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 4, horizontal: 8),
                              decoration: BoxDecoration(
                                color: controller.treatmentId ==
                                        controller.treatment[index].id
                                    ? AppColors.primary
                                    : Colors.transparent,
                                border: Border.all(color: AppColors.primary),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                controller.treatment[index].name ?? '',
                                style: TextStyle(
                                  color: controller.treatmentId ==
                                          controller.treatment[index].id
                                      ? AppColors.white
                                      : AppColors.primary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Divider(
                        height: 10,
                        color: Colors.grey.withOpacity(0.4),
                      ),
                      ExpansionTile(
                        tilePadding: EdgeInsets.zero,
                        title: const Text(
                          'Status (2)',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        collapsedShape: const Border.symmetric(
                          horizontal: BorderSide(color: Colors.transparent),
                        ),
                        shape: const Border.symmetric(
                          horizontal: BorderSide(color: Colors.transparent),
                        ),
                        children: [
                          RadioListTile(
                            value: 'confirmed',
                            groupValue: controller.status,
                            activeColor: AppColors.secondary,
                            onChanged: controller.onChangeStatus,
                            contentPadding: EdgeInsets.zero,
                            title: const Text(
                              'Confirmed',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          RadioListTile(
                            value: 'rejected',
                            groupValue: controller.status,
                            activeColor: AppColors.secondary,
                            onChanged: controller.onChangeStatus,
                            contentPadding: EdgeInsets.zero,
                            title: const Text(
                              'Rejected',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          RadioListTile(
                            value: 'pending',
                            groupValue: controller.status,
                            activeColor: AppColors.secondary,
                            onChanged: controller.onChangeStatus,
                            contentPadding: EdgeInsets.zero,
                            title: const Text(
                              'Pending',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          RadioListTile(
                            value: 'cancelled ',
                            groupValue: controller.status,
                            activeColor: AppColors.secondary,
                            onChanged: controller.onChangeStatus,
                            contentPadding: EdgeInsets.zero,
                            title: const Text(
                              'Cancelled ',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          RadioListTile(
                            value: 'done',
                            groupValue: controller.status,
                            activeColor: AppColors.secondary,
                            onChanged: controller.onChangeStatus,
                            contentPadding: EdgeInsets.zero,
                            title: const Text(
                              'Done',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Divider(
                        height: 10,
                        color: Colors.grey.withOpacity(0.4),
                      ),
                      ExpansionTile(
                        tilePadding: EdgeInsets.zero,
                        title: const Text(
                          'Order (2)',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        collapsedShape: const Border.symmetric(
                          horizontal: BorderSide(color: Colors.transparent),
                        ),
                        shape: const Border.symmetric(
                          horizontal: BorderSide(color: Colors.transparent),
                        ),
                        children: [
                          RadioListTile(
                            value: 'asc',
                            groupValue: controller.order,
                            activeColor: AppColors.secondary,
                            onChanged: controller.onChangeOrder,
                            contentPadding: EdgeInsets.zero,
                            title: const Text(
                              'Ascending',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          RadioListTile(
                            value: 'desc',
                            groupValue: controller.order,
                            activeColor: AppColors.secondary,
                            onChanged: controller.onChangeOrder,
                            contentPadding: EdgeInsets.zero,
                            title: const Text(
                              'Descending',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Divider(
                        height: 10,
                        color: Colors.grey.withOpacity(0.4),
                      ),
                      ExpansionTile(
                        tilePadding: EdgeInsets.zero,
                        title: const Text(
                          'Time (2)',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        collapsedShape: const Border.symmetric(
                          horizontal: BorderSide(color: Colors.transparent),
                        ),
                        shape: const Border.symmetric(
                          horizontal: BorderSide(color: Colors.transparent),
                        ),
                        children: [
                          RadioListTile(
                            value: 'previous',
                            groupValue: controller.time,
                            activeColor: AppColors.secondary,
                            onChanged: controller.onChangeTime,
                            contentPadding: EdgeInsets.zero,
                            title: const Text(
                              'Previous',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          RadioListTile(
                            value: 'upcoming',
                            groupValue: controller.time,
                            activeColor: AppColors.secondary,
                            onChanged: controller.onChangeTime,
                            contentPadding: EdgeInsets.zero,
                            title: const Text(
                              'Upcoming ',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Divider(
                        height: 10,
                        color: Colors.grey.withOpacity(0.4),
                      ),
                      ExpansionTile(
                        tilePadding: EdgeInsets.zero,
                        childrenPadding:
                            const EdgeInsets.symmetric(vertical: 5),
                        title: const Text(
                          'Date (2)',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        collapsedShape: const Border.symmetric(
                          horizontal: BorderSide(color: Colors.transparent),
                        ),
                        shape: const Border.symmetric(
                          horizontal: BorderSide(color: Colors.transparent),
                        ),
                        children: [
                          InkWell(
                            onTap: () => controller.onChangeDate(context),
                            child: Row(
                              children: [
                                Container(
                                  width: 60,
                                  alignment: Alignment.center,
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 4, horizontal: 8),
                                  decoration: BoxDecoration(
                                    color: AppColors.secondary,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Text(
                                    'From',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  controller.fromDate.isNotEmpty
                                      ? controller.fromDate
                                      : 'Tap to select',
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          InkWell(
                            onTap: () =>
                                controller.onChangeDate(context, isFrom: false),
                            child: Row(
                              children: [
                                Container(
                                  width: 60,
                                  alignment: Alignment.center,
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 4, horizontal: 8),
                                  decoration: BoxDecoration(
                                    color: AppColors.secondary,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Text(
                                    'To',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  controller.toDate.isNotEmpty
                                      ? controller.toDate
                                      : 'Tap to select',
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: 0.7.sw,
                        child: ElevatedButton(
                          onPressed: () =>
                              controller.getReservations(withBack: true),
                          style: const ButtonStyle(
                            backgroundColor:
                                WidgetStatePropertyAll(AppColors.secondary),
                          ),
                          child: const Text(
                            'Apply',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
            ),
            Align(
              alignment: AlignmentDirectional.topEnd,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: InkWell(
                  onTap: controller.onTapClearFilter,
                  child: const Text(
                    'Clear',
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      color: AppColors.primary,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
