import 'package:graduation_project/models/auth/user_model.dart';

class Profile {
  bool? success;
  String? message;
  Data? data;
  dynamic meta;
  dynamic links;

  Profile({this.success, this.message, this.data, this.meta, this.links});

  Profile.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    meta = json['meta'];
    links = json['links'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['meta'] = meta;
    data['links'] = links;
    return data;
  }
}

class Data {
  String? fullName;
  String? firstName;
  String? lastName;
  String? phone;
  String? gender;
  bool? active;
  String? image;
  int? verified;
  String? userableType;
  int? userableId;
  Userable? userable;
  String? birthday; // Add this field

  Data(
      {this.fullName,
      this.firstName,
      this.lastName,
      this.phone,
      this.gender,
      this.active,
      this.image,
      this.verified,
      this.userableType,
      this.userableId,
      this.birthday, // Add this field

      this.userable});

  Data.fromJson(Map<String, dynamic> json) {
    fullName = json['full_name'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    phone = json['phone'];
    gender = json['gender'];
    active = json['active'];
    image = json['image'];
    verified = json['verified'];
    userableType = json['userable_type'];
    userableId = json['userable_id'];
    birthday = json['birthday']; // Add this line
    userable =
        json['userable'] != null ? Userable.fromJson(json['userable']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['full_name'] = fullName;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['phone'] = phone;
    data['gender'] = gender;
    data['active'] = active;
    data['image'] = image;
    data['verified'] = verified;
    data['userable_type'] = userableType;
    data['userable_id'] = userableId;
    data['birthday'] = birthday; // Add this line

    if (userable != null) {
      data['userable'] = userable!.toJson();
    }
    return data;
  }
}

extension UserDataMapper on Data? {
  User toDomain() {
    return User(
      image: this?.image ?? '',
      phone: this?.phone ?? '',
      gender: this?.gender ?? '',
      lastName: this?.lastName ?? '',
      firstName: this?.firstName ?? '',
      fullName: this?.fullName ?? '',
      active: this?.active ?? false,
      verified: this?.verified ?? 0,
      userableId: this?.userableId ?? 0,
      userableType: this?.userableType ?? '',
      userable: this?.userable != null ? this!.userable : null,
    );
  }
}
