import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graduation_project/models/notifications_model.dart';
import 'package:graduation_project/modules/notifications/notification_controller.dart';
import 'package:iconly/iconly.dart';
import 'package:intl/intl.dart';

import '../../app_themes/themes_view.dart';

class NotificationsView extends GetView<NotificationController> {
  const NotificationsView({super.key});

  // Define a list of colors for the icons

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(
            Icons.arrow_back,
            color: Themes.lightButtonColor,
          ),
        ),
        title: Text(
          'Notifications',
          style: TextStyle(
              color: Themes.lightThemeColor, fontSize: screenWidth * 0.05),
          textAlign: TextAlign.center,
        ),
      ),
      body: Obx(
        () => controller.isLoading
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : RefreshIndicator(
                onRefresh: () async => {
                  controller.getNotifications(),
                  controller.homeController.getNotificationCount()
                },
                child: ListView.builder(
                  padding: const EdgeInsets.only(bottom: 20),
                  controller: controller.scrollController,
                  itemBuilder: (context, index) {
                    if (index == controller.notifications.length) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    return NotificationItem(
                      index: index,
                      data: controller.notifications[index],
                    );
                  },
                  itemCount: controller.isLoadingPaginate
                      ? controller.notifications.length + 1
                      : controller.notifications.length,
                ),
              ),
      ),
    );
  }
}

class NotificationItem extends StatelessWidget {
  final Data data;
  final int index;

  const NotificationItem({required this.data, required this.index, super.key});

  @override
  Widget build(BuildContext context) {
    final List<Color> iconColors = [
      Colors.redAccent,
      Colors.blueAccent,
      Colors.greenAccent,
      Colors.orangeAccent,
      Colors.purpleAccent,
      Colors.yellowAccent,
      Colors.tealAccent,
      Colors.pinkAccent,
      Colors.cyanAccent,
      Colors.amberAccent,
    ];
    int colorIndex = (index ~/ 3) % iconColors.length;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 2,
            offset: const Offset(0, 3), // changes position of shadow
          ),
        ],
      ),
      child: ListTile(
        leading: Container(
          width: 40.0,
          height: 40.0,
          decoration: BoxDecoration(
            color: iconColors[colorIndex],
            borderRadius: BorderRadius.circular(30.0),
          ),
          child: const Icon(
            IconlyBold.notification,
            color: Colors.white,
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 6),
            Text(
              data.title ?? "",
              style: TextStyle(
                color: Themes.lightButtonColor,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              data.body ?? "",
              style: TextStyle(
                color: Themes.lightButtonColor,
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              DateFormat('dd/MM/yyyy').add_jm().format(
                  DateTime.parse(data.createdAt ?? DateTime.now().toString())),
              style: TextStyle(
                  color: Themes.lightThemeColor,
                  fontSize: 12,
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
