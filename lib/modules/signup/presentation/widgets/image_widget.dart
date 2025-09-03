import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_controller.dart';
import 'package:graduation_project/modules/home_page/home_controller.dart';
import 'package:image_picker/image_picker.dart';

import '../bloc/sign_up_bloc.dart';

class ImageWidget extends StatefulWidget {
  const ImageWidget({super.key});

  @override
  State<ImageWidget> createState() => _ImageWidgetState();
}

class _ImageWidgetState extends State<ImageWidget> {
  @override
  Widget build(BuildContext context) {
    SignUpBloc bloc = context.read<SignUpBloc>();

    return Column(
      children: [
        Container(
          height: 100,
          width: 100,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(50),
            child: bloc.imagePath != null
                ? Image.file(
                    File(bloc.imagePath.toString()),
                    fit: BoxFit.cover,
                  )
                : CachedNetworkImage(
                    imageUrl:
                        'https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_640.png',
                    fit: BoxFit.cover,
                  ),
          ),
        ),
        TextButton(
            onPressed: () async {
              Get.bottomSheet(
                AppPickImageBottomSheet(
                  onTapCamera: () async {
                    if (await requestCameraPermission()) {
                      final ImagePicker picker = ImagePicker();
                      final image =
                          await picker.pickImage(source: ImageSource.camera);
                      if (image != null) {
                        bloc.imagePath = image.path.toString();
                        setState(() {});
                      }
                    }
                  },
                  onTapGallery: () async {
                    if (await requestStoragePermission() ||
                        await requestPhotoPermission()) {
                      final ImagePicker picker = ImagePicker();
                      final image =
                          await picker.pickImage(source: ImageSource.gallery);
                      if (image != null) {
                        bloc.imagePath = image.path.toString();
                        setState(() {});
                      }
                    }
                  },
                ),
              );
            },
            child: const Text('pick your image'))
      ],
    );
  }
}
