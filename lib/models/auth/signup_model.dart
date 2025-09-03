// To parse this JSON data, do
//
//     final signupModel = signupModelFromJson(jsonString);

import 'dart:convert';

SignupModel signupModelFromJson(String str) => SignupModel.fromJson(json.decode(str));

String signupModelToJson(SignupModel data) => json.encode(data.toJson());

class SignupModel {
  bool success;
  String message;
  Data data;
  dynamic meta;
  dynamic links;

  SignupModel({
    required this.success,
    required this.message,
    required this.data,
    required this.meta,
    required this.links,
  });

  factory SignupModel.fromJson(Map<String, dynamic> json) => SignupModel(
    success: json["success"],
    message: json["message"],
    data: Data.fromJson(json["data"]),
    meta: json["meta"],
    links: json["links"],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data.toJson(),
    "meta": meta,
    "links": links,
  };
}

class Data {
  int id;
  DateTime birthDate;
  String nationalNumber;
  User user;
  String token;

  Data({
    required this.id,
    required this.birthDate,
    required this.nationalNumber,
    required this.user,
    required this.token,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    id: json["id"],
    birthDate: DateTime.parse(json["birth_date"]),
    nationalNumber: json["national_number"],
    user: User.fromJson(json["user"]),
    token: json["token"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "birth_date": "${birthDate.year.toString().padLeft(4, '0')}-${birthDate.month.toString().padLeft(2, '0')}-${birthDate.day.toString().padLeft(2, '0')}",
    "national_number": nationalNumber,
    "user": user.toJson(),
    "token": token,
  };
}

class User {
  String fullName;
  String firstName;
  String lastName;
  String phone;
  String gender;
  int active;
  String image;

  User({
    required this.fullName,
    required this.firstName,
    required this.lastName,
    required this.phone,
    required this.gender,
    required this.active,
    required this.image,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    fullName: json["full_name"],
    firstName: json["first_name"],
    lastName: json["last_name"],
    phone: json["phone"],
    gender: json["gender"],
    active: json["active"],
    image: json["image"],
  );

  Map<String, dynamic> toJson() => {
    "full_name": fullName,
    "first_name": firstName,
    "last_name": lastName,
    "phone": phone,
    "gender": gender,
    "active": active,
    "image": image,
  };
}
