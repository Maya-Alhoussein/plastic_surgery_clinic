import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graduation_project/modules/treatments/treatments_list/treatments_controller.dart';
import 'package:graduation_project/widgets/treatments_card.dart';

class SurgeriesView extends StatelessWidget {
  final TreatmentsController controller = Get.put(TreatmentsController());

  SurgeriesView({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        controller.fetchTreatments();
      },
      child: Obx(
        () => controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : controller.error.value.isNotEmpty
                ? Center(child: Text(controller.error.value))
                : ListView.builder(
                    itemCount: controller.treatmentsSurgeries.length,
                    itemBuilder: (context, index) {
                      final treatment = controller.treatmentsSurgeries[index];
                      return treatmentsCard(
                        treatment: treatment,
                      );
                    },
                  ),
      ),
    );

    //   ListView.separated(
    //   itemBuilder: (context, index) => treatmentsCard,
    //   separatorBuilder: (context, index) => SizedBox(), itemCount: 2,
    // );
  }
}
