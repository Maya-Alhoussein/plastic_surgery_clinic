import 'package:graduation_project/models/auth/medical_goals_model.dart';

class UserModel {
  UserModel({
    this.success,
    this.message,
    this.data,
    this.meta,
    this.links,
  });

  final bool? success;
  final String? message;
  final Data? data;
  final dynamic meta;
  final dynamic links;

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      success: json["success"],
      message: json["message"],
      data: json["data"] == null ? null : Data.fromJson(json["data"]),
      meta: json["meta"],
      links: json["links"],
    );
  }

  @override
  String toString() {
    return "$success, $message, $data, $meta, $links, ";
  }
}

class Data {
  Data({
    required this.token,
    required this.user,
  });

  final String? token;
  final User? user;

  factory Data.fromJson(Map<String, dynamic> json) {
    return Data(
      token: json["token"],
      user: json["user"] == null ? null : User.fromJson(json["user"]),
    );
  }

  @override
  String toString() {
    return "$token, $user, ";
  }
}

class User {
  User({
    this.fullName,
    this.firstName,
    this.lastName,
    this.phone,
    this.gender,
    this.active,
    this.image,
    this.verified,
    this.userableType,
    this.userableId,
    this.roles,
    this.userable,
  });

  final String? fullName;
  final String? firstName;
  final String? lastName;
  final String? phone;
  final String? gender;
  final bool? active;
  final String? image;
  final int? verified;
  final String? userableType;
  final int? userableId;
  final List<Role>? roles;
  final Userable? userable;

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      fullName: json["full_name"],
      firstName: json["first_name"],
      lastName: json["last_name"],
      phone: json["phone"],
      gender: json["gender"],
      active: json["active"],
      image: json["image"],
      verified: json["verified"],
      userableType: json["userable_type"],
      userableId: json["userable_id"],
      roles: json["roles"] == null
          ? []
          : List<Role>.from(json["roles"]!.map((x) => Role.fromJson(x))),
      userable:
          json["userable"] == null ? null : Userable.fromJson(json["userable"]),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'full_name': fullName,
      'first_name': firstName,
      'last_name': lastName,
      'phone': phone,
      'gender': gender,
      'active': active,
      'image': image,
      'verified': verified,
      'userable_type': userableType,
      'userable_id': userableId,
      'userable': userable?.toJson(),
    };
  }

  @override
  String toString() {
    return "$fullName, $firstName, $lastName, $phone, $gender, $active, $image, $verified, $userableType, $userableId, $roles, $userable, ";
  }
}

class Role {
  Role({
    required this.id,
    required this.name,
  });

  final int? id;
  final String? name;

  factory Role.fromJson(Map<String, dynamic> json) {
    return Role(
      id: json["id"],
      name: json["name"],
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };

  @override
  String toString() {
    return "$id, $name, ";
  }
}

class Userable {
  Userable({
    this.id,
    this.birthDate,
    this.nationalNumber,
    this.goals,
    this.wallet,
    this.age,
  });

  int? id;
  String? birthDate;
  String? nationalNumber;
  int? age;
  num? wallet;
  List<MedicalGoalsDataModel>? goals;

  Userable.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    birthDate = json["birth_date"] ?? "";
    nationalNumber = json["national_number"];
    age = json["age"];
    wallet = json["wallet"];
    if (json["goals"] != null) {
      goals = [];
      json['goals'].forEach(
        (element) {
          goals!.add(MedicalGoalsDataModel.fromJson(element));
        },
      );
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'birth_date': birthDate,
      'national_number': nationalNumber,
      'age': age,
      'wallet': wallet,
      'goals': goals != null
          ? goals!
              .map(
                (e) => e.toJson(),
              )
              .toList()
          : [],
    };
  }

  @override
  String toString() {
    return "$id, $birthDate, $nationalNumber, ";
  }
}
