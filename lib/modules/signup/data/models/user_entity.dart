class UserEntity {
  String? gender;
  String? firstName;
  String? lastName;
  String? password;
  String? passwordConfirmation;
  String? phone;
  String? birthDate;
  String? nationalNumber;
  String? fcmToken;
  List<Report>? report;
  List<int>? goals;

  // String? roles;
  UserEntity({
    this.gender,
    this.firstName,
    this.lastName,
    this.password,
    this.passwordConfirmation,
    this.phone,
    this.birthDate,
    this.nationalNumber,
    this.report,
    this.fcmToken,
    this.goals,
    // this.roles,
  });

  UserEntity.fromJson(dynamic json) {
    gender = json['gender'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    password = json['password'];
    passwordConfirmation = json['password_confirmation'];
    phone = json['phone'];
    birthDate = json['birth_date'];
    nationalNumber = json['national_number'];
    if (json['report'] != null) {
      report = [];
      json['report'].forEach((v) {
        report?.add(Report.fromJson(v));
      });
    }
    // roles = json['roles[0]'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['gender'] = gender;
    map['first_name'] = firstName;
    map['last_name'] = lastName;
    map['password'] = password;
    map['password_confirmation'] = passwordConfirmation;
    map['phone'] = phone;
    map['birth_date'] = birthDate;
    map['national_number'] = nationalNumber;
    map['device_token'] = fcmToken;
    if (report != null) {
      map['report'] = report?.map((v) => v.toJson()).toList();
    }
    if (goals != null) {
      map['goals'] = goals!;
    }
    // map['roles[0]'] = roles;
    return map;
  }
}

class Report {
  Report({
    this.commonQuestionId,
    this.answer,
  });

  Report.fromJson(dynamic json) {
    commonQuestionId = json['common_question_id'];
    answer = json['answer'];
  }

  String? commonQuestionId;
  String? answer;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['common_question_id'] = commonQuestionId;
    map['answer'] = answer;
    return map;
  }
}
