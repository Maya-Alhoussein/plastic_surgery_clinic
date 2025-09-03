import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:dio/dio.dart' as dio;
import '../../../../core/datasourse/remote/end_points.dart';
import '../../../../core/datasourse/remote/requests_helper.dart';
import '../../../../core/enums/enums.dart';
import '../../models/base_model.dart';
import 'home_controller.dart';

class AddStoryWidget extends StatefulWidget {
  const AddStoryWidget({super.key});

  @override
  State<AddStoryWidget> createState() => _AddStoryWidgetState();
}

class _AddStoryWidgetState extends State<AddStoryWidget> {
  bool isLoading = false;
  File? _imageFile;
  final ImagePicker _picker = ImagePicker();
  String? storyText;
  String? storyLink;

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _imageFile = File(pickedFile.path);
      });
      _showInputDialog();
    }
  }

  Future<void> _showInputDialog() async {
    TextEditingController textController = TextEditingController();
    TextEditingController linkController = TextEditingController();

    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Add Story"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: textController,
                decoration: const InputDecoration(labelText: 'Text'),
              ),
              // TextField(
              //   controller: linkController,
              //   decoration: InputDecoration(labelText: 'Link'),
              // ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                storyText = textController.text;
                storyLink = linkController.text;
                Navigator.of(context).pop();
                addStory();
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }

  addStory() async {
    setState(() {
      isLoading = true;
    });

    try {
      var formData = dio.FormData.fromMap({
        'text': storyText ?? '',
        'media': await dio.MultipartFile.fromFile(_imageFile!.path),
        // 'link': storyLink ?? '',
        'link':'https://poe.com/chat/3dk6lq69f4odubnlkoy',
      });

      var response = await RequestsHelper.sendRequest(
        type: RequestType.post,
        withAuthentication: true,
        url: Urls.addStory,
        data: formData,
      );

      BaseModel model = BaseModel.fromJson(response);
      if (model.success == true) {
        Get.snackbar("Success", "Story added successfully");
        setState(() {
          _imageFile = null;
        });
        Get.find<HomeController>().fetchStories();
      } else {
        Get.snackbar("Error", "Failed to add story");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: _pickImage,
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(40),
            ),
            height: 64.h,
            width: 63.w,
            child: CircleAvatar(
              backgroundColor: Colors.blue,
              child: _imageFile != null
                  ? Image.file(_imageFile!, fit: BoxFit.cover)
                  : Image.asset(
                'assets/images/doctor.png',
                height: 51.66.h,
                width: 54.11.w,
              ),
            ),
          ),
          const Positioned(
            right: 0,
            child: Icon(Icons.add_circle_sharp),
          ),
          if (isLoading)
            Positioned.fill(
              child: Container(
                color: Colors.black54,
                child: const Center(
                  child: CircularProgressIndicator(
                    color: Colors.white,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
