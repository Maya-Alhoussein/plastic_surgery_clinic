import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart' hide Response;
import 'package:graduation_project/app_controller.dart';
import 'package:graduation_project/core/constants/app_const.dart';
import 'package:graduation_project/core/datasourse/local/local_cash_keys.dart';
import 'package:graduation_project/core/datasourse/local/shared_prefrences_helper.dart';
import 'package:graduation_project/core/enums/enums.dart';
import 'package:graduation_project/modules/login/login_screen.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class CustomErrorException implements Exception {
  final String message;

  CustomErrorException(this.message);
}

class RequestsHelper {
  static Future sendRequest(
      {required RequestType type,
      required String url,
      bool withAuthentication = false,
      var data,
      bool withDecode = true,
      Map<String, dynamic>? queryParameter}) async {
    final Map<String, String> headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'accept-language': AppConst.language
    };
    Response? response;
    Dio dio = Dio();
    dio.interceptors.add(PrettyDioLogger(
        requestBody: true, requestHeader: true, responseBody: true));
    if (withAuthentication) {
      final token = SharedPreferencesHelper.getData(key: PrefKeys.token);
      headers.putIfAbsent("Authorization", () => 'Bearer $token');
    }
    Options options = Options(
      headers: headers,
      followRedirects: false,

      ///change minutes to seconds
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 60),
    );

    if (kDebugMode) {
      print("$type [$url] :\n data : $data");
    }
    try {
      switch (type) {
        case RequestType.get:
          response = await dio.get(url,
              options: options, queryParameters: queryParameter);
          break;
        case RequestType.post:
          response = await dio.post(url,
              data: data, options: options, queryParameters: queryParameter);
          break;
        case RequestType.delete:
          response = await dio.delete(url,
              options: options, queryParameters: queryParameter);
          break;
        case RequestType.put:
          response = await dio.put(url,
              options: options, queryParameters: queryParameter);
          break;
      }

      var decoded = response.data is String && withDecode
          ? json.decode(response.data)
          : response.data;

      return decoded;
    } on DioException catch (dioError) {
      _handleError(dioError);
    }
  }
}

_handleError(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
      throw CustomErrorException('Connection Time Out');
    case DioExceptionType.sendTimeout:
      throw CustomErrorException('Send Time Out');
    case DioExceptionType.receiveTimeout:
      throw CustomErrorException('Receive Time Out');
    case DioExceptionType.cancel:
      throw CustomErrorException('Cancel Request');
    case DioExceptionType.unknown:
      throw CustomErrorException('Unknown Error');
    case DioExceptionType.badCertificate:
      throw CustomErrorException('Bad Certificate');
    case DioExceptionType.connectionError:
      throw CustomErrorException('Connection Error');
    case DioExceptionType.badResponse:
      if (error.response != null) {
        if (error.response?.data != null) {
          if (error.response!.data['message'] != null) {
            final message = error.response!.data['message'];
            if (error.response!.statusCode == 500) {
              throw CustomErrorException('Internal Server Error $message');
            } else if (error.response!.statusCode == 401) {
              if (Get.currentRoute != '/LoginView') {
                Get.find<AppController>().isGuest = true;
                SharedPreferencesHelper.logout();
                Get.offAll(() => const LoginView());
              }
              throw CustomErrorException(
                  "User is unauthorised try again later");
            }
            throw CustomErrorException(message);
          }
        }
      }
      throw CustomErrorException('error the error message is Empty');
  }
}
