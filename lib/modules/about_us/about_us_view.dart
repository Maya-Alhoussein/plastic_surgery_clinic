import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_themes/themes_view.dart';
import 'package:graduation_project/modules/about_us/about_us_controller.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutUsView extends StatefulWidget {
  const AboutUsView({super.key});

  @override
  State<AboutUsView> createState() => AboutUsViewState();
}

class AboutUsViewState extends State<AboutUsView> {
  final AboutUsController controller = Get.put(AboutUsController());

  @override
  void initState() {
    super.initState();
    controller.getSetting().then((value) {
      controller.settings.value = value.data?.settings ?? [];
      controller.workingDays.value = value.data?.workingDays ?? [];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: ScreenUtil().setWidth(20),
            vertical: ScreenUtil().setHeight(20)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Center(
              child: Text(
                'Welcome to our clinic',
                style: Theme.of(context)
                    .primaryTextTheme
                    .displayLarge
                    ?.copyWith(fontSize: 20.sp),
              ),
            ),
            SizedBox(
              height: 0.3.sh,
              child: Center(
                  child: Image.asset(
                'assets/images/doc.png',
              )),
            ),
            Row(
              children: [
                const Icon(Icons.schedule_outlined),
                SizedBox(
                  width: 4.w,
                ),
                Text('Our working days :',
                    style: Theme.of(context)
                        .primaryTextTheme
                        .displayLarge
                        ?.copyWith(fontSize: 15.sp)),
              ],
            ),
            SizedBox(
              height: 10.h,
            ),
            Obx(() {
              if (controller.isLoading.value) {
                return const Center(
                    child: Padding(
                  padding: EdgeInsets.all(20.0),
                  child: CircularProgressIndicator(),
                ));
              }
              return Expanded(
                child: ListView.separated(
                  separatorBuilder: (context, index) => SizedBox(
                    height: 10.h,
                  ),
                  itemCount: controller.workingDays.length,
                  itemBuilder: (context, index) => Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: Get.isDarkMode
                            ? Colors.grey[600]
                            : Colors.grey[200]),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 10.w, vertical: 15.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(controller.workingDays[index].day ?? "",
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .displayLarge
                                  ?.copyWith(
                                      fontSize: 15.sp,
                                      color: Get.isDarkMode
                                          ? Themes.darkButtonColor
                                          : Themes.lightThemeColor)),
                          Text(
                              '${controller.workingDays[index].from}_ ${controller.workingDays[index].to}',
                              style: Theme.of(context)
                                  .primaryTextTheme
                                  .displayLarge
                                  ?.copyWith(
                                      fontSize: 12.sp, color: Themes.black)),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 15),
            GestureDetector(
              onTap: () {},
              child: Container(
                color: Colors.grey.withOpacity(0.1),
                padding: EdgeInsets.symmetric(vertical: 16.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Contact Us'.tr,
                      style: TextStyle(fontSize: 18.sp, color: Colors.red),
                    ),
                    SizedBox(width: 3.w),
                    const Icon(Icons.ads_click, color: Colors.red),
                  ],
                ),
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: 80,
              curve: Curves.easeInOut,
              child: Obx(
                () => controller.isLoading.value == true
                    ? const SizedBox()
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: List.generate(
                          controller.settings.length,
                          (index) {
                            if (controller.settings[index].key == 'instagram') {
                              return IconButton(
                                onPressed: () async {
                                  if (controller.settings[index].value !=
                                      null) {
                                    final url = Uri.parse(
                                        controller.settings[index].value!);
                                    if (await canLaunchUrl(url)) {
                                      launchUrl(url);
                                    }
                                  }
                                },
                                icon: const Icon(
                                  FontAwesomeIcons.instagram,
                                  size: 30,
                                ),
                              );
                            }
                            if (controller.settings[index].key == 'phone') {
                              return IconButton(
                                onPressed: () async {
                                  if (controller.settings[index].value !=
                                      null) {
                                    final url = Uri(
                                        path: controller.settings[index].value!,
                                        scheme: 'tel');
                                    if (await canLaunchUrl(url)) {
                                      launchUrl(url);
                                    }
                                  }
                                },
                                icon: const Icon(
                                  FontAwesomeIcons.phone,
                                  size: 25,
                                ),
                              );
                            }
                            if (controller.settings[index].key == 'whatsApp') {
                              return IconButton(
                                onPressed: () async {
                                  if (controller.settings[index].value !=
                                      null) {
                                    final url = Uri.parse(
                                        'https://wa.me/${controller.settings[index].value!}');
                                    if (await canLaunchUrl(url)) {
                                      launchUrl(url);
                                    }
                                  }
                                },
                                icon: const Icon(
                                  FontAwesomeIcons.whatsapp,
                                  size: 30,
                                ),
                              );
                            }
                            if (controller.settings[index].key == 'facebook') {
                              return IconButton(
                                onPressed: () async {
                                  if (controller.settings[index].value !=
                                      null) {
                                    final url = Uri.parse(
                                        controller.settings[index].value!);
                                    if (await canLaunchUrl(url)) {
                                      launchUrl(url);
                                    }
                                  }
                                },
                                icon: const Icon(
                                  FontAwesomeIcons.facebook,
                                  size: 30,
                                ),
                              );
                            }
                            return const SizedBox();
                          },
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
