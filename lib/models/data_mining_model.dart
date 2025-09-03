import 'package:graduation_project/models/reservations_model.dart';

class DataMiningModel {
  DataMiningModel({
    this.success,
    this.message,
    this.data,
    this.meta,
    this.links,
  });

  DataMiningModel.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((element) {
        data!.add(Treatment.fromJson(element));
      });
    }
    meta = json['meta'];
    links = json['links'];
  }
  bool? success;
  String? message;
  List<Treatment>? data;
  dynamic meta;
  dynamic links;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.map((e) => e.toJson()).toList();
    }
    map['meta'] = meta;
    map['links'] = links;
    return map;
  }
}

class DataMining {
  DataMining({
    this.id,
    this.name,
    this.description,
    this.duration,
    this.icon,
    this.type,
    this.lasting,
  });

  DataMining.fromJson(dynamic json) {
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
  String? lasting;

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
