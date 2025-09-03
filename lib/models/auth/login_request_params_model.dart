class LoginParamsRequestModel {
  LoginParamsRequestModel({
    required this.phone,
    required this.password,
  });

  final String? phone;
  final String? password;

  factory LoginParamsRequestModel.fromJson(Map<String, dynamic> json){
    return LoginParamsRequestModel(
      phone: json["phone"],
      password: json["password"],
    );
  }

  Map<String, dynamic> toJson() => {
    "phone": phone,
    "password": password,
  };

  @override
  String toString(){
    return "$phone, $password, ";
  }
}
