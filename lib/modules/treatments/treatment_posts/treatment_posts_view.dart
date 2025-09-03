import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_themes/themes_view.dart';
import 'package:graduation_project/modules/posts/posts_view.dart';
import 'package:graduation_project/modules/treatments/treatment_posts/treatment_post_controller.dart';
import '../../Consultants/all_consultants/all_consultants_view.dart';

class TreatmentPostsView extends StatefulWidget {
  final int treatmentId;
  final String treatmentName;

  const TreatmentPostsView(
      {super.key, required this.treatmentId, required this.treatmentName});

  @override
  State<TreatmentPostsView> createState() => _TreatmentPostsViewState();
}

class _TreatmentPostsViewState extends State<TreatmentPostsView> {
  TreatmentPostController controller = Get.put(TreatmentPostController());

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(' ${widget.treatmentName}',
                style: Theme.of(context)
                    .primaryTextTheme
                    .displayLarge
                    ?.copyWith(
                        color: Get.isDarkMode
                            ? Themes.white
                            : Themes.lightButtonColor,
                        fontSize: 20)),
          ),
          bottom: TabBar(
            indicatorColor: Themes.lightThemeColor,
            labelColor: Themes.black,
            labelStyle: const TextStyle(fontWeight: FontWeight.bold),
            tabs: const <Widget>[
              Tab(
                text: "Posts",
              ),
              Tab(
                text: "Consultants",
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 12.0),
              child: PostsView(
                treatmentId: widget.treatmentId,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 12.0),
              child: ConsultantsView(treatmentId: widget.treatmentId),
            ),
          ],
        ),
      ),
    );
  }
}
