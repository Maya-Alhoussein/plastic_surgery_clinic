import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';

import '../../app_themes/themes_view.dart';

class ComplaintScreen extends StatelessWidget {
  const ComplaintScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Get.back();
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                  vertical: screenHeight * 0.02,
                  horizontal: screenWidth * 0.05),
              child: Image.asset(
                "assets/images/consultant.png",
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.05,
                  vertical: screenHeight * 0.01),
              child: Text(
                "We're always looking for ways to improve! How can we enhance your experience with our app or with Dr. Samer Mourad",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.bold,
                    color: Themes.lightButtonColor),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                maxLines: 7,
                minLines: 7,
                decoration: InputDecoration(
                  hintText: 'Write a complaint or a suggestion..',
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 15.sp),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.all(16),
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.03),
            InkWell(
              onTap: () {},
              child: Container(
                width: screenWidth * 0.85,
                height: screenHeight * 0.065,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: Themes.lightThemeColor),
                child: Center(
                  child: Text(
                    "Send",
                    style: TextStyle(
                        color: Themes.white,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold),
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
