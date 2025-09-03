class StoriesModel {
  StoriesModel({
      this.success, 
      this.message, 
      this.data, 
      this.meta, 
      this.links,});

  StoriesModel.fromJson(dynamic json) {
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
      this.stories, 
      this.creator,});

  Data.fromJson(dynamic json) {
    if (json['stories'] != null) {
      stories = [];
      json['stories'].forEach((v) {
        stories?.add(Stories.fromJson(v));
      });
    }
    creator = json['creator'] != null ? Creator.fromJson(json['creator']) : null;
  }
  List<Stories>? stories;
  Creator? creator;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (stories != null) {
      map['stories'] = stories?.map((v) => v.toJson()).toList();
    }
    if (creator != null) {
      map['creator'] = creator?.toJson();
    }
    return map;
  }

}

class Creator {
  Creator({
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
      this.userable,});

  Creator.fromJson(dynamic json) {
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
    userable = json['userable'] != null ? Userable.fromJson(json['userable']) : null;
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
      this.id,});

  Userable.fromJson(dynamic json) {
    id = json['id'];
  }
  int? id;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    return map;
  }

}

class Stories {
  Stories({
      this.id, 
      this.link, 
      this.text, 
      this.availableDuration, 
      this.createdAt, 
      this.updatedAt, 
      this.media,});

  Stories.fromJson(dynamic json) {
    id = json['id'];
    link = json['link'];
    text = json['text'];
    availableDuration = json['available_duration'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    media = json['media'];
  }
  int? id;
  String? link;
  String? text;
  String? availableDuration;
  String? createdAt;
  String? updatedAt;
  String? media;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['link'] = link;
    map['text'] = text;
    map['available_duration'] = availableDuration;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['media'] = media;
    return map;
  }

}