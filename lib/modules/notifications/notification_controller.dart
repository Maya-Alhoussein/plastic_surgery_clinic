import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graduation_project/core/datasourse/remote/end_points.dart';
import 'package:graduation_project/core/datasourse/remote/requests_helper.dart';
import 'package:graduation_project/core/enums/enums.dart';
import 'package:graduation_project/modules/home_page/home_controller.dart';

import '../../models/notifications_model.dart';

class NotificationController extends GetxController {
  final ScrollController scrollController = ScrollController();
  final homeController = Get.find<HomeController>();
  final RxBool _isLoading = false.obs;
  final RxBool _isLoadingPaginate = false.obs;
  NotificationsModel model = NotificationsModel();
  final RxList<Data> _notifications = <Data>[].obs;
  int page = 1;

  bool get isLoading => _isLoading.value;

  bool get isLoadingPaginate => _isLoadingPaginate.value;

  List<Data> get notifications => _notifications;

  set isLoading(value) => _isLoading.value = value;

  set isLoadingPaginate(value) => _isLoadingPaginate.value = value;

  set notifications(List<Data> value) => _notifications.value = value;

  getNotifications({bool isPaginate = false}) async {
    if (isPaginate) {
      isLoadingPaginate = true;
    } else {
      isLoading = true;
      notifications.clear();
      page = 1;
    }
    try {
      var response = await RequestsHelper.sendRequest(
        type: RequestType.get,
        withAuthentication: true,
        url: Urls.getNotification,
        queryParameter: {
          'page': page,
        },
      );
      model = NotificationsModel.fromJson(response);
      notifications.addAll(model.data ?? []);

      await markAsRead();
      await homeController.getNotificationCount();
      page++;
      isLoading = false;
      isLoadingPaginate = false;
    } catch (e) {
      if (e is CustomErrorException) {
        Get.snackbar(
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.redAccent,
            "error",
            e.message);
      } else {
        print(e.toString());
      }

      isLoading = false;
      isLoadingPaginate = false;
    }
  }

  markAsRead() async {
    try {
      await RequestsHelper.sendRequest(
        type: RequestType.put,
        url: Urls.markNotificationRead,
        withAuthentication: true,
      );
    } catch (e) {
      print(e.toString());
    }
  }

  @override
  void onInit() async {
    await getNotifications();

    scrollController.addListener(() async {
      if (scrollController.offset ==
          scrollController.position.maxScrollExtent) {
        if (model.links?.next != null) {
          if (!isLoadingPaginate) {
            await getNotifications(isPaginate: true);
          }
        }
      }
    });
    super.onInit();
  }
}
