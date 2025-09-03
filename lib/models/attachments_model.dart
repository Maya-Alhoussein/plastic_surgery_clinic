class AttachmentsModel {
  AttachmentsModel({
      this.success, 
      this.message, 
      this.data, 
      this.meta, 
      this.links,});

  AttachmentsModel.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(ImageEntity.fromJson(v));
      });
    }
    meta = json['meta'];
    links = json['links'];
  }
  bool? success;
  String? message;
  List<ImageEntity>? data;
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

class ImageEntity {
  ImageEntity({
      this.id, 
      this.url,});

  ImageEntity.fromJson(dynamic json) {
    id = json['id'];
    url = json['url'];
  }
  num? id;
  String? url;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['url'] = url;
    return map;
  }

}