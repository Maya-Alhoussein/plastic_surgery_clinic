class SettingsModel {
  SettingsModel({
      this.success, 
      this.message, 
      this.data, 
      this.meta, 
      this.links,});

  SettingsModel.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    meta = json['meta'];
    links = json['links'];
  }
  bool? success;
  String? message;
  Data? data;
  dynamic meta;
  dynamic links;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    map['meta'] = meta;
    map['links'] = links;
    return map;
  }

}

class Data {
  Data({
      this.settings, 
      this.workingDays,});

  Data.fromJson(dynamic json) {
    if (json['settings'] != null) {
      settings = [];
      json['settings'].forEach((v) {
        settings?.add(Settings.fromJson(v));
      });
    }
    if (json['working_days'] != null) {
      workingDays = [];
      json['working_days'].forEach((v) {
        workingDays?.add(WorkingDays.fromJson(v));
      });
    }
  }
  List<Settings>? settings;
  List<WorkingDays>? workingDays;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (settings != null) {
      map['settings'] = settings?.map((v) => v.toJson()).toList();
    }
    if (workingDays != null) {
      map['working_days'] = workingDays?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class WorkingDays {
  WorkingDays({
      this.id, 
      this.day, 
      this.active, 
      this.from, 
      this.to, 
      this.createdAt, 
      this.updatedAt,});

  WorkingDays.fromJson(dynamic json) {
    id = json['id'];
    day = json['day'];
    active = json['active'];
    from = json['from'];
    to = json['to'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
  num? id;
  String? day;
  num? active;
  String? from;
  String? to;
  dynamic createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['day'] = day;
    map['active'] = active;
    map['from'] = from;
    map['to'] = to;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }

}

class Settings {
  Settings({
      this.id, 
      this.key, 
      this.value, 
      this.createdAt, 
      this.updatedAt,});

  Settings.fromJson(dynamic json) {
    id = json['id'];
    key = json['key'];
    value = json['value'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
  num? id;
  String? key;
  String? value;
  dynamic createdAt;
  dynamic updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['key'] = key;
    map['value'] = value;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }

}