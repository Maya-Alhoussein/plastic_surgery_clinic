import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graduation_project/modules/home_page/home_controller.dart';

import 'package:graduation_project/widgets/post_card.dart';

import '../../core/datasourse/remote/end_points.dart';
import '../../core/datasourse/remote/requests_helper.dart';
import '../../core/enums/enums.dart';
import '../../models/posts_model.dart';

class PostsView extends StatefulWidget {
  final int? treatmentId;

  const PostsView({super.key, this.treatmentId});

  @override
  State<PostsView> createState() => _PostsViewState();
}

class _PostsViewState extends State<PostsView> {
  final ScrollController scrollController = ScrollController();
  bool isLoading = false;
  bool isLoadingPaginate = false;
  PostsModel postsModel = PostsModel();
  int page = 1;
  List<PostData> posts = [];
  final homeController = Get.find<HomeController>();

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
          url: Urls.getPosts,
          queryParameter: {
            "type": "general",
            if (widget.treatmentId != null) "treatment_id": widget.treatmentId
          });

      postsModel = PostsModel.fromJson(response);
      setState(() {
        posts.addAll(postsModel.data ?? []);
        isLoading = false;
        isLoadingPaginate = false;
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
    return Scaffold(
      appBar: widget.treatmentId == null
          ? AppBar(
              title: const Text('Posts'),
            )
          : null,
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              controller: scrollController,
              itemBuilder: (BuildContext context, int index) {
                if (index == posts.length) {
                  return const Center(child: CircularProgressIndicator());
                }
                return PostCard(
                  post: posts[index],
                  isHome: false,
                  onTapLike: (bool like) async {
                    return await homeController.onTapLike(
                      like,
                      posts[index].id!.toInt(),
                    );
                  },
                );
              },
              itemCount: isLoadingPaginate ? posts.length + 1 : posts.length,
            ),
    );
  }
}
