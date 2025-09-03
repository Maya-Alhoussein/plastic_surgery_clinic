import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_themes/themes_view.dart';
import 'package:graduation_project/models/reservations_model.dart';
import 'package:graduation_project/modules/treatments/treatments_details/treatments_details_view.dart';


class treatmentsCard extends StatelessWidget {
  final Treatment treatment;

  const treatmentsCard({Key? key, required this.treatment}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: GestureDetector(
        onTap: () {
          Get.to(TreatmentDetailsView(
            treatment: treatment,
          ));
        },
        child: Container(
          height: 150,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Themes.lightThemeColor)),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              // crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (treatment.icon == null)
                  Image.asset('assets/images/img_2.png')
                else
                  ClipRRect(
                      borderRadius: BorderRadius.circular(30),
                      child: CachedNetworkImage(
                        imageUrl: treatment.icon.toString(),
                        fit: BoxFit.fill,
                        height: 130.h,
                        width: 130.h,
                      )),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      treatment.name ?? '',
                      style: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.bold),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        const Icon(
                          Icons.type_specimen_outlined,
                          size: 18,
                        ),
                        const Text(
                          'Type : ',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(treatment.type.toString())
                      ],
                    ),
                    if (treatment.lasting != null)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          const Icon(
                            Icons.hourglass_top,
                            size: 18,
                          ),
                          const Text(
                            'Lasting : ',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(treatment.lasting.toString())
                        ],
                      ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        const Icon(
                          Icons.timelapse,
                          size: 18,
                        ),
                        const Text(
                          'Duration : ',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(treatment.duration.toString())
                      ],
                    ),
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    //   children: [
                    //     const Icon(
                    //       Icons.timelapse,
                    //       size: 18,
                    //     ),
                    //     const Text(
                    //       'Session Time:',
                    //       style: TextStyle(fontWeight: FontWeight.bold),
                    //     ),
                    //     Text(treatment..toString())
                    //   ],
                    // ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
