import 'package:graduation_project/models/notifications_model.dart';
import 'package:graduation_project/models/posts_model.dart';

class ReservationsModel {
  ReservationsModel({
    this.success,
    this.message,
    this.data,
    this.meta,
    this.links,
  });

  ReservationsModel.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(Reservation.fromJson(v));
      });
    }
    meta = json['meta'];
    if (json['links'] != null) {
      links = Links.fromJson(json['links']);
    }
  }

  bool? success;
  String? message;
  List<Reservation>? data;
  dynamic meta;
  Links? links;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.map((v) => v.toJson()).toList();
    }
    map['meta'] = meta;
    map['links'] = links?.toJson();
    return map;
  }
}

class Reservation {
  Reservation({
    this.id,
    this.from,
    this.to,
    this.date,
    this.status,
    this.cost,
    this.note,
    this.number,
    this.patientId,
    this.treatmentId,
    this.reservationableType,
    this.reservationableId,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.reservationable,
    this.treatment,
    this.patient,
    this.pays,
    this.media,
    this.products,
  });

  Reservation.fromJson(dynamic json) {
    id = json['id'];
    from = json['from'];
    to = json['to'];
    date = json['date'];
    status = json['status'];
    cost = json['cost'];
    note = json['note'];
    number = json['number'];
    patientId = json['patient_id'];
    treatmentId = json['treatment_id'];
    reservationableType = json['reservationable_type'];
    reservationableId = json['reservationable_id'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    reservationable = json['reservationable'];
    treatment = json['treatment'] != null
        ? Treatment.fromJson(json['treatment'])
        : null;
    patient =
        json['patient'] != null ? Patient.fromJson(json['patient']) : null;

    if (json['media'] != null) {
      media = [];
      json['media'].forEach((v) {
        media?.add(Media.fromJson(v));
      });
    }

    if (json['pays'] != null) {
      pays = [];
      json['pays'].forEach((element) {
        pays!.add(PaysModel.fromJson(element));
      });
    }
    if (json['products'] != null) {
      products = [];
      json['products'].forEach((element) {
        products!.add(ProductData.fromJson(element));
      });
    }
  }

  int? id;
  String? from;
  String? to;
  String? date;
  String? status;
  num? cost;
  String? note;
  String? number;
  int? patientId;
  int? treatmentId;
  dynamic reservationableType;
  dynamic reservationableId;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  dynamic reservationable;
  Treatment? treatment;
  List<Media>? media;
  Patient? patient;
  List<PaysModel>? pays;
  List<ProductData>? products;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['from'] = from;
    map['to'] = to;
    map['date'] = date;
    map['status'] = status;
    map['cost'] = cost;
    map['note'] = note;
    map['number'] = number;
    map['patient_id'] = patientId;
    map['treatment_id'] = treatmentId;
    map['reservationable_type'] = reservationableType;
    map['reservationable_id'] = reservationableId;
    map['deleted_at'] = deletedAt;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['reservationable'] = reservationable;
    if (treatment != null) {
      map['treatment'] = treatment?.toJson();
    }
    if (patient != null) {
      map['patient'] = patient?.toJson();
    }
    if (media != null) {
      map['media'] = media?.map((v) => v.toJson()).toList();
    }
    if (pays != null) {
      map['pays'] = pays?.map((v) => v.toJson()).toList();
    }
    if (products != null) {
      map['products'] = products?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class Patient {
  Patient({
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
    this.userable,
  });

  Patient.fromJson(dynamic json) {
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
    userable =
        json['userable'] != null ? Userable.fromJson(json['userable']) : null;
  }

  String? fullName;
  String? firstName;
  String? lastName;
  String? phone;
  String? gender;
  bool? active;
  dynamic image;
  int? verified;
  String? userableType;
  int? userableId;
  Userable? userable;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['full_name'] = fullName;
    map['first_name'] = firstName;
    map['last_name'] = lastName;
    map['phone'] = phone;
    map['gender'] = gender;
    map['active'] = active;
    map['image'] = image;
    map['verified'] = verified;
    map['userable_type'] = userableType;
    map['userable_id'] = userableId;
    if (userable != null) {
      map['userable'] = userable?.toJson();
    }
    return map;
  }
}

class Userable {
  Userable({
    this.id,
    this.birthDate,
    this.age,
    this.nationalNumber,
  });

  Userable.fromJson(dynamic json) {
    id = json['id'];
    birthDate = json['birth_date'];
    age = json['age'];
    nationalNumber = json['national_number'];
  }

  int? id;
  String? birthDate;
  int? age;
  String? nationalNumber;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['birth_date'] = birthDate;
    map['age'] = age;
    map['national_number'] = nationalNumber;
    return map;
  }
}

class Treatment {
  Treatment({
    this.id,
    this.name,
    this.description,
    this.duration,
    this.icon,
    this.type,
    this.lasting,
  });

  Treatment.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    duration = json['duration'];
    icon = json['icon'];
    type = json['type'];
    lasting = json['lasting'];
  }

  int? id;
  String? name;
  String? description;
  int? duration;
  String? icon;
  String? type;
  dynamic lasting;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['description'] = description;
    map['duration'] = duration;
    map['icon'] = icon;
    map['type'] = type;
    map['lasting'] = lasting;
    return map;
  }
}

class PaysModel {
  int? id;
  int? reservationId;
  num? amount;
  String? note;
  String? createdAt;
  String? updatedAt;
  String? type;
  String? status;

  PaysModel({
    this.id,
    this.status,
    this.note,
    this.type,
    this.amount,
    this.createdAt,
    this.reservationId,
    this.updatedAt,
  });

  factory PaysModel.fromJson(Map<String, dynamic> json) {
    return PaysModel(
      id: json['id'] ?? 0,
      type: json['type'] ?? "",
      amount: json['amount'] ?? 0,
      createdAt: json['created_at'] ?? '',
      note: json['note'] ?? '',
      reservationId: json['reservation_id'] ?? 0,
      status: json['status'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type,
      'amount': amount,
      'created_at': createdAt,
      'note': note,
      'reservation_id': reservationId,
      'status': status,
      'updated_at': updatedAt,
    };
  }
}

class ProductData {
  int? id;
  String? name;
  num? quantity;
  num? usedQuantity;

  // Constructor
  ProductData({this.id, this.name, this.quantity, this.usedQuantity});

  // fromJson method
  factory ProductData.fromJson(Map<String, dynamic> json) {
    return ProductData(
      id: json['id'],
      name: json['name'],
      quantity: json['quantity'],
      usedQuantity: json['used_quantity'],
    );
  }

  // toJson method
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'quantity': quantity,
      'used_quantity': usedQuantity,
    };
  }
}
