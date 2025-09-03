import 'package:graduation_project/models/reservations_model.dart';

import 'notifications_model.dart';

class BudgetModel {
  bool? success;
  String? message;
  List<BudgetDataModel>? data;
  Links? links;

  // Constructor
  BudgetModel({
    this.success,
    this.message,
    this.data,
    this.links,
  });

  // fromJson method
  factory BudgetModel.fromJson(Map<String, dynamic> json) {
    return BudgetModel(
      success: json['success'],
      message: json['message'],
      links: json['links'] != null ? Links.fromJson(json['links']) : null,
      data: json['data'] != null
          ? List<BudgetDataModel>.from(
              json['data'].map((x) => BudgetDataModel.fromJson(x)))
          : null,
    );
  }

  // toJson method
  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data?.map((x) => x.toJson()).toList(),
      'links': links?.toJson(),
    };
  }
}

class BudgetDataModel {
  int? id;
  int? reservationId;
  num? amount;
  String? note;
  String? createdAt;
  String? updatedAt;
  String? type;
  String? status;
  Reservation? reservation;

  // Constructor
  BudgetDataModel({
    this.id,
    this.reservationId,
    this.amount,
    this.note,
    this.createdAt,
    this.updatedAt,
    this.type,
    this.status,
    this.reservation,
  });

  // fromJson method
  factory BudgetDataModel.fromJson(Map<String, dynamic> json) {
    return BudgetDataModel(
      id: json['id'],
      reservationId: json['reservation_id'],
      amount: json['amount'],
      note: json['note'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      type: json['type'],
      status: json['status'],
      reservation: json['reservation'] != null
          ? Reservation.fromJson(json['reservation'])
          : null,
    );
  }

  // toJson method
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'reservation_id': reservationId,
      'amount': amount,
      'note': note,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'type': type,
      'status': status,
      'reservation': reservation?.toJson(),
    };
  }
}
