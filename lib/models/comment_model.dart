

import 'package:graduation_project/models/posts_model.dart';

class Comment {
  Comment({
      this.id, 
      this.content, 
      this.commentableType, 
      this.commentableId, 
      this.postId, 
      this.createdAt, 
      this.updatedAt, 
      this.media, 
      this.commentable,});

  Comment.fromJson(dynamic json) {
    id = json['id'];
    content = json['content'];
    commentableType = json['commentable_type'];
    commentableId = json['commentable_id'];
    postId = json['post_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    if (json['media'] != null) {
      media = [];
      json['media'].forEach((v) {
        media?.add(Media.fromJson(v));
      });
    }
    commentable = json['commentable'] != null ? Commentable.fromJson(json['commentable']) : null;
  }
  num? id;
  String? content;
  String? commentableType;
  num? commentableId;
  num? postId;
  String? createdAt;
  String? updatedAt;
  List<Media>? media;
  Commentable? commentable;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['content'] = content;
    map['commentable_type'] = commentableType;
    map['commentable_id'] = commentableId;
    map['post_id'] = postId;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    if (media != null) {
      map['media'] = media?.map((v) => v.toJson()).toList();
    }
    if (commentable != null) {
      map['commentable'] = commentable?.toJson();
    }
    return map;
  }

}

class Commentable {
  Commentable({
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

  Commentable.fromJson(dynamic json) {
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
      this.id,});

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