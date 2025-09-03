import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graduation_project/models/reservation_available_times_model.dart';
import 'package:graduation_project/models/reservations_model.dart';

import '../../../providers/treatment_provider.dart';

class BookingAppointmentController extends GetxController {
  RxList<ReservationAvailableTimesModel>? availableTimes;
  RxList<int> selectedTreatmentIds = <int>[].obs;

  final noteController = TextEditingController();
  Rx<DateTime> selectedDate = DateTime.now().obs;
  Rx<int> treatmentId = 0.obs;
  RxList<Treatment> treatmentsInjection = RxList<Treatment>([]);
  RxBool isLoading = false.obs;
  bool isError = false;
  final error = RxString("");

  void onDaySelected(DateTime day, DateTime focusedDay) {
    selectedDate.value = day;
    log("Selected date: $day");
  }

  Future<void> fetchDropDownItems() async {
    treatmentsInjection.clear();
    isLoading.value = true;
    error.value = "";
    try {
      final treatments = await TreatmentsProvider().getTreatments();
      for (var element in treatments) {
        if (element.type == "injection") {
          treatmentsInjection.add(element);
        }
        // } else {
        //   return;
        // }
      }
    } catch (e) {
      error.value = e.toString();
    } finally {
      isLoading.value = false;
    }
    print("length ${treatmentsInjection.length}");
  }

  var selectedChips = <int>[].obs;

  void selectChip(int index) {
    if (selectedChips.contains(index)) {
      selectedChips.remove(index);
    } else {
      selectedChips.add(index);
    }
  }

  @override
  void onInit() {
    // fetchDropDownItems();
    super.onInit();
  }
}
