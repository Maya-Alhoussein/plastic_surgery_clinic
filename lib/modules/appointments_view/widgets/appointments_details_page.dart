import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:graduation_project/core/constants/app_colors.dart';
import 'package:graduation_project/modules/appointments_view/getx/appointment_details_controller.dart';
import 'package:graduation_project/modules/appointments_view/getx/pays_controller.dart';
import 'package:graduation_project/modules/appointments_view/widgets/appointments_widget.dart';
import 'package:graduation_project/modules/appointments_view/widgets/product_view.dart';

import 'patient_appointment_images.dart';
import 'pays_details_view.dart';

class AppointmentsDetailsPage extends GetView<AppointmentDetailsController> {
  const AppointmentsDetailsPage({super.key});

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
        title: const Text('Appointment Details'),
      ),
      body: Obx(
        () => controller.loading
            ? const Center(child: CircularProgressIndicator())
            : Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Column(
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(50),
                        child: CachedNetworkImage(
                          imageUrl: controller.model.patient?.image ?? '',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    5.verticalSpace,
                    Text(
                      controller.model.patient?.fullName ?? '',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                    5.verticalSpace,
                    Text(
                      '#${controller.model.number ?? ''}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                    20.verticalSpace,
                    AppointmentsWidget(
                      model: controller.model,
                      withAllDetails: true,
                    ),
                    if (controller.model.cost != null) ...[
                      20.verticalSpace,
                      ElevatedButton(
                        onPressed: () => Get.to(
                          () => const PaysDetailsView(),
                          binding: PaysBinding(),
                          arguments: controller.model.id,
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.currency_exchange,
                              color: Colors.white,
                            ),
                            10.horizontalSpace,
                            const Text('Pays Details'),
                            const Spacer(),
                            const Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.white,
                            )
                          ],
                        ),
                      ),
                    ],
                    10.verticalSpace,
                    if (controller.model.products != null &&
                        controller.model.products!.isNotEmpty) ...[
                      ElevatedButton(
                        onPressed: () => Get.to(() => ProductView(
                            products: controller.model.products ?? [])),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.shopping_cart_outlined,
                              color: Colors.white,
                            ),
                            10.horizontalSpace,
                            const Text('Products'),
                            const Spacer(),
                            const Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.white,
                            )
                          ],
                        ),
                      ),
                      10.verticalSpace,
                    ],
                    if (controller.model.media != null &&
                        controller.model.media!.isNotEmpty)
                      ElevatedButton(
                        onPressed: () => Get.to(() => PatientAppointmentImages(
                            id: controller.model.id ?? 0)),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.image,
                              color: Colors.white,
                            ),
                            10.horizontalSpace,
                            const Text('Images'),
                            const Spacer(),
                            const Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.white,
                            )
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
