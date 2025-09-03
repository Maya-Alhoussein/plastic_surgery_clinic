import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_themes/themes_view.dart';

class OffersView extends StatelessWidget {
  const OffersView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 50),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text('Offers',
                style: Theme.of(context)
                    .primaryTextTheme
                    .displayLarge
                    ?.copyWith(
                        color: Get.isDarkMode
                            ? Themes.white
                            : Themes.lightButtonColor,
                        fontSize: 30)),
            const SizedBox(height: 20),
            Stack(
              children: [
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      border:
                          Border.all(color: Themes.lightThemeColor, width: 2)),
                  child: Row(
                    children: [
                      Stack(
                        children: [
                          Container(
                            height: 210,
                            width: 85,
                            decoration: BoxDecoration(
                                color: Get.isDarkMode
                                    ? Themes.darkThemeColor
                                    : Themes.lightThemeColor,
                                borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(30),
                                    bottomLeft: Radius.circular(30))),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Image.asset(
                                'assets/images/discount.png',
                                height: 50,
                                width: 50,
                                color: Get.isDarkMode
                                    ? Themes.white
                                    : Themes.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Text('sale 20% on botox till 25th april',
                          maxLines: 2,
                          style: Theme.of(context)
                              .primaryTextTheme
                              .displayLarge
                              ?.copyWith(
                                color: Get.isDarkMode
                                    ? Themes.white
                                    : Themes.black,
                                fontSize: 15,
                              )),
                    ],
                  ),
                ),
                const Align(
                    alignment: Alignment.topRight,
                    child: CircleAvatar(
                      backgroundColor: Colors.red,
                      child: Text('20%'),
                    ))
              ],
            )
          ],
        ),
      ),
    );
  }
}
