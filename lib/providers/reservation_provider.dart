import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_themes/themes_view.dart';
import 'package:graduation_project/models/reservation_available_times_model.dart';
import 'package:graduation_project/modules/Appointments/booking/book_appointment_controller.dart';
import 'package:graduation_project/modules/landing_page/landing_page.dart';
import 'package:http/http.dart' as http;
import 'package:graduation_project/configurations/base_url.dart';
import 'package:graduation_project/models/reservation_request_params_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ReservationProvider {
  String bookAppointmentEndPoint = '';
  String fetchChipItemsEndPoint ='';
  var availableTimes = List<ReservationAvailableTimesModel>.empty().obs;
  BookingAppointmentController controller = Get.put(BookingAppointmentController());

  ReservationProvider(){
    bookAppointmentEndPoint = '$baseUrl/reservations';
    fetchChipItemsEndPoint = baseUrl;
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    final savedToken = prefs.getString('token');
    log('token saved in shared preferences is : $savedToken');
    return savedToken;
  }

  Future<bool> reservationApi(
    String from,
    String to,
    DateTime date,
    String? note,
    String? patientId,
    String treatmentId,
  ) async {
    try {
      log(bookAppointmentEndPoint);
      ReservationRequestParamsModel bookingModel =
          ReservationRequestParamsModel(
              from: from,
              to: to,
              date: date,
              note: note,
              patientId: patientId,
              treatmentId: treatmentId);

      log(jsonEncode(bookingModel.toJson()).toString());
      final response = await http.post(Uri.parse(bookAppointmentEndPoint),
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            'Authorization': 'Bearer ${await getToken()}'
          },
          body: jsonEncode(bookingModel.toJson()));

      if (response.statusCode == 200) {
        log('the status code is ${response.statusCode}');
        Get.snackbar("Successfully", "Room has been booked",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Themes.lightThemeColor.withOpacity(0.5),
            colorText: Themes.white);

        Get.to(const NavBar());
      } else {
        log('the status code is ${response.statusCode}');
        Get.snackbar("Error", "",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.red,
            colorText: Themes.white);
        log("wrong");
      }
    } catch (error) {
      log(error.toString());
    }
    return false;
  }

  Future<List<ReservationAvailableTimesModel>> fetchChipItems(
      treatmentId) async {
    print('$baseUrl/reservations/available-times/$treatmentId?date=${controller.selectedDate}');
    // try {
      final response = await http.get(
        Uri.parse(
            '$baseUrl/reservations/available-times/$treatmentId?date=${controller.selectedDate}'
        ),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer ${await getToken()}'
        },
      );
      print("::::::response::::::");
      print(json.decode(response.body));
      print("::::::::::::");
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        List<ReservationAvailableTimesModel> availableTimes = data
            .map((item) => ReservationAvailableTimesModel.fromJson(item))
            .toList();
        return availableTimes;
      } else {
        throw Exception('Failed to load data');
      }

    // } catch (e) {
    //   throw Exception('Error: $e');
    // }
  }
}
