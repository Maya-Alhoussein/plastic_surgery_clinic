

class Patient {
  Patient({
      this.id, 
      this.birthDate, 
      this.nationalNumber, 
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

  Patient.fromJson(dynamic json) {
    id = json['id'];
    birthDate = json['birth_date'];
    nationalNumber = json['national_number'];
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
  num? id;
  String? birthDate;
  String? nationalNumber;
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
    map['id'] = id;
    map['birth_date'] = birthDate;
    map['national_number'] = nationalNumber;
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
      this.nationalNumber,});

  Userable.fromJson(dynamic json) {
    id = json['id'];
    birthDate = json['birth_date'];
    nationalNumber = json['national_number'];
  }
  num? id;
  String? birthDate;
  String? nationalNumber;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['birth_date'] = birthDate;
    map['national_number'] = nationalNumber;
    return map;
  }

}