class NotificationsModel {
  NotificationsModel({
    this.success,
    this.message,
    this.data,
    this.meta,
    this.links,
  });

  NotificationsModel.fromJson(dynamic json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = [];
      json['data'].forEach((v) {
        data?.add(Data.fromJson(v));
      });
    }
    meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
    links = json['links'] != null ? Links.fromJson(json['links']) : null;
  }
  bool? success;
  String? message;
  List<Data>? data;
  Meta? meta;
  Links? links;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    map['message'] = message;
    if (data != null) {
      map['data'] = data?.map((v) => v.toJson()).toList();
    }
    if (meta != null) {
      map['meta'] = meta?.toJson();
    }
    if (links != null) {
      map['links'] = links?.toJson();
    }
    return map;
  }
}

class Links {
  Links({
    this.first,
    this.last,
    this.prev,
    this.next,
  });

  Links.fromJson(dynamic json) {
    first = json['first'];
    last = json['last'];
    prev = json['prev'];
    next = json['next'];
  }
  String? first;
  String? last;
  dynamic prev;
  dynamic next;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['first'] = first;
    map['last'] = last;
    map['prev'] = prev;
    map['next'] = next;
    return map;
  }
}

class Meta {
  Meta({
    this.currentPage,
    this.from,
    this.lastPage,
    this.links,
    this.path,
    this.perPage,
    this.to,
    this.total,
  });

  Meta.fromJson(dynamic json) {
    currentPage = json['current_page'];
    from = json['from'];
    lastPage = json['last_page'];
    if (json['links'] != null) {
      links = [];
      json['links'].forEach((v) {
        links?.add(Links.fromJson(v));
      });
    }
    path = json['path'];
    perPage = json['per_page'];
    to = json['to'];
    total = json['total'];
  }
  int? currentPage;
  int? from;
  int? lastPage;
  List<Links>? links;
  String? path;
  int? perPage;
  int? to;
  int? total;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['current_page'] = currentPage;
    map['from'] = from;
    map['last_page'] = lastPage;
    if (links != null) {
      map['links'] = links?.map((v) => v.toJson()).toList();
    }
    map['path'] = path;
    map['per_page'] = perPage;
    map['to'] = to;
    map['total'] = total;
    return map;
  }
}

// class Links {
//   Links({
//       this.url,
//       this.label,
//       this.active,});
//
//   Links.fromJson(dynamic json) {
//     url = json['url'];
//     label = json['label'];
//     active = json['active'];
//   }
//   dynamic url;
//   String? label;
//   bool? active;
//
//   Map<String, dynamic> toJson() {
//     final map = <String, dynamic>{};
//     map['url'] = url;
//     map['label'] = label;
//     map['active'] = active;
//     return map;
//   }
//
// }

class Data {
  Data({
    this.id,
    this.title,
    this.body,
    this.type,
    this.extra,
    this.read,
    this.createdAt,
  });

  Data.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
    body = json['body'];
    type = json['type'];
    createdAt = json['created_at'];
    // if (json['extra'] != null) {
    //   extra = [];
    //   json['extra'].forEach((v) {
    //     extra?.add(Dynamic.fromJson(v));
    //   });
    // }
    read = json['read'];
  }
  int? id;
  String? title;
  String? body;
  String? type;
  List<dynamic>? extra;
  int? read;
  String? createdAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['title'] = title;
    map['body'] = body;
    map['type'] = type;
    if (extra != null) {
      map['extra'] = extra?.map((v) => v.toJson()).toList();
    }
    map['read'] = read;
    map['created_at'] = createdAt;
    return map;
  }
}
