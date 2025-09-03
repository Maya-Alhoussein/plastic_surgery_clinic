import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_controller.dart';
import 'package:graduation_project/modules/appointments_view/widgets/patient_appointment_images.dart';

import 'package:graduation_project/modules/home_page/home_controller.dart';
import 'package:like_button/like_button.dart';

import '../../../app_themes/themes_view.dart';
import '../../../core/datasourse/remote/end_points.dart';
import '../../../core/datasourse/remote/requests_helper.dart';
import '../../../core/enums/enums.dart';
import '../../../models/posts_model.dart';

class ConsultantsView extends StatefulWidget {
  final int? treatmentId;

  const ConsultantsView({super.key, this.treatmentId});

  @override
  State<ConsultantsView> createState() => _ConsultantsViewState();
}

class _ConsultantsViewState extends State<ConsultantsView> {
  final ScrollController scrollController = ScrollController();
  bool isLoading = false;
  bool isLoadingPaginate = false;
  List<PostData> posts = [];
  int page = 1;
  PostsModel postsModel = PostsModel();

  _getPosts({bool isPaginate = false}) async {
    setState(() {
      if (isPaginate) {
        isLoadingPaginate = true;
      } else {
        isLoading = true;
        page = 1;
        posts.clear();
      }
    });
    try {
      var response = await RequestsHelper.sendRequest(
          type: RequestType.get,
          withAuthentication: true,
          url: Urls.getPosts,
          queryParameter: {
            "type": "consulting",
            if (widget.treatmentId != null) "treatment_id": widget.treatmentId
          });

      postsModel = PostsModel.fromJson(response);
      setState(() {
        posts.addAll(postsModel.data ?? []);
        isLoading = false;
        isLoadingPaginate = false;
        page++;
      });
    } catch (e) {
      if (e is CustomErrorException) {
        Get.snackbar(
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.redAccent,
            "error",
            e.message);
      }

      setState(() {
        isLoading = false;
        isLoadingPaginate = false;
      });
    }
  }

  @override
  void initState() {
    _getPosts();
    scrollController.addListener(() async {
      if (scrollController.offset ==
          scrollController.position.maxScrollExtent) {
        if (postsModel.links?.next != null) {
          if (!isLoadingPaginate) {
            await _getPosts(isPaginate: true);
          }
        }
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: widget.treatmentId == null
          ? AppBar(
              automaticallyImplyLeading: false,
              title: Text(
                "Consultants",
                style: TextStyle(
                    color: Themes.lightThemeColor,
                    fontSize: screenWidth * 0.05),
                textAlign: TextAlign.center,
              ),
            )
          : null,
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : RefreshIndicator(
              onRefresh: () async => _getPosts(),
              child: ListView.separated(
                controller: scrollController,
                itemCount: isLoadingPaginate ? posts.length + 1 : posts.length,
                itemBuilder: (context, index) {
                  if (index == posts.length) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return ConsultingWidget(
                    data: posts[index],
                    onTapLike: (like) => Get.find<HomeController>()
                        .onTapLike(like, posts[index].id?.toInt() ?? 0),
                  );
                },
                separatorBuilder: (BuildContext context, int index) {
                  return const Divider(
                    color: Colors.transparent,
                  );
                },
                padding: EdgeInsets.only(bottom: screenHeight * 0.05, top: 20),
              ),
            ),
    );
  }
}

class ConsultingWidget extends StatelessWidget {
  final PostData data;
  final Future<bool?> Function(bool)? onTapLike;

  const ConsultingWidget({required this.data, this.onTapLike, super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: screenWidth * 0.9,
          // height: screenHeight * 0.68,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.transparent,
            border: Border.all(
              color: Themes.lightThemeColor,
              width: 2.0.w,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 40.w,
                          height: 40.h,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white,
                            border: Border.all(
                              color: Colors.blueGrey,
                              width: 5.0.w,
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(50),
                            child: CachedNetworkImage(
                              imageUrl: data.patient?.image ??
                                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTIgp6aJcoa9_mornRyWV1vDfEVlkN9mPImV4x-uz1XYQ&s',
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 10.w,
                        ),
                        Text(
                          data.patient?.fullName ?? "",
                          style: TextStyle(
                              color: Themes.lightButtonColor,
                              fontSize: 15.sp,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    Text(
                      data.createdAt?.split("T").first ?? "",
                      style: TextStyle(
                          color: Themes.lightThemeColor, fontSize: 13.sp),
                    )
                  ],
                ),
                SizedBox(
                  height: screenHeight * 0.02,
                ),
                if (data.media != null && data.media!.isNotEmpty)
                  SizedBox(
                    height: screenHeight * 0.2,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) => GestureDetector(
                        onTap: () => Get.to(
                          () => ImageViewNetwork(
                            images: data.media ?? [],
                            controller: PageController(initialPage: index),
                          ),
                        ),
                        child: Container(
                          width: screenWidth * 0.7,
                          height: screenHeight * 0.2,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(25.0),
                            image: DecorationImage(
                              image: CachedNetworkImageProvider(data
                                      .media![index].url ??
                                  "https://wallpapers.com/images/hd/medical-background-cjge7e89adg6ub8x.jpg"),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      separatorBuilder: (context, index) =>
                          const SizedBox(width: 10),
                      itemCount: data.media!.length,
                    ),
                  ),
                // Center(
                // child: Container(
                // width: screenWidth * 0.83,
                // height: screenHeight * 0.2,
                // decoration: BoxDecoration(
                // borderRadius: BorderRadius.circular(25.0),
                // image: DecorationImage(
                // image: CachedNetworkImageProvider((data
                //     .media?.isNotEmpty ??
                // false)
                // ? (data.media?.first.url ?? "")
                //     : "https://wallpapers.com/images/hd/medical-background-cjge7e89adg6ub8x.jpg"),
                // fit: BoxFit.cover,
                // ),
                // ),
                // ),
                // ),
                const SizedBox(height: 10),
                Text(
                  textAlign: TextAlign.start,
                  data.content ?? "",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 15.sp,
                  ),
                ),
                const SizedBox(height: 10),
                if ((data.comments?.isNotEmpty ?? false)) ...[
                  SizedBox(
                    width: screenWidth * 0.5,
                    child: Divider(
                      height: 0,
                      thickness: screenWidth * 0.002,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(
                        Icons.person,
                        color: Themes.lightThemeColor,
                      ),
                      SizedBox(
                        width: 5.w,
                      ),
                      Text(
                        data.postable?.fullName ?? "",
                        style: TextStyle(
                            color: Themes.lightButtonColor,
                            fontSize: 17.sp,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Text(
                    data.comments?.first.content ?? "",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 15.sp,
                    ),
                  ),
                ],
                const SizedBox(height: 10),
                LikeButton(
                  size: 30,
                  isLiked: data.hasReaction,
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
                  likeCount: data.reactionsCount,
                  countPostion: CountPostion.left,
                  likeCountAnimationType: LikeCountAnimationType.all,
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
              ],
            ),
          ),
        )
      ],
    );
  }
}
