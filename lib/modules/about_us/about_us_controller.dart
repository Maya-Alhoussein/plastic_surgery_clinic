import 'package:get/get.dart';

import 'package:graduation_project/models/settings_model.dart';

import '../../core/datasourse/remote/end_points.dart';
import '../../core/datasourse/remote/requests_helper.dart';
import '../../core/enums/enums.dart';

class AboutUsController extends GetxController
     {

RxList<Settings> settings=RxList([]);
RxList<WorkingDays> workingDays=RxList([]);
       RxBool isLoading=false.obs;


  Future<SettingsModel> getSetting() async {
    isLoading.value=true;
    var response = await RequestsHelper.sendRequest(
        withAuthentication: true, type: RequestType.get, url: Urls.getSettings,

    );
    isLoading.value=false;

    return SettingsModel.fromJson(response);
  }


}
