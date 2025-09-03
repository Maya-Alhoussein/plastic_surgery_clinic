import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_themes/themes_view.dart';
import 'package:graduation_project/core/constants/app_colors.dart';
import 'package:graduation_project/modules/Consultants/make-consultant/make_consultatn.dart';
import 'package:graduation_project/modules/Consultants/pages-consultatnts/my_consulting.dart';

class ConsultantsScreen extends StatefulWidget {
  const ConsultantsScreen({super.key});

  @override
  State<ConsultantsScreen> createState() => _ConsultantsScreenState();
}

class _ConsultantsScreenState extends State<ConsultantsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(initialIndex: 0, length: 3, vsync: this);
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  List<String> tabBarNames = [
    "Pending",
    "Approved",
    'Rejected',
  ];

  List<Widget> tabBarBody = const [
    MyConsulting(state: "pending"),
    MyConsulting(state: "confirmed"),
    MyConsulting(state: 'rejected'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(
            "My Consultants",
            style: TextStyle(color: Themes.lightThemeColor, fontSize: 20.sp),
            textAlign: TextAlign.center,
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Get.back(),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Get.to(const MakeConsultants());
          },
          backgroundColor: AppColors.secondary,
          child: const Icon(
            Icons.add,
            color: AppColors.primary,
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              TabBar(
                  controller: _tabController,
                  physics: const BouncingScrollPhysics(),
                  indicatorColor: AppColors.secondary,
                  labelColor: AppColors.primary,
                  indicatorWeight: 4,
                  indicatorSize: TabBarIndicatorSize.tab,
                  // labelStyle: AppTextStyles.f18Bold,
                  // unselectedLabelStyle: AppTextStyles.f14Bold,
                  tabs: tabBarNames
                      .map(
                        (title) => Tab(child: Text(title)),
                      )
                      .toList()),
              Expanded(
                  child: TabBarView(
                      physics: const NeverScrollableScrollPhysics(),
                      controller: _tabController,
                      children: tabBarBody))
            ],
          ),
        ));
  }
}
