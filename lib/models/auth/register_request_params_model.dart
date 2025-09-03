class RegistrationRequestParamsModel {
  late final String gender;
  late final String firstName;
  late final String lastName;
  late final String password;
  late final String passwordConfirmation;
  late final String phone;
  final String birthDate;
  final String? nationalNumber;
  final String? image;
  final List<Report>? reports;

  RegistrationRequestParamsModel({
    required this.gender,
    required this.firstName,
    required this.lastName,
    required this.password,
    required this.passwordConfirmation,
    required this.phone,
    required this.birthDate,
    this.nationalNumber,
    this.image,
     this.reports,
  });

  factory RegistrationRequestParamsModel.fromJson(Map<String, dynamic> json) =>
      RegistrationRequestParamsModel(
        gender: json['gender'] as String,
        firstName: json['first_name'] as String,
        lastName: json['last_name'] as String,
        password: json['password'] as String,
        passwordConfirmation: json['password_confirmation'] as String,
        phone: json['phone'] as String,
        birthDate: json['birth date'] as String,
        nationalNumber: json['national_number'] as String?,
        image: json['image'] as String?,
        reports: (json['report'] as List)
            .map((dynamic report) => Report.fromJson(report))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
    'gender': gender,
    'first_name': firstName,
    'last_name': lastName,
    'password': password,
    'password_confirmation': passwordConfirmation,
    'phone': phone,
    'birth date': birthDate,
    if (nationalNumber != null) 'national_number': nationalNumber,
    if (image != null) 'image': image,
    'report': reports!.map((report) => report.toJson()).toList(),
  };
}

class Report {
  final int commonQuestionId;
  final String answer;

  Report({required this.commonQuestionId, required this.answer});

  factory Report.fromJson(Map<String, dynamic> json) => Report(
    commonQuestionId: json['report[0][common_question_id]'] as int,
    answer: json['report[0] [answer]'] as String,
  );

  Map<String, dynamic> toJson() => {
    'report[0][common_question_id]': commonQuestionId,
    'report[0] [answer]': answer,
  };
}
