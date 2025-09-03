import 'dart:convert';

import 'package:graduation_project/core/datasourse/local/local_cash_keys.dart';
import 'package:graduation_project/models/auth/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesHelper {
  static late SharedPreferences sharedPreferences;

  static init() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  static dynamic getData({
    required String key,
  }) {
    return sharedPreferences.get(key);
  }

  static Future<bool> saveData(
      {required String key, required dynamic value}) async {
    if (value is String) return await sharedPreferences.setString(key, value);
    if (value is int) return await sharedPreferences.setInt(key, value);
    if (value is bool) return await sharedPreferences.setBool(key, value);
    return await sharedPreferences.setDouble(key, value);
  }

  static removeData({required String key}) async {
    await sharedPreferences.remove(key);
  }

  static login({required UserModel user}) async {
    await saveData(key: PrefKeys.token, value: user.data?.token);
    await saveData(
        key: PrefKeys.user,
        value: json.encode(user.data?.user?.toJson() ?? "{}"));
  }

  static setUser(User user) async {
    await saveData(key: PrefKeys.user, value: json.encode(user.toJson()));
  }

  static User getUser() {
    return User.fromJson(
        json.decode(sharedPreferences.getString(PrefKeys.user) ?? "{}"));
  }

  static removeAllData() async {
    await sharedPreferences.clear();
  }

  static bool containsKey(String key) {
    return sharedPreferences.containsKey(key);
  }

  static void setListString({String? key, List? listData}) {
    List<String> encodedList = [];
    for (var element in listData!) {
      encodedList.add(jsonEncode(element));
    }
    sharedPreferences.setStringList(key!, encodedList);
  }

  static List<String> getListString({String? key}) {
    if (sharedPreferences.getStringList(key!) != null) {
      return sharedPreferences.getStringList(key)!;
    } else {
      return [];
    }
  }

  static setOnBoarding() async {
    await saveData(key: PrefKeys.onBoarding, value: true);
  }

  static bool getOnBoarding() {
    return getData(key: PrefKeys.onBoarding) ?? false;
  }

  static logout() {
    removeData(key: PrefKeys.token);
    removeData(key: PrefKeys.user);
  }
}
