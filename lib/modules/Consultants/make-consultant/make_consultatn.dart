import 'dart:io';
import 'package:dio/dio.dart' as dio;
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_controller.dart';
import 'package:graduation_project/core/constants/app_colors.dart';
import 'package:graduation_project/core/constants/app_string.dart';
import 'package:graduation_project/core/utils/widgets/custom_textfield.dart';
import 'package:graduation_project/models/reservations_model.dart';
import 'package:image_picker/image_picker.dart';

import '../../../app_themes/themes_view.dart';
import '../../../core/datasourse/remote/end_points.dart';
import '../../../core/datasourse/remote/requests_helper.dart';
import '../../../core/enums/enums.dart';

class MakeConsultants extends StatefulWidget {
  const MakeConsultants({super.key});

  @override
  State<MakeConsultants> createState() => _MakeConsultantsState();
}

class _MakeConsultantsState extends State<MakeConsultants> {
  bool isLoading = false;
  bool isLoadingCreate = false;
  bool isUnknown = false;
  List<Treatment> treatments = [];
  List<String> images = [];

  _getTreatments() async {
    setState(() {
      isLoading = true;
    });
    try {
      var response = await RequestsHelper.sendRequest(
        type: RequestType.get,
        withAuthentication: true,
        url: Urls.getTreatments,
      );

      List test = response['data'];

      for (var element in test) {
        treatments.add(Treatment(
            id: element['id'],
            name: element['name'],
            description: element['description'],
            type: element['type']));
      }

      setState(() {
        isLoading = false;
      });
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

      setState(() {
        isLoading = false;
      });
    }
  }

  _createConsulting() async {
    if (selectedTreatment != null) {
      setState(() {
        isLoadingCreate = true;
      });
      try {
        dio.FormData formData = dio.FormData();

        formData.fields
            .add(MapEntry("treatment_id", selectedTreatment.toString()));
        formData.fields.add(MapEntry("unknown", isUnknown ? "1" : "0"));
        if (descriptionController.text.isNotEmpty) {
          formData.fields.add(MapEntry("content", descriptionController.text));
        }
        if (images.isNotEmpty) {
          for (int i = 0; i < images.length; i++) {
            formData.files.add(MapEntry("attachments[$i]",
                await dio.MultipartFile.fromFile(images[i])));
          }
        }

        var response = await RequestsHelper.sendRequest(
          type: RequestType.post,
          withAuthentication: true,
          url: Urls.createConsulting,
          data: formData,
        );
        Get.back();
        Get.snackbar("success", "success add consulting");

        setState(() {
          isLoadingCreate = false;
        });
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

        setState(() {
          isLoadingCreate = false;
        });
      }
    } else {
      Get.snackbar(
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
          "error",
          "please select treatment first");
    }
  }

  @override
  void initState() {
    _getTreatments();
    super.initState();
  }

  int? selectedTreatment;
  TextEditingController descriptionController = TextEditingController();
  ImagePicker picker = ImagePicker();
  XFile? image;

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back, color: Themes.lightButtonColor),
        ),
        title: Text(
          "Write your consultant",
          style: TextStyle(
              color: Themes.lightThemeColor, fontSize: screenWidth * 0.04),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: screenHeight * 0.03),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Themes.lightThemeColor,
                  ),
                ),
                child: DropdownButton<int>(
                  borderRadius: BorderRadius.circular(20),
                  padding: const EdgeInsets.all(4),
                  underline: const SizedBox(),
                  isExpanded: true,
                  value: selectedTreatment,
                  hint: Text(
                    'Choose treatment you want to ask about',
                    style: TextStyle(
                        color: Themes.lightButtonColor,
                        fontSize: screenWidth * 0.035),
                  ),
                  onChanged: (newValue) {
                    selectedTreatment = newValue!;
                    setState(() {});
                  },
                  items: treatments
                      .map((e) => DropdownMenuItem(
                          value: e.id, child: Text(e.name ?? '')))
                      .toList(),
                ),
              ),
              SizedBox(height: screenHeight * 0.03),
              CustomTextField(
                controller: descriptionController,
                maxLines: null,
                labelText: 'Description..',
                minLines: 5,
              ),
              SizedBox(height: screenHeight * 0.03),
              // InkWell(
              //   onTap: () async {
              //     image = await picker.pickImage(source: ImageSource.gallery);
              //     setState(() {
              //       // Update UI
              //     });
              //   },
              //   child: Container(
              //     width: double.infinity,
              //     height: screenHeight * 0.25,
              //     decoration: BoxDecoration(
              //       borderRadius: BorderRadius.circular(20),
              //       color: Colors.transparent,
              //       border: Border.all(
              //         color: Themes.lightThemeColor,
              //       ),
              //     ),
              //     child: image == null
              //         ? Column(
              //             mainAxisAlignment: MainAxisAlignment.center,
              //             children: [
              //               Text(
              //                 "Upload a photo you want",
              //                 style: TextStyle(
              //                     color: Themes.lightButtonColor,
              //                     fontSize: screenWidth * 0.035),
              //               ),
              //               Icon(Icons.drive_folder_upload,
              //                   color: Themes.lightButtonColor,
              //                   size: screenWidth * 0.08)
              //             ],
              //           ) // Placeholder for no image selected
              //         : Image.file(
              //             File(
              //               image!.path,
              //             ),
              //             fit: BoxFit.cover,
              //           ),
              //   ),
              // ),
              SizedBox(
                height: 120,
                child: ListView.builder(
                  itemBuilder: (context, index) {
                    if (index == images.length) {
                      return GestureDetector(
                        onTap: () async {
                          if (await requestPhotoPermission() ||
                              await requestStoragePermission()) {
                            final data = await picker.pickMultiImage();
                            if (data.isNotEmpty) {
                              for (var element in data) {
                                images.add(element.path);
                              }
                              setState(() {});
                            }
                          }
                        },
                        child: Container(
                          width: 120,
                          alignment: Alignment.center,
                          margin: const EdgeInsetsDirectional.only(end: 20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColors.primary),
                          ),
                          child: const Icon(
                            FontAwesomeIcons.fileCirclePlus,
                            color: AppColors.primary,
                          ),
                        ),
                      );
                    }
                    return Padding(
                      padding: const EdgeInsetsDirectional.only(end: 20),
                      child: SizedBox(
                        width: 120,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Container(
                              width: 120,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: FileImage(
                                    File(images[index]),
                                  ),
                                  fit: BoxFit.cover,
                                ),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: AppColors.primary),
                              ),
                            ),
                            Align(
                              alignment: AlignmentDirectional.topEnd,
                              child: GestureDetector(
                                onTap: () => setState(() {
                                  images.removeAt(index);
                                }),
                                child: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Colors.red.withOpacity(0.2),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.close,
                                    color: Colors.red,
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                  itemCount: images.length + 1,
                  scrollDirection: Axis.horizontal,
                ),
              ),
              const SizedBox(height: 20),
              CheckboxListTile(
                value: isUnknown,
                onChanged: (value) {
                  isUnknown = !isUnknown;
                  setState(() {});
                },
                controlAffinity: ListTileControlAffinity.leading,
                activeColor: AppColors.primary,
                title: const Text(
                  'Post Like Unknown',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.05),
              isLoadingCreate
                  ? const Center(child: CircularProgressIndicator())
                  : InkWell(
                      onTap: _createConsulting,
                      child: Container(
                        width: double.infinity,
                        height: screenHeight * 0.07,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Themes.lightButtonColor,
                        ),
                        child: Center(
                          child: Text(
                            "Done",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: screenWidth * 0.04),
                          ),
                        ),
                      ),
                    ),
              SizedBox(height: screenHeight * 0.05),
            ],
          ),
        ),
      ),
    );
  }
}
