import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:graduation_project/configurations/base_url.dart';
import 'package:graduation_project/core/datasourse/remote/end_points.dart';
import 'package:graduation_project/core/datasourse/remote/requests_helper.dart';
import 'package:graduation_project/core/enums/enums.dart';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
import 'package:graduation_project/models/questions_model.dart';

class Signup2Controller extends GetxController {
  RxBool isLoading = false.obs; // Observable for loading state
  RxList<QuestionModel> data = RxList<QuestionModel>([]);
  GlobalKey<FormState> fromKey = GlobalKey();

  Future<void> fetchQuestions() async {
    isLoading.value = true; // Set loading state to true
    try {
      final response = await RequestsHelper.sendRequest(
        type: RequestType.get,
        url: Urls.getQuestions,
      );

      if (response['success']) {
        response['data'].forEach((element) {
          data.add(QuestionModel.fromJson(element));
        });
      }
    } catch (e) {
      if (e is CustomErrorException) {
        Get.snackbar(
          'error',
          e.message,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } finally {
      isLoading.value = false; // Set loading state to false
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchQuestions();
  }
}
