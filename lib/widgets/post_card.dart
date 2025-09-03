import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_controller.dart';
import 'package:graduation_project/modules/appointments_view/widgets/patient_appointment_images.dart';
import 'package:like_button/like_button.dart';

import '../models/posts_model.dart';

class PostCard extends StatelessWidget {
  final PostData? post;
  final bool isHome;
  final Future<bool?> Function(bool)? onTapLike;
  const PostCard({super.key, this.post, required this.isHome, this.onTapLike});

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(50),
                    child: CachedNetworkImage(
                      fit: BoxFit.cover,
                      imageUrl: post?.postable?.image ??
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTIgp6aJcoa9_mornRyWV1vDfEVlkN9mPImV4x-uz1XYQ&s',
                      height: 36.h,
                      width: 36.h,
                    ),
                  ),
                  SizedBox(
                    width: 5.w,
                  ),
                  Text(post?.postable?.fullName ?? ""),
                ],
              ),
              Text(post?.createdAt?.split("T").first ?? "")
            ],
          ),
          SizedBox(height: 5.h),
          Text(
            post?.content ?? "",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 5.h),
          if (post?.media != null && post!.media!.isNotEmpty)
            SizedBox(
              height: screenHeight * 0.2,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) => GestureDetector(
                  onTap: () => Get.to(
                    () => ImageViewNetwork(
                      images: post?.media ?? [],
                      controller: PageController(initialPage: index),
                    ),
                  ),
                  child: Container(
                    width: screenWidth * 0.7,
                    height: screenHeight * 0.2,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25.0),
                      image: DecorationImage(
                        image: CachedNetworkImageProvider(post!
                                .media![index].url ??
                            "https://wallpapers.com/images/hd/medical-background-cjge7e89adg6ub8x.jpg"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                separatorBuilder: (context, index) => const SizedBox(width: 10),
                itemCount: post!.media!.length,
              ),
            ),
          // ClipRRect(
          //     borderRadius: BorderRadius.circular(12),
          //     child: CachedNetworkImage(
          //         imageUrl: (post?.media?.isNotEmpty ?? false)
          //             ? post?.media?.first.url ??
          //                 "https://wallpapers.com/images/hd/medical-background-cjge7e89adg6ub8x.jpg"
          //             : "https://wallpapers.com/images/hd/medical-background-cjge7e89adg6ub8x.jpg")),
          const SizedBox(height: 10),
          LikeButton(
            size: 30,
            likeCountAnimationType: LikeCountAnimationType.all,
            isLiked: post?.hasReaction,
            padding: EdgeInsets.zero,
            likeCountPadding: const EdgeInsetsDirectional.only(end: 5),
            mainAxisAlignment: MainAxisAlignment.start,
            onTap: onTapLike,
            likeBuilder: (isLiked) {
              return Icon(
                isLiked ? Icons.favorite : Icons.favorite_outline,
                color: Colors.red,
                size: 30,
              );
            },
            likeCount: post?.reactionsCount,
            countPostion: CountPostion.left,
            // countDecoration: (count, likeCount) => Text(
            //   likeCount.toString(),
            //   style: const TextStyle(
            //     fontWeight: FontWeight.w700,
            //     fontSize: 0,
            //   ),
            // ),
            countBuilder: (likeCount, isLiked, text) {
              return Text(
                likeCount.toString(),
                style: TextStyle(
                  color: isLiked ? Colors.red : Colors.black,
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                ),
              );
            },
          ),
          const SizedBox(height: 10),
          const Divider(),
        ],
      ),
    );
  }
}
