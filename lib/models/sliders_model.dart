class SlidersModel {
  SlidersModel({
      this.success, 
      this.message, 
      this.data, 
      this.meta, 
      this.links,});

  SlidersModel.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(Data.fromJson(v));
      });
    }
    meta = json['meta'];
    links = json['links'];
  }
  bool? success;
  String? message;
  List<Data>? data;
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

class Data {
  Data({
      this.id, 
      this.url, 
      this.image,});

  Data.fromJson(dynamic json) {
    id = json['id'];
    url = json['url'];
    image = json['image'];
  }
  int? id;
  String? url;
  String? image;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['url'] = url;
    map['image'] = image;
    return map;
  }

}