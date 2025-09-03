class AvilableTimeModel {
  AvilableTimeModel({
      this.success, 
      this.message, 
      this.data, 
      this.meta, 
      this.links,});

  AvilableTimeModel.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(Time.fromJson(v));
      });
    }
    meta = json['meta'];
    links = json['links'];
  }
  bool? success;
  String? message;
  List<Time>? data;
  dynamic meta;
  dynamic links;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.map((v) => v.toJson()).toList();
    }
    map['meta'] = meta;
    map['links'] = links;
    return map;
  }

}

class Time {
  Time({
      this.from, 
      this.to,});

  Time.fromJson(dynamic json) {
    from = json['from'];
    to = json['to'];
  }
  String? from;
  String? to;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['from'] = from;
    map['to'] = to;
    return map;
  }

}