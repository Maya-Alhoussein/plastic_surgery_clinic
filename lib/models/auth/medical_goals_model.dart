import 'package:graduation_project/models/reservations_model.dart';

class MedicalGoalsModel {
  bool? success;
  String? message;
  List<MedicalGoalsDataModel>? data;

  MedicalGoalsModel({
    this.data,
    this.success,
    this.message,
  });

  MedicalGoalsModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((element) {
        data?.add(MedicalGoalsDataModel.fromJson(element));
      });
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data
          ?.map(
            (e) => e.toJson(),
          )
          .toList(),
    };
  }
}

class MedicalGoalsDataModel {
  int? id;
  String? name;
  Treatment? treatment;

  MedicalGoalsDataModel({
    this.name,
    this.treatment,
    this.id,
  });

  MedicalGoalsDataModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 0;
    name = json['name'] ?? '';
    if (json['treatment'] != null) {
      treatment = Treatment.fromJson(json['treatment']);
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'treatment': treatment?.toJson(),
    };
  }
}
