import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_themes/themes_view.dart';
import 'package:graduation_project/modules/treatments/treatments_list/injections/injections_view.dart';
import 'package:graduation_project/modules/treatments/treatments_list/surgeries/surgeries_view.dart';
import 'package:graduation_project/modules/treatments/treatments_list/treatments_controller.dart';

class TreatmentsView extends StatefulWidget {
  const TreatmentsView({super.key});

  @override
  State<TreatmentsView> createState() => _TreatmentsViewState();
}

class _TreatmentsViewState extends State<TreatmentsView> {
  final TreatmentsController controller = Get.put(TreatmentsController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.fetchTreatments();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('Treatments',
                style: Theme.of(context)
                    .primaryTextTheme
                    .displayLarge
                    ?.copyWith(
                        color: Get.isDarkMode
                            ? Themes.white
                            : Themes.lightButtonColor,
                        fontSize: 30)),
          ),
          bottom: TabBar(
            indicatorColor: Themes.lightThemeColor,
            labelColor: Themes.black,
            labelStyle: const TextStyle(fontWeight: FontWeight.bold),
            tabs: const <Widget>[
              Tab(
                text: "Injection",
              ),
              Tab(
                text: "Surgeries",
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            InjectionsView(),
            SurgeriesView(),
          ],
        ),
      ),
    );
  }
}
// Container(
//   decoration: const BoxDecoration(
//     gradient:LinearGradient(
//       begin: Alignment.topRight,
//       end: Alignment.bottomLeft,
//       colors: [
//         Color(0XFF73C1C5),
//         Color(0XFF5FA4AF),
//         Color(0XFF468093),
//         Color(0XFF2F5F7A),
//         Color(0XFF0E3056)
//       ],
//     )
