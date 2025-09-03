import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:graduation_project/core/constants/app_colors.dart';
import 'package:graduation_project/modules/appointments_view/getx/appointments_controller.dart';
import 'package:graduation_project/modules/appointments_view/widgets/appointments_widget.dart';
import 'package:graduation_project/modules/appointments_view/widgets/filter_bottom_sheet.dart';

class AppointmentView extends GetView<AppointmentsController> {
  const AppointmentView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: controller.scaffoldKey,
      appBar: AppBar(
        title: const Text('Appointments'),
        leading: InkWell(
          onTap: () => Get.back(),
          child: const Icon(
            Icons.arrow_back_ios_new_outlined,
            color: AppColors.primary,
          ),
        ),
        actions: [
          InkWell(
            onTap: controller.openDrawer,
            child: const Icon(
              Icons.filter_alt_outlined,
              color: AppColors.primary,
            ),
          ),
          16.horizontalSpace,
        ],
      ),
      drawer: const FilterDrawer(),
      body: Obx(() {
        return Column(
          children: [
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: TextFormField(
                controller: controller.searchController,
                onFieldSubmitted: (value) => controller.getReservations(),
                onTapOutside: (event) => FocusScope.of(context).unfocus(),
                decoration: const InputDecoration(
                  hintText: 'Search...',
                ),
              ),
            ),
            if (controller.loadingReservations)
              const Expanded(child: Center(child: CircularProgressIndicator()))
            else
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async => controller.getReservations(),
                  child: ListView.builder(
                    controller: controller.scrollController,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 20),
                    itemBuilder: (context, index) {
                      if (index == controller.reservations.length) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      return AppointmentsWidget(
                        model: controller.reservations[index],
                      );
                    },
                    itemCount: controller.loadingReservationsPaginate
                        ? controller.reservations.length + 1
                        : controller.reservations.length,
                  ),
                ),
              ),
          ],
        );
      }),
    );
  }
}
