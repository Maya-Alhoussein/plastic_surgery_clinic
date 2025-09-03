import 'package:graduation_project/models/reservations_model.dart';

class PaysResponse {
  bool? success;
  String? message;
  PaysDataResponse? data;

  // Constructor
  PaysResponse({this.success, this.message, this.data});

  // fromJson method
  factory PaysResponse.fromJson(Map<String, dynamic> json) {
    return PaysResponse(
      success: json['success'],
      message: json['message'],
      data:
          json['data'] != null ? PaysDataResponse.fromJson(json['data']) : null,
    );
  }

  // toJson method
  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data?.toJson(),
    };
  }
}

class PaysDataResponse {
  List<PaysModel>? pays;
  num? rest;

  // Constructor
  PaysDataResponse({this.pays, this.rest});

  // fromJson method
  factory PaysDataResponse.fromJson(Map<String, dynamic> json) {
    return PaysDataResponse(
      pays: json['pays'] != null
          ? List<PaysModel>.from(json['pays'].map((x) => PaysModel.fromJson(x)))
          : null,
      rest: json['rest'],
    );
  }

  // toJson method
  Map<String, dynamic> toJson() {
    return {
      'pays': pays?.map((x) => x.toJson()).toList(),
      'rest': rest,
    };
  }
}
