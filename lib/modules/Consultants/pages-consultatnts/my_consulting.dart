import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graduation_project/modules/Consultants/all_consultants/all_consultants_view.dart';
import 'package:graduation_project/modules/home_page/home_controller.dart';

import '../../../core/datasourse/remote/end_points.dart';
import '../../../core/datasourse/remote/requests_helper.dart';
import '../../../core/enums/enums.dart';
import 'package:graduation_project/models/posts_model.dart';

class MyConsulting extends StatefulWidget {
  final String state;

  const MyConsulting({super.key, required this.state});

  @override
  State<MyConsulting> createState() => _MyConsultingState();
}

class _MyConsultingState extends State<MyConsulting> {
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
        posts.clear();
        page = 1;
      }
    });
    try {
      var response = await RequestsHelper.sendRequest(
          type: RequestType.get,
          withAuthentication: true,
          url: Urls.getMyPosts,
          queryParameter: {
            "status": widget.state,
            "page": page,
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
      } else {
        print(e.toString());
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
    scrollController.addListener(() {
      if (scrollController.offset ==
          scrollController.position.maxScrollExtent) {
        if (postsModel.links?.next != null) {
          if (!isLoadingPaginate) {
            _getPosts(isPaginate: true);
          }
        }
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : RefreshIndicator(
              onRefresh: () async => _getPosts(),
              child: ListView.separated(
                padding: const EdgeInsets.only(top: 10),
                controller: scrollController,
                itemCount: isLoadingPaginate ? posts.length + 1 : posts.length,
                itemBuilder: (context, index) {
                  if (index == posts.length) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return ConsultingWidget(
                    data: posts[index],
                    onTapLike: (value) => Get.find<HomeController>()
                        .onTapLike(value, posts[index].id?.toInt() ?? 0),
                  );
                },
                separatorBuilder: (BuildContext context, int index) {
                  return const Divider(
                    color: Colors.transparent,
                  );
                },
              ),
            ),
    );
  }
}
