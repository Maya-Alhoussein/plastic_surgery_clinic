import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_themes/themes_view.dart';
import 'package:graduation_project/core/constants/app_colors.dart';
import 'package:graduation_project/modules/Profile/edit_profile/edit_profile_controller.dart';
import 'package:graduation_project/modules/signup/presentation/sign_up_3_view.dart';

class EditProfileView extends GetView<EditProfileController> {
  const EditProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.lazyPut(() => EditProfileController());
    return Scaffold(
      appBar: AppBar(),
      bottomNavigationBar: Obx(
        () => MediaQuery.viewInsetsOf(context).bottom != 0 ||
                controller.isLoadingGoals
            ? const SizedBox()
            : Container(
                width: MediaQuery.sizeOf(context).width,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      offset: const Offset(0, -4),
                      blurRadius: 24,
                    )
                  ],
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Obx(
                  () => Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Center(
                        child: controller.isLoading
                            ? const CircularProgressIndicator()
                            : ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: Themes.lightThemeColor,
                                    fixedSize: Size.fromWidth(
                                        MediaQuery.sizeOf(context).width)),
                                onPressed: controller.updateProfile,
                                child: const Text('Update'),
                              ),
                      ),
                    ],
                  ),
                ),
              ),
      ),
      body: Obx(
        () => controller.isLoadingGoals
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Form(
                  key: controller.formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: SizedBox(
                          width: 88,
                          height: 88,
                          child: Stack(
                            children: [
                              Obx(
                                () => Container(
                                  width: 88,
                                  height: 88,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(50),
                                    child: controller.imagePath.isNotEmpty
                                        ? Image.file(
                                            File(controller.imagePath),
                                            fit: BoxFit.cover,
                                          )
                                        : CachedNetworkImage(
                                            imageUrl: controller
                                                    .appController.user.image ??
                                                'https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_640.png',
                                            fit: BoxFit.cover,
                                          ),
                                  ),
                                ),
                              ),
                              Align(
                                alignment: AlignmentDirectional.bottomEnd,
                                child: GestureDetector(
                                  onTap: controller.getImage,
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: const BoxDecoration(
                                      color: AppColors.primary,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.edit,
                                      color: AppColors.white,
                                      size: 20,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 10.h),
                      const Text('First Name'),
                      SizedBox(height: 10.h),
                      TextFormField(
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                        controller: controller.firstNameController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'this filed is required';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 10.h),
                      const Text('Last Name'),
                      SizedBox(height: 10.h),
                      TextFormField(
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                        controller: controller.lastNameController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'this filed is required';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 10.h),
                      const Text('Gender'),
                      SizedBox(height: 10.h),
                      DropdownButtonFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'this filed is required';
                          }
                          return null;
                        },
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'male',
                            child: Text(
                              'Male',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          DropdownMenuItem(
                            value: 'female',
                            child: Text(
                              'Female',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          )
                        ],
                        value: controller.gender,
                        onChanged: (value) {
                          controller.gender = value;
                        },
                      ),
                      SizedBox(height: 10.h),
                      const Text('Birthday'),
                      SizedBox(height: 10.h),
                      TextFormField(
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                        controller: controller.birthdayController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'this filed is required';
                          }
                          return null;
                        },
                        readOnly: true,
                        onTap: () async {
                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(1900),
                            lastDate: DateTime(2101),
                          );
                          if (pickedDate != null) {
                            controller.birthdayController.text =
                                pickedDate.toString().substring(0, 10);
                          }
                        },
                      ),
                      SizedBox(height: 10.h),
                      const Text('National Number'),
                      SizedBox(height: 10.h),
                      TextFormField(
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                        controller: controller.nationalNumberController,
                        keyboardType: TextInputType.number,
                        readOnly: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'this filed is required';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 10.h),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.only(bottom: 10.h),
                        itemBuilder: (context, index) => Obx(
                          () => CheckboxListTile(
                            value: controller.goalsIds
                                .contains(controller.data[index].id),
                            onChanged: (value) {
                              controller.onChangeGoalsValue(
                                  value ?? false, index);
                            },
                            title: Wrap(
                              children: [
                                Text(
                                  controller.data[index].name ?? '',
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Get.dialog(ReadMoreDialog(
                                      treatment:
                                          controller.data[index].treatment!,
                                    ));
                                  },
                                  child: const Text(
                                    'read more...',
                                    style: TextStyle(
                                      color: AppColors.blue,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        itemCount: controller.data.length,
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
