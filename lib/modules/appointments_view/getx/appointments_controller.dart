import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graduation_project/core/datasourse/remote/end_points.dart';
import 'package:graduation_project/core/datasourse/remote/requests_helper.dart';
import 'package:graduation_project/core/enums/enums.dart';
import 'package:graduation_project/models/reservations_model.dart';
import 'package:intl/intl.dart';

class AppointmentsController extends GetxController {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController scrollController = ScrollController();
  final TextEditingController searchController = TextEditingController();
  ReservationsModel reservationsModel = ReservationsModel();
  final RxList<Treatment> _treatment = <Treatment>[].obs;
  final RxList<Reservation> _reservations = <Reservation>[].obs;
  final RxBool _loadingReservations = false.obs;
  final RxBool _loadingReservationsPaginate = false.obs;
  final RxString _status = ''.obs;
  final RxString _order = ''.obs;
  final RxString _time = ''.obs;
  final RxString _fromDate = ''.obs;
  final RxString _toDate = ''.obs;
  final RxInt _treatmentId = 0.obs;
  int page = 1;

  bool get loadingReservations => _loadingReservations.value;

  bool get loadingReservationsPaginate => _loadingReservationsPaginate.value;

  List<Reservation> get reservations => _reservations;

  List<Treatment> get treatment => _treatment;

  String get status => _status.value;

  String get order => _order.value;

  String get time => _time.value;

  String get fromDate => _fromDate.value;

  String get toDate => _toDate.value;

  int get treatmentId => _treatmentId.value;

  set reservations(List<Reservation> value) => _reservations.value = value;

  set treatment(List<Treatment> value) => _treatment.value = value;

  set loadingReservations(value) => _loadingReservations.value = value;

  set loadingReservationsPaginate(value) =>
      _loadingReservationsPaginate.value = value;

  set status(value) => _status.value = value;

  set order(value) => _order.value = value;

  set time(value) => _time.value = value;

  set fromDate(value) => _fromDate.value = value;

  set toDate(value) => _toDate.value = value;

  set treatmentId(value) => _treatmentId.value = value;

  onChangeStatus(value) {
    status = value;
  }

  onChangeOrder(value) {
    order = value;
  }

  onChangeTime(value) {
    time = value;
  }

  onChangeDate(BuildContext context, {bool isFrom = true}) {
    showDatePicker(
      context: context,
      firstDate: DateTime(1950),
      initialDate: isFrom
          ? fromDate.isNotEmpty
              ? DateTime.parse(fromDate)
              : DateTime.now()
          : toDate.isNotEmpty
              ? DateTime.parse(toDate)
              : DateTime.now(),
      lastDate: DateTime.now().add(
        const Duration(days: 30),
      ),
    ).then(
      (value) {
        if (value != null) {
          if (isFrom) {
            fromDate = DateFormat('yyyy-MM-dd').format(value);
          } else {
            toDate = DateFormat('yyyy-MM-dd').format(value);
          }
        }
      },
    );
  }

  onTapClearFilter() async {
    status = '';
    order = '';
    time = '';
    fromDate = '';
    toDate = '';
    treatmentId = 0;
    Get.back();
    await getReservations();
  }

  openDrawer() {
    scaffoldKey.currentState!.openDrawer();
  }

  getReservations({bool isPaginate = false, bool withBack = false}) async {
    try {
      if (withBack) {
        Get.back();
      }
      if (isPaginate) {
        loadingReservationsPaginate = true;
      } else {
        loadingReservations = true;
        reservations.clear();
        page = 1;
      }
      final response = await RequestsHelper.sendRequest(
        type: RequestType.get,
        url: Urls.getReservation,
        withAuthentication: true,
        queryParameter: {
          'page': page,
          if (status.isNotEmpty) 'status': status,
          if (order.isNotEmpty) 'order': order,
          if (fromDate.isNotEmpty) 'start_date': fromDate,
          if (toDate.isNotEmpty) 'end_date': toDate,
          if (time.isNotEmpty) 'time': time,
          if (treatmentId != 0) 'treatment_id': treatmentId,
          if (searchController.text.isNotEmpty) 'number': searchController.text,
        },
      );

      reservationsModel = ReservationsModel.fromJson(response);
      reservations.addAll(reservationsModel.data ?? []);
      page++;
    } catch (e) {
      if (e is CustomErrorException) {
        Get.snackbar(
          'error',
          e.message,
          colorText: Colors.white,
          backgroundColor: Colors.red,
        );
      }
    } finally {
      loadingReservations = false;
      loadingReservationsPaginate = false;
    }
  }

  getTreatment() async {
    try {
      final response = await RequestsHelper.sendRequest(
        type: RequestType.get,
        url: Urls.getTreatments,
      );

      response['data'].forEach((element) {
        treatment.add(Treatment.fromJson(element));
      });
    } catch (e) {
      if (e is CustomErrorException) {
        Get.snackbar(
          'error',
          e.message,
          colorText: Colors.white,
          backgroundColor: Colors.red,
        );
      }
    }
  }

  @override
  void onInit() async {
    scrollController.addListener(() async {
      if (scrollController.offset ==
          scrollController.position.maxScrollExtent) {
        if (reservationsModel.links!.next != null) {
          if (!loadingReservationsPaginate) {
            await getReservations(isPaginate: true);
          }
        }
      }
    });
    loadingReservations = true;
    await getTreatment();
    await getReservations();
    super.onInit();
  }
}
