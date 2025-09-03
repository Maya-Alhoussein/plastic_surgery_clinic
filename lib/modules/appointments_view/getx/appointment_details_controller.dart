import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graduation_project/core/datasourse/remote/end_points.dart';
import 'package:graduation_project/core/datasourse/remote/requests_helper.dart';
import 'package:graduation_project/core/enums/enums.dart';
import 'package:graduation_project/models/reservations_model.dart';

class AppointmentDetailsController extends GetxController {
  late int id;
  final RxBool _loading = false.obs;
  Reservation model = Reservation();

  bool get loading => _loading.value;

  set loading(value) => _loading.value = value;

  getReservation() async {
    try {
      loading = true;
      final response = await RequestsHelper.sendRequest(
        type: RequestType.get,
        url: Urls.getReservationDetails(id),
        withAuthentication: true,
      );

      model = Reservation.fromJson(response['data']);
    } catch (e) {
      if (e is CustomErrorException) {
        Get.snackbar(
          'error',
          e.message,
          colorText: Colors.white,
          backgroundColor: Colors.red,
        );
      }
    } finally {
      loading = false;
    }
  }

  @override
  void onInit() async {
    id = Get.arguments ?? 0;
    await getReservation();
    super.onInit();
  }
}

class AppointmentDetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => AppointmentDetailsController());
  }
}
