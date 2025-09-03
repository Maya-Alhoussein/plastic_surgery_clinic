import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graduation_project/modules/home_page/home_controller.dart';

import 'package:graduation_project/widgets/post_card.dart';

import '../../core/datasourse/remote/end_points.dart';
import '../../core/datasourse/remote/requests_helper.dart';
import '../../core/enums/enums.dart';
import '../../models/posts_model.dart';

class PostsWidget extends GetView<HomeController> {
  const PostsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isLoading
          ? const Center(child: CircularProgressIndicator())
          : (controller.posts.isEmpty)
              ? const Center(child: Text("No Posts"))
              : SingleChildScrollView(
                  child: Column(
                    children: List.generate(
                      controller.posts.length > 4 ? 4 : controller.posts.length,
                      (index) => PostCard(
                        isHome: false,
                        post: controller.posts[index],
                        onTapLike: (bool like) async {
                          return await controller.onTapLike(
                            like,
                            controller.posts[index].id!.toInt(),
                          );
                        },
                      ),
                    ),
                  ),
                ),
    );
  }
}
