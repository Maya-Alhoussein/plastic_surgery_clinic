import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:graduation_project/app_themes/themes_view.dart';
import 'package:graduation_project/modules/Profile/profile_controller.dart';

class CustomAppBarActions extends StatelessWidget {
  final ProfileController controller;

  const CustomAppBarActions({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () {},
          icon: Icon(
            Icons.app_registration,
            color: Themes.lightThemeColor,
          ),
        ),
        Padding(
          padding: EdgeInsets.only(right: 10.0.h, left: 5.h),
          child: Container(
            width: 40.w,
            height: 40.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(
                color: Colors.grey,
                width: 5.0.w,
              ),
            ),
            child: InkWell(
              onTap: () async {
                File? imageFile = await controller.pickImage();
                if (imageFile != null) {
                  // Update the image directly here
                  // controller.setImageFile(imageFile);
                }
              },
              child: CircleAvatar(
                backgroundColor: Colors.blueGrey.withOpacity(0.1),
                radius: 20,
                backgroundImage: controller.imageFile != null
                    ? FileImage(controller.imageFile!)
                    : null,
                child: controller.imageFile == null
                    ? Icon(
                        Icons.person,
                        size: 20.sp,
                        color: Themes.lightButtonColor,
                      )
                    : null,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
