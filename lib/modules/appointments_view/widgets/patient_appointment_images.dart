import 'dart:convert';
import 'dart:typed_data';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:graduation_project/core/constants/app_colors.dart';
import 'package:graduation_project/core/datasourse/remote/end_points.dart';
import 'package:graduation_project/core/datasourse/remote/requests_helper.dart';
import 'package:graduation_project/core/enums/enums.dart';
import 'package:graduation_project/models/posts_model.dart';

class PatientAppointmentImages extends StatefulWidget {
  final int id;

  const PatientAppointmentImages({required this.id, Key? key})
      : super(key: key);

  @override
  State<PatientAppointmentImages> createState() =>
      _PatientAppointmentImagesState();
}

class _PatientAppointmentImagesState extends State<PatientAppointmentImages> {
  List<Uint8List> images = [];
  bool isLoading = false;

  getImages() async {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      setState(() {
        isLoading = true;
      });
    });
    try {
      final response = await RequestsHelper.sendRequest(
        type: RequestType.get,
        url: Urls.getReportMedia(widget.id),
        withAuthentication: true,
      );

      if (response['success']) {
        response['data'].forEach((element) {
          images.add(base64Decode(element['encoded_file']));
        });
      } else {
        Get.snackbar(
          "error",
          response["message"],
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
        );
      }
    } catch (e) {
      if (e is CustomErrorException) {
        Get.snackbar(
          "error",
          e.message,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent,
        );
      } else {
        print(e.toString());
      }
    } finally {
      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
        setState(() {
          isLoading = false;
        });
      });
    }
  }

  @override
  void initState() {
    getImages();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text(''),
          centerTitle: true,
          leading: InkWell(
            onTap: () => Get.back(),
            child: const Icon(
              Icons.arrow_back_ios_new_outlined,
              color: AppColors.primary,
            ),
          ),
        ),
        body: isLoading
            ? const Center(child: CircularProgressIndicator())
            : PageView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: images.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    // onTap: () => Get.to(() => ImageView(image: images[index])),
                    child: Container(
                      margin: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 10.h),
                      child: Image.memory(images[index]),
                      // child: Image.network(media![index].originalUrl ?? ''),
                    ),
                  );
                },
              ));
  }
}

class ImageView extends StatelessWidget {
  final Uint8List image;

  const ImageView({required this.image, super.key});

  @override
  Widget build(BuildContext context) {
    TransformationController transformationController =
        TransformationController();
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: InteractiveViewer(
            transformationController: transformationController,
            onInteractionEnd: (_) {
              // Ensure that the scale doesn't go below 1
              if (transformationController.value.getMaxScaleOnAxis() < 1.0) {
                transformationController.value = Matrix4.identity();
              }
            },
            child: GestureDetector(
                onDoubleTap: () {
                  // Get the center of the screen
                  final position = MediaQuery.of(context).size.width / 2;
                  if (transformationController.value == Matrix4.identity()) {
                    transformationController.value = Matrix4.identity();
                    // Zoom in by a factor of 2
                    transformationController.value *=
                        Matrix4.diagonal3Values(2, 2, 1)
                          ..translate(-position, -position);
                  } else {
                    transformationController.value = Matrix4.identity();
                  }
                },
                child: Image.memory(image))),
      ),
    );
  }
}

class ImageViewNetwork extends StatelessWidget {
  final List<Media> images;
  final PageController controller;

  const ImageViewNetwork(
      {required this.images, required this.controller, super.key});

  @override
  Widget build(BuildContext context) {
    TransformationController transformationController =
        TransformationController();
    return Scaffold(
      appBar: AppBar(),
      body: PageView.builder(
        controller: controller,
        itemBuilder: (context, index) {
          return Center(
            child: InteractiveViewer(
              transformationController: transformationController,
              onInteractionEnd: (_) {
                // Ensure that the scale doesn't go below 1
                if (transformationController.value.getMaxScaleOnAxis() < 1.0) {
                  transformationController.value = Matrix4.identity();
                }
              },
              child: GestureDetector(
                  onDoubleTap: () {
                    // Get the center of the screen
                    final position = MediaQuery.of(context).size.width / 2;
                    if (transformationController.value == Matrix4.identity()) {
                      transformationController.value = Matrix4.identity();
                      // Zoom in by a factor of 2
                      transformationController.value *=
                          Matrix4.diagonal3Values(2, 2, 1)
                            ..translate(-position, -position);
                    } else {
                      transformationController.value = Matrix4.identity();
                    }
                  },
                  child: CachedNetworkImage(
                      imageUrl: images[index].url ??
                          'https://wallpapers.com/images/hd/medical-background-cjge7e89adg6ub8x.jpg')),
            ),
          );
        },
        itemCount: images.length,
      ),
    );
  }
}
