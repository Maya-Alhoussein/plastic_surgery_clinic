import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_themes/themes_view.dart';
import 'package:graduation_project/models/attachments_model.dart';

import '../../../core/datasourse/remote/end_points.dart';
import '../../../core/datasourse/remote/requests_helper.dart';
import '../../../core/enums/enums.dart';

class TreatmentImagesView extends StatefulWidget {
  final int treatmentId;

  const TreatmentImagesView({super.key, required this.treatmentId});

  @override
  State<TreatmentImagesView> createState() => _TreatmentImagesViewState();
}

class _TreatmentImagesViewState extends State<TreatmentImagesView> {
  bool isLoading = false;
  List<ImageEntity> images= [];

  _getImages() async {
    setState(() {
      isLoading = true;
    });
    try {
      var response = await RequestsHelper.sendRequest(
          type: RequestType.get,
          withAuthentication: true,
          url: "${Urls.getTreatments}/${widget.treatmentId}/attachments",
        );
      print(":::::::::::::::");
      print(response);
      print(":::::::::::::::");
      AttachmentsModel attachmentsModel = AttachmentsModel.fromJson(response);
      setState(() {
        images = attachmentsModel.data ?? [];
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
  @override
  void initState() {
    super.initState();
    _getImages();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Cases'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Text('Here\'s some photos  for you',
                  style: Theme.of(context)
                      .primaryTextTheme
                      .displayLarge
                      ?.copyWith(
                          color: Get.isDarkMode
                              ? Themes.white
                              : Themes.lightButtonColor,
                          fontSize: 25)),
              const SizedBox(height: 20),
              Expanded(
                child:isLoading?const Center(child: CircularProgressIndicator()):ListView.separated(
                    itemBuilder: (context, index) => Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: CachedNetworkImage(
                          imageUrl:
                          images[index].url??"",
                          fit: BoxFit.fill,
                        )),
                    separatorBuilder: (context, index) => const Divider(),
                    itemCount: images.length),

              )
            ],
          ),
        ));
  }
}
