import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_controller.dart';
import 'package:graduation_project/core/datasourse/remote/end_points.dart';
import 'package:graduation_project/core/datasourse/remote/requests_helper.dart';
import 'package:graduation_project/core/enums/enums.dart';
import 'package:graduation_project/models/budget_model.dart';

class BudgetController extends GetxController {
  final RxInt _myProfIndex = 0.obs;
  final RxBool _loading = false.obs;
  final RxBool _loadingPaginate = false.obs;
  BudgetModel model = BudgetModel();
  BudgetModel model1 = BudgetModel();
  BudgetModel model2 = BudgetModel();
  PageController pageController = PageController();
  final appController = Get.find<AppController>();
  final List<Map<String, dynamic>> budgets = [
    {
      "name": "Done",
      "icon": Icons.check_rounded,
    },
    {"name": "Pending", "icon": Icons.timelapse},
    {
      "name": "Cancel",
      "icon": Icons.delete,
    }, // Example Icon: document
  ];
  final ScrollController scrollController = ScrollController();
  final ScrollController scrollController1 = ScrollController();
  final ScrollController scrollController2 = ScrollController();
  final RxList<BudgetDataModel> _allBudgets = <BudgetDataModel>[].obs;
  final RxList<BudgetDataModel> _pendingBudgets = <BudgetDataModel>[].obs;
  final RxList<BudgetDataModel> _cancelBudgets = <BudgetDataModel>[].obs;
  int page = 1;
  int page1 = 1;
  int page2 = 1;

  List<BudgetDataModel> get allBudget => _allBudgets;

  List<BudgetDataModel> get pendingBudgets => _pendingBudgets;

  List<BudgetDataModel> get cancelBudgets => _cancelBudgets;

  bool get loading => _loading.value;

  bool get loadingPaginate => _loadingPaginate.value;

  set allBudget(List<BudgetDataModel> value) => _allBudgets.value = value;

  set pendingBudgets(List<BudgetDataModel> value) =>
      _pendingBudgets.value = value;

  set cancelBudgets(List<BudgetDataModel> value) =>
      _cancelBudgets.value = value;

  set loading(value) => _loading.value = value;

  set loadingPaginate(value) => _loadingPaginate.value = value;

  int get myProfIndex => _myProfIndex.value;

  set myProfIndex(value) => _myProfIndex.value = value;

  void changeMyProfIndex(int index) {
    myProfIndex = index;
    pageController.jumpToPage(index);
  }

  getBudgets({String status = '', bool isPaginate = false}) async {
    if (isPaginate) {
      loadingPaginate = true;
    } else {
      if (status == 'Completed') {
        allBudget.clear();
        page = 1;
      } else if (status == 'Pending') {
        pendingBudgets.clear();
        page1 = 1;
      } else {
        cancelBudgets.clear();
        page2 = 1;
      }
    }
    try {
      final response = await RequestsHelper.sendRequest(
        type: RequestType.get,
        url: Urls.getBudget,
        withAuthentication: true,
        queryParameter: {
          'status': status,
          "page": status == 'Completed'
              ? page
              : status == 'Pending'
                  ? page1
                  : page2,
        },
      );

      if (status == 'Completed') {
        model = BudgetModel.fromJson(response);
        allBudget.addAll(model.data ?? []);
        page++;
      } else if (status == 'Pending') {
        model1 = BudgetModel.fromJson(response);
        pendingBudgets.addAll(model1.data ?? []);
        page1++;
      } else {
        model2 = BudgetModel.fromJson(response);
        cancelBudgets.addAll(model2.data ?? []);
        page2++;
      }
    } catch (e) {
      if (e is CustomErrorException) {
        Get.snackbar(
          'error',
          e.message,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } finally {
      loadingPaginate = false;
    }
  }

  getAllBudget() async {
    loading = true;
    await getBudgets(status: 'Completed');
    await getBudgets(status: 'Pending');
    await getBudgets(status: 'Cancelled');
    loading = false;
  }

  @override
  void onInit() async {
    await getAllBudget();
    scrollController.addListener(() async {
      if (scrollController.offset ==
          scrollController.position.maxScrollExtent) {
        if (model.links?.next != null) {
          print('test');
          if (!loadingPaginate) {
            await getBudgets(
              isPaginate: true,
              status: 'Completed',
            );
          }
        }
      }
    });
    scrollController1.addListener(() async {
      if (scrollController1.offset ==
          scrollController1.position.maxScrollExtent) {
        if (model1.links?.next != null) {
          print('test');
          if (!loadingPaginate) {
            await getBudgets(
              isPaginate: true,
              status: 'Pending',
            );
          }
        }
      }
    });
    scrollController2.addListener(() async {
      if (scrollController2.offset ==
          scrollController2.position.maxScrollExtent) {
        if (model2.links?.next != null) {
          print('test');
          if (!loadingPaginate) {
            await getBudgets(
              isPaginate: true,
              status: 'Cancelled',
            );
          }
        }
      }
    });
    super.onInit();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}

class BudgetBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BudgetController());
  }
}
