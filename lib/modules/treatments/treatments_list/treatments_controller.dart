import 'package:get/get.dart';
import 'package:graduation_project/models/reservations_model.dart';
import 'package:graduation_project/providers/treatment_provider.dart';

class TreatmentsController extends GetxController {
  List<Treatment> treatmentsInjection = RxList<Treatment>([]);
  List<Treatment> treatmentsSurgeries = RxList<Treatment>([]);
  final isLoading = RxBool(false);
  final error = RxString("");

  Future<void> fetchTreatments() async {
    treatmentsInjection = [];
    treatmentsSurgeries = [];
    isLoading.value = true;
    error.value = "";
    try {
      final treatments = await TreatmentsProvider().getTreatments();
      for (var element in treatments) {
        if (element.type == "injection") {
          treatmentsInjection.add(element);
        } else {
          treatmentsSurgeries.add(element);
        }
      }
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  // @override
  // void onInit() {
  //   super.onInit();
  //   // fetchTreatments();
  // }
}
