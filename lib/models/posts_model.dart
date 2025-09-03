import 'package:graduation_project/models/comment_model.dart';
import 'package:graduation_project/models/reservations_model.dart';

import 'notifications_model.dart';

class PostsModel {
  PostsModel({
    this.success,
    this.message,
    this.data,
    this.meta,
    this.links,
  });

  PostsModel.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(PostData.fromJson(v));
      });
    }
    meta = json['meta'];
    if (json['links'] != null) {
      links = Links.fromJson(json['links']);
    }
  }
  bool? success;
  String? message;
  List<PostData>? data;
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

class PostData {
  PostData({
    this.id,
    this.content,
    this.type,
    this.status,
    this.treatmentId,
    this.patientId,
    this.postableType,
    this.postableId,
    this.createdAt,
    this.updatedAt,
    this.patient,
    this.treatment,
    this.postable,
    this.media,
    this.comments,
    this.hasReaction,
    this.reactionsCount,
  });

  PostData.fromJson(dynamic json) {
    id = json['id'];
    content = json['content'];
    type = json['type'];
    status = json['status'];
    treatmentId = json['treatment_id'];
    patientId = json['patient_id'];
    postableType = json['postable_type'];
    postableId = json['postable_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    reactionsCount = json['reactions_count'] ?? 0;
    hasReaction = json['has_reaction'] ?? false;
    patient =
        json['patient'] != null ? Patient.fromJson(json['patient']) : null;
    treatment = json['treatment'] != null
        ? Treatment.fromJson(json['treatment'])
        : null;
    postable =
        json['postable'] != null ? Postable.fromJson(json['postable']) : null;
    if (json['media'] != null) {
      media = [];
      json['media'].forEach((v) {
        media?.add(Media.fromJson(v));
      });
    }
    if (json['comments'] != null) {
      comments = [];
      json['comments'].forEach((v) {
        comments?.add(Comment.fromJson(v));
      });
    }
  }
  num? id;
  String? content;
  String? type;
  String? status;
  num? treatmentId;
  dynamic patientId;
  String? postableType;
  num? postableId;
  String? createdAt;
  String? updatedAt;
  Patient? patient;
  Treatment? treatment;
  Postable? postable;
  List<Media>? media;
  List<Comment>? comments;
  int? reactionsCount;
  bool? hasReaction;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['content'] = content;
    map['type'] = type;
    map['status'] = status;
    map['treatment_id'] = treatmentId;
    map['patient_id'] = patientId;
    map['postable_type'] = postableType;
    map['postable_id'] = postableId;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['patient'] = patient;
    map['reactions_count'] = reactionsCount;
    map['has_reaction'] = hasReaction;
    if (treatment != null) {
      map['treatment'] = treatment?.toJson();
    }
    if (patient != null) {
      map['patient'] = patient?.toJson();
    }
    if (postable != null) {
      map['postable'] = postable?.toJson();
    }
    if (media != null) {
      map['media'] = media?.map((v) => v.toJson()).toList();
    }
    if (comments != null) {
      map['comments'] = comments?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class Media {
  Media({
    this.id,
    this.url,
  });

  Media.fromJson(dynamic json) {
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

class Postable {
  Postable({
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

  Postable.fromJson(dynamic json) {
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
  num? verified;
  String? userableType;
  num? userableId;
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
  });

  Userable.fromJson(dynamic json) {
    id = json['id'];
  }
  num? id;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    return map;
  }
}
