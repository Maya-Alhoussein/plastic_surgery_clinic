import 'package:graduation_project/core/datasourse/local/local_cash_keys.dart';

import '../datasourse/local/shared_prefrences_helper.dart';

class AppConst{
  static String language = SharedPreferencesHelper.containsKey(PrefKeys.language)
      ? SharedPreferencesHelper.getData(key: PrefKeys.language)
      : 'en';
}

