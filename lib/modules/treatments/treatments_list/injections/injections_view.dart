import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graduation_project/modules/treatments/treatments_list/treatments_controller.dart';
import 'package:graduation_project/widgets/treatments_card.dart';

class InjectionsView extends StatelessWidget {
  final TreatmentsController controller = Get.put(TreatmentsController());

  InjectionsView({super.key});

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
                    itemCount: controller.treatmentsInjection.length,
                    itemBuilder: (context, index) {
                      final treatment = controller.treatmentsInjection[index];
                      return treatmentsCard(
                        treatment: treatment,
                      );
                    },
                  ),
      ),
    );

    // // ListView.separated(
    //   itemBuilder: (context, index) => treatmentsCard,
    //   separatorBuilder: (context, index) => SizedBox(), itemCount: 2,
    // ),
  }
}

// class TreatmentView extends StatelessWidget {
//   final treatmentController = Get.put(TreatmentController());
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Treatments"),
//       ),
//       body: Obx(
//             () => TreatmentsController.isLoading.value
//             ? Center(child: CircularProgressIndicator())
//             : TreatmentsController.error.value.isNotEmpty
//             ? Center(child: Text(TreatmentsController.error.value))
//             : ListView.builder(
//           itemCount: TreatmentsController.filteredTreatments.length,
//           itemBuilder: (context, index) {
//             final treatment = TreatmentsController.filteredTreatments[index];
//             return treatmentsCard
//           },
//         ),
//       ),
//     );
//   }
// }
