
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:graduation_project/core/constants/app_colors.dart';
import 'package:graduation_project/models/reservations_model.dart';
import 'package:graduation_project/modules/appointments_view/getx/appointment_details_controller.dart';
import 'package:graduation_project/modules/appointments_view/widgets/appointments_details_page.dart';
import 'package:intl/intl.dart';

class AppointmentsWidget extends StatelessWidget {
  final bool withAllDetails;
  final Reservation model;

  const AppointmentsWidget(
      {required this.model, this.withAllDetails = false, super.key});

  @override
  Widget build(BuildContext context) {
    String timeString = model.from ?? DateTime.now().toString();
    DateTime time =
        DateFormat("HH:mm:ss").parse(timeString); // Parse the time string
    String formattedTime = DateFormat("hh:mm a").format(time); //

    String timeToString = model.to ?? DateTime.now().toString();
    DateTime timeTo =
        DateFormat("HH:mm:ss").parse(timeToString); // Parse the time string
    String formattedToTime = DateFormat("hh:mm a").format(timeTo);
    return Container(
      width: 1.sw,
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.1),
              offset: const Offset(0, 4),
              blurRadius: 24),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(
              width: 20,
              decoration: const BoxDecoration(
                color: AppColors.secondary,
                borderRadius: BorderRadiusDirectional.only(
                  bottomStart: Radius.circular(20),
                  topStart: Radius.circular(20),
                ),
              ),
            ),
            Flexible(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${model.treatment?.name ?? ''} Appointment',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                        fontSize: 18,
                      ),
                    ),
                    Text(
                      '#${model.number ?? ''}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                        fontSize: 14,
                      ),
                    ),
                    10.verticalSpace,
                    Row(
                      children: [
                        const Icon(
                          Icons.date_range_outlined,
                          color: AppColors.secondary,
                        ),
                        10.horizontalSpace,
                        Text(
                          model.date ?? '',
                        )
                      ],
                    ),
                    10.verticalSpace,
                    Row(
                      children: [
                        const Icon(
                          Icons.access_time_outlined,
                          color: AppColors.secondary,
                        ),
                        10.horizontalSpace,
                        Text(
                          '$formattedTime To $formattedToTime',
                        )
                      ],
                    ),
                    10.verticalSpace,
                    if (withAllDetails) ...[
                      if (model.note != null) ...[
                        Flexible(
                          child: Row(
                            children: [
                              const Text(
                                'Note : ',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                model.note!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.black,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                        5.verticalSpace,
                      ],
                      if (model.cost != null) ...[
                        Flexible(
                          child: Row(
                            children: [
                              const Text(
                                'Cost : ',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                model.cost!.toStringAsFixed(2),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.black,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                        5.verticalSpace,
                      ],
                    ],
                    Flexible(
                      child: Row(
                        children: [
                          const Text(
                            'Status : ',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            model.status ?? '',
                            style: const TextStyle(
                              fontWeight: FontWeight.w500,
                              color: AppColors.black,
                              fontSize: 14,
                            ),
                          ),
                          const Spacer(),
                          if (!withAllDetails)
                            GestureDetector(
                              onTap: () => Get.to(
                                () => const AppointmentsDetailsPage(),
                                binding: AppointmentDetailsBinding(),
                                arguments: model.id,
                              ),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 8),
                                decoration: BoxDecoration(
                                  color: AppColors.secondary,
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                child: const Text(
                                  'Details',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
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
