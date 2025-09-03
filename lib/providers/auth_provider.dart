import 'dart:convert' as convert;
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:graduation_project/app_themes/themes_view.dart';
import 'package:graduation_project/models/auth/login_request_params_model.dart';
import 'package:graduation_project/modules/landing_page/landing_page.dart';
import 'package:graduation_project/modules/login/login_screen.dart';
import 'package:http/http.dart' as http;
import 'package:graduation_project/configurations/base_url.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/auth/signup_model.dart';

class AuthProvider {
  final GetStorage authBox = GetStorage();
  String _logInEndPoint = '';
  String _signUpEndPoint = '';
  String? mainUrl = '';

  AuthProvider() {
    mainUrl = baseUrl;
    _logInEndPoint = '$baseUrl/login';
    _signUpEndPoint = '$baseUrl/patients/register';
  }

  final Future<SharedPreferences> _prefs = SharedPreferences.getInstance();

  Future<bool> logIn(LoginParamsRequestModel model) async {
    try {
      log(_logInEndPoint);
      log(model.toJson().toString());
      final response = await http.post(Uri.parse(_logInEndPoint),
        body: jsonEncode(model.toJson()),
          );
      print(response.statusCode.toString());
      var data = jsonDecode(response.body);
      print(data);
      if (response.statusCode == 200) {
        String token = data['token'];
        print('the token is $token');
        print(response.statusCode);
        final SharedPreferences prefs = await _prefs;
        await prefs.setString("token", token);
        Get.snackbar("Login Successful", "welcome Back",
            backgroundColor: Themes.lightThemeColor.withOpacity(0.5),
            colorText: Themes.white);

        Get.to(const NavBar());
        // final responseData = convert.jsonDecode(response.body);
        // print(responseData.toString());
        // print(responseData['token']);
        // authBox.write('userToken', responseData['token']);
        // // authBox.write('userEmail', model.email.toString());
        // log("done writing");
        // return true;
      } else {
        print(response.statusCode);
        Get.snackbar("error", convert.jsonDecode(response.body)["msg"]??"error",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.redAccent,
            colorText: Colors.white);
        // log(convert.jsonDecode(response.body));
        log("wrong");
      }
    } on SocketException {
      Get.snackbar("خطأ", "time out",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
          colorText: Colors.white);
    } catch (error) {
      log(error.toString());
      Get.snackbar("خطأ", error.toString(),
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
          colorText: Colors.white);
    }
    return false;
  }

  Future<bool> signUp(SignupModel model) async {
    try {
      log(_signUpEndPoint);
      log(model.toJson().toString());
      log("dffddffd");
      final response = await http.post(
        Uri.parse(_signUpEndPoint),
        body: jsonEncode(model.toJson()),
        headers: <String, String>{
          'Content-Type': 'application/json',
        },
      );
      log("dffddffd");
      print(response.statusCode.toString());
      print(response.body.toString());

      if (response.statusCode >= 200 && response.statusCode <= 300) {
        Get.snackbar("Successfully", "",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green,
            colorText: Colors.white);
        final responseData = convert.jsonDecode(response.body);
        print(responseData.toString());
        print(responseData['token']);
        authBox.write('userToken', responseData['token']);
        // authBox.write('userEmail', model.user?.email.toString());
        log("done writing");
        return true;
      } else {
        Get.snackbar("error", convert.jsonDecode(response.body)["msg"]??"error",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.redAccent,
            colorText: Colors.white);
        log(convert.jsonDecode(response.body));
        log("wrong");
      }
    } on SocketException {
      Get.snackbar("خطأ", "time out",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
          colorText: Colors.white);
    } catch (error) {
      log(error.toString());
      Get.snackbar("خطأ", error.toString(),
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
          colorText: Colors.white);
    }
    return false;
  }

  bool logOut() {
    authBox.remove('userToken');
    authBox.remove('userEmail');
    Get.to(const LoginView());
    return true;
  }
}
