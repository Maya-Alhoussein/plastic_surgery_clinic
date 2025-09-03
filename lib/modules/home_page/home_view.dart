import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_controller.dart';
import 'package:graduation_project/app_themes/themes_view.dart';
import 'package:graduation_project/core/constants/app_colors.dart';
import 'package:graduation_project/core/constants/app_image.dart';
import 'package:graduation_project/modules/home_page/ai_image_page.dart';

import 'package:graduation_project/modules/home_page/home_controller.dart';
import 'package:graduation_project/modules/home_page/posts_widget.dart';
import 'package:graduation_project/modules/notifications/notification_binding.dart';
import 'package:graduation_project/modules/notifications/notifications_view.dart';
import 'package:graduation_project/modules/posts/posts_view.dart';
import 'package:graduation_project/modules/treatments/treatments_details/treatments_details_view.dart';
import 'package:story_view/controller/story_controller.dart';
import 'package:story_view/widgets/story_view.dart';
import '../../widgets/Notification.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.lazyPut(() => HomeController());
    return Scaffold(
      appBar: AppBar(
        leading: Center(
          child: InkWell(
            onTap: () {
              Get.to(const NotificationsView(), binding: NotificationBinding());
            },
            child: Obx(
              () => NotificationIconShape(
                iconData: Icons.notifications_none_rounded,
                iconColor: Get.isDarkMode ? Themes.white : Themes.black,
                iconSize: 32.0.sp,
                text: controller.notificationCount.toString(),
                textColor: Themes.black,
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: GestureDetector(
        onTap: () => Get.to(() => const AiImagePage()),
        child: Container(
          width: 60,
          height: 60,
          padding: const EdgeInsets.all(15),
          decoration: const BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),
          child: SvgPicture.asset(AppImages.ai),
        ),
      ),
      body: Obx(
        () => RefreshIndicator(
          onRefresh: () async => controller.getHome(),
          child: ListView(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Row(
                        children: [
                          Flexible(
                            child: Obx(
                              () => Text(
                                'Hello, ${Get.find<AppController>().user.fullName} !',
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .displayLarge
                                    ?.copyWith(
                                      color: Get.isDarkMode
                                          ? Themes.white
                                          : Themes.lightButtonColor,
                                      fontSize: 20.sp,
                                    ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Image.asset(
                            'assets/images/img_1.png',
                            height: 20.h,
                            width: 20.w,
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        if (controller.stories.isNotEmpty) {
                          List<StoryItem> storyItems =
                              controller.stories.map((story) {
                            return StoryItem.pageImage(
                                url: story['media'],
                                caption: Text(
                                  story['text'],
                                  style: const TextStyle(
                                      fontSize: 18, color: Colors.white),
                                ),
                                controller: StoryController(),
                                duration: const Duration(seconds: 5));
                          }).toList();
                          Get.to(() => StoryPageView(storyItems: storyItems));
                        }
                      },
                      child: Obx(
                        () => Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: controller.stories.isNotEmpty
                                  ? AppColors.blue
                                  : Colors.transparent,
                              width: 6,
                              strokeAlign: BorderSide.strokeAlignOutside,
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(50),
                            child: CachedNetworkImage(
                              imageUrl: Get.find<AppController>().user.image ??
                                  'https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_640.png',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ),
                    // AddStoryWidget(),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 7.h),
                child: GestureDetector(
                  onTap: () {},
                  child: controller.isLoading
                      ? SizedBox(
                          height: 150.h,
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ))
                      : CarouselSlider(
                          items: controller.sliders
                              .map((item) => Card(
                                    color: Colors.white,
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(30)),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(30),
                                      child: CachedNetworkImage(
                                        imageUrl: item.image ?? "",
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ))
                              .toList(),
                          options:
                              CarouselOptions(height: 160.0.h, autoPlay: true),
                        ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 7.h),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Recommendations for you',
                        style: Theme.of(context)
                            .primaryTextTheme
                            .displayLarge
                            ?.copyWith(
                                color: Get.isDarkMode
                                    ? Themes.white
                                    : Themes.lightButtonColor,
                                fontSize: 15.sp)),
                    SizedBox(height: 8.h),
                    if (controller.isLoading)
                      const Center(
                        child: CircularProgressIndicator(),
                      )
                    else ...[
                      if (controller.dataMiningModel.data != null &&
                          controller.dataMiningModel.data!.isNotEmpty)
                        SingleChildScrollView(
                          child: Row(
                            children: List.generate(
                              controller.dataMiningModel.data!.length,
                              (index) {
                                return InkWell(
                                  onTap: () => Get.to(TreatmentDetailsView(
                                      treatment: controller
                                          .dataMiningModel.data![index])),
                                  child: Column(
                                    children: [
                                      Container(
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                        ),
                                        height: 90.h,
                                        width: 90.w,
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(45),
                                          child: CachedNetworkImage(
                                            imageUrl: controller.dataMiningModel
                                                    .data?[index].icon ??
                                                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTIgp6aJcoa9_mornRyWV1vDfEVlkN9mPImV4x-uz1XYQ&s',
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        height: 4.h,
                                      ),
                                      Text(
                                        controller.dataMiningModel.data?[index]
                                                .name ??
                                            "",
                                        style: TextStyle(
                                            color: Get.isDarkMode
                                                ? Themes.white
                                                : Themes.black),
                                        maxLines: 2,
                                      )
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                    ],
                    SizedBox(height: 10.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Posts from doctor',
                            style: Theme.of(context)
                                .primaryTextTheme
                                .displayLarge
                                ?.copyWith(
                                    color: Get.isDarkMode
                                        ? Themes.white
                                        : Themes.lightButtonColor,
                                    fontSize: 20.sp)),
                        TextButton(
                            onPressed: () {
                              Get.to(const PostsView());
                            },
                            child: const Text('view all'))
                      ],
                    ),
                    SizedBox(height: 10.h),
                    // PostCard
                    const PostsWidget()
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class StoryPageView extends StatelessWidget {
  final List<StoryItem> storyItems;

  const StoryPageView({super.key, required this.storyItems});

  @override
  Widget build(BuildContext context) {
    final controller = StoryController();

    return Scaffold(
      body: StoryView(
        storyItems: storyItems,
        controller: controller,
        repeat: false,
        onComplete: () {
          Navigator.pop(context);
        },
      ),
    );
  }
}
