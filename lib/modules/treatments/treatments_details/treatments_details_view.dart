import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_themes/themes_view.dart';
import 'package:graduation_project/models/reservations_model.dart';
import 'package:graduation_project/modules/treatments/treatment_images/treatment_images_view.dart';
import 'package:graduation_project/modules/treatments/treatment_posts/treatment_posts_view.dart';

class TreatmentDetailsView extends StatelessWidget {
  final Treatment treatment;

  const TreatmentDetailsView({super.key, required this.treatment});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Stack(
      children: [
        Container(
            decoration: const BoxDecoration(
                gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [
            Color(0XFF73C1C5),
            Color(0XFF5FA4AF),
            Color(0XFF468093),
            Color(0XFF2F5F7A),
            Color(0XFF0E3056)
          ],
        ))),
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 70),
              child: Row(
                children: [
                  IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: const Icon(Icons.arrow_back_ios)),
                  Center(
                    child: Text(
                      treatment.name ?? '',
                      style: const TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                  ),
                  // IconButton(
                  //     onPressed: () {},
                  //     icon: const Icon(Icons.apps_outage_sharp))
                ],
              ),
            ),
            if (treatment.icon == null)
              Image.asset('assets/images/img_2.png')
            else
              Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20),
                child: ClipRRect(
                    borderRadius: BorderRadius.circular(25),
                    child: CachedNetworkImage(
                        imageUrl: treatment.icon.toString(),
                        fit: BoxFit.scaleDown)),
              ),
            const SizedBox(width: 10),
            const SizedBox(height: 10),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30)),
                    color: Themes.white),
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text('Duration : ',
                                style: Theme.of(context)
                                    .primaryTextTheme
                                    .displayLarge
                                    ?.copyWith(
                                      color: Get.isDarkMode
                                          ? Themes.white
                                          : Themes.lightButtonColor,
                                      fontSize: 15,
                                    )),
                            Text(treatment.duration.toString())
                          ],
                        ),
                        const SizedBox(
                          height: 7,
                        ),
                        Text(
                          treatment.description ?? '',
                          style: const TextStyle(
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
        Padding(
          padding: const EdgeInsets.all(20),
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  width: 150,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () => {
                      Get.to(TreatmentImagesView(
                        treatmentId: treatment.id ?? 0,
                      ))
                    },
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Icon(Icons.image),
                        Text('Cases'),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: 150,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () => {
                      Get.to(TreatmentPostsView(
                        treatmentId: treatment.id ?? 0,
                        treatmentName: treatment.name ?? '',
                      ))
                    },
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Icon(Icons.contact_support),
                        Text('Posts'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ));
  }
}
