import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graduation_project/configurations/base_url.dart';
import 'package:graduation_project/core/datasourse/remote/end_points.dart';
import 'package:graduation_project/core/datasourse/remote/requests_helper.dart';
import 'package:graduation_project/core/enums/enums.dart';
import 'package:graduation_project/models/reservations_model.dart';
import 'package:http/http.dart' as http;

class TreatmentsProvider extends GetxService {
  Future<List<Treatment>> getTreatments() async {
    try {
      final response = await RequestsHelper.sendRequest(
        type: RequestType.get,
        url: Urls.getTreatments,
        withAuthentication: true,
      );

      return (response["data"] as List)
          .map((treatment) => Treatment.fromJson(treatment))
          .toList();
    } catch (e) {
      if (e is CustomErrorException) {
        Get.snackbar(
          'error',
          e.message,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    }
    return [];
  }
}
