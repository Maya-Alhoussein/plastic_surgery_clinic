import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:graduation_project/core/constants/app_colors.dart';
import 'package:graduation_project/modules/home_page/home_controller.dart';

class AiImagePage extends GetView<HomeController> {
  const AiImagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Botox Ai'),
        leading: const BackButton(
          color: AppColors.primary,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          children: [
            const Text(
              'Our AI-powered Botox Prediction Model uses advanced deep learning techniques to forecast the changes in your facial appearance after a Botox injection. By simply uploading a photo of your face before the treatment, the model can generate a simulated image showing the expected results. This can help you visualize the potential outcomes and make more informed decisions about your Botox treatment plan. Please note that this is a predictive tool, and you should always consult with your healthcare provider for professional medical advice.',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 40),
            Obx(
              () => GestureDetector(
                onTap: () => controller.getImage(),
                child: Container(
                  width: MediaQuery.sizeOf(context).width,
                  height: 150,
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.primary),
                    image: DecorationImage(
                      image: FileImage(
                        File(controller.image.value),
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: controller.image.isNotEmpty
                      ? null
                      : const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              FontAwesomeIcons.fileCirclePlus,
                              color: AppColors.primary,
                              size: 30,
                            ),
                            SizedBox(height: 10),
                            Text(
                              'Upload Photo',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
            const SizedBox(height: 40),
            Obx(
              () => controller.loadingAi.value
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: () => controller.aiImage(),
                      style: ButtonStyle(
                        fixedSize: WidgetStatePropertyAll(
                          Size.fromWidth(MediaQuery.sizeOf(context).width - 64),
                        ),
                      ),
                      child: const Text(
                        'Send',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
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
