import 'package:flutter/cupertino.dart';
import 'package:graduation_project/modules/signup/data/models/user_entity.dart';

import '../../../../core/datasourse/remote/end_points.dart';
import '../../../../core/datasourse/remote/requests_helper.dart';
import '../../../../core/enums/enums.dart';
import '../../../../models/auth/user_model.dart';

class SignUpRepository {
  Future<UserModel> signUp(UserEntity user) async {
    // print("hello");
    var response = await RequestsHelper.sendRequest(
      type: RequestType.post,
      url: Urls.signUpPatients,
      data: user.toJson(),
    );
    debugPrint(response.toString());
    return UserModel.fromJson(response);
  }
}
