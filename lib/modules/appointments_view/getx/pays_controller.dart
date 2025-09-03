import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graduation_project/app_controller.dart';
import 'package:graduation_project/core/constants/app_colors.dart';
import 'package:graduation_project/core/datasourse/remote/end_points.dart';
import 'package:graduation_project/core/datasourse/remote/requests_helper.dart';
import 'package:graduation_project/core/enums/enums.dart';
import 'package:graduation_project/models/pays_model.dart';
import 'package:graduation_project/models/reservations_model.dart';
import 'package:graduation_project/modules/appointments_view/widgets/pay/payment_verification_code.dart';
import 'package:lottie/lottie.dart';

class PaysController extends GetxController {
  late int id;
  final TextEditingController otpController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final storeFormKey = GlobalKey<FormState>();
  final paymentFormKey = GlobalKey<FormState>();
  final appController = Get.find<AppController>();
  PaysResponse paysResponse = PaysResponse();
  final RxBool _loadingGetPays = false.obs;
  final RxBool _loadingStorePay = false.obs;
  final RxBool _loadingReSendCode = false.obs;
  final RxBool _loadingConfirmPayment = false.obs;
  late Timer timer;
  final Rx<Duration> _duration = const Duration(minutes: 2).obs;
  final RxInt _payId = 0.obs;
  final RxList<PaysModel> _pays = <PaysModel>[].obs;

  String towDigits(int n) => n.toString().padLeft(2, '0');

  Duration get duration => _duration.value;

  bool get loadingGetPays => _loadingGetPays.value;

  bool get loadingStorePay => _loadingStorePay.value;

  bool get loadingReSendCode => _loadingReSendCode.value;

  bool get loadingConfirmPayment => _loadingConfirmPayment.value;

  int get payId => _payId.value;

  List<PaysModel> get pays => _pays;

  set loadingGetPays(value) => _loadingGetPays.value = value;

  set loadingStorePay(value) => _loadingStorePay.value = value;

  set loadingReSendCode(value) => _loadingReSendCode.value = value;

  set loadingConfirmPayment(value) => _loadingConfirmPayment.value = value;

  set pays(List<PaysModel> value) => _pays.value = value;

  set duration(value) => _duration.value = value;

  set payId(value) => _payId.value = value;

  startTimer() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (duration.inSeconds > 0) {
        final durationInSecond = duration.inSeconds - 1;
        duration = Duration(seconds: durationInSecond);
      } else {
        stopTimer();
      }
    });
  }

  stopTimer() {
    timer.cancel();
  }

  getPays() async {
    try {
      loadingGetPays = true;
      final response = await RequestsHelper.sendRequest(
        type: RequestType.get,
        url: Urls.getPays(id),
        withAuthentication: true,
      );

      paysResponse = PaysResponse.fromJson(response);
      pays = paysResponse.data?.pays ?? [];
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
      loadingGetPays = false;
    }
  }

  double getCost() {
    double amount = 0;
    amount = paysResponse.data!.rest!.toDouble() + getTotalPays();
    return amount;
  }

  double getTotalPays() {
    double amount = 0;
    for (var element in pays) {
      if (element.status == 'Completed') {
        amount += element.amount!.toDouble();
      }
    }
    return amount;
  }

  storePay() async {
    if (storeFormKey.currentState!.validate()) {
      try {
        loadingStorePay = true;

        final response = await RequestsHelper.sendRequest(
          type: RequestType.post,
          url: Urls.storePay(id),
          withAuthentication: true,
          data: {
            'amount': amountController.text,
          },
        );
        payId = response['data']['id'];
        Get.to(const PaymentVerificationCode());
        stopTimer();
        startTimer();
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
        loadingStorePay = false;
      }
    }
  }

  verifyPayment() async {
    if (paymentFormKey.currentState!.validate()) {
      try {
        loadingConfirmPayment = true;

        final responseData = await RequestsHelper.sendRequest(
          type: RequestType.post,
          url: Urls.confirmPay(payId),
          withAuthentication: true,
          data: {
            'code': otpController.text,
          },
        );
        if (responseData['success']) {
          otpController.clear();
          stopTimer();
          duration = const Duration(minutes: 2);
          Get.defaultDialog(
            barrierDismissible: true,
            title: 'Thank you !',
            titleStyle: const TextStyle(
              fontSize: 30,
              color: AppColors.primary,
              fontWeight: FontWeight.w700,
            ),
            content: Column(
              children: [
                Lottie.asset('assets/animation/success.json'),
                const Text(
                  'Payment successful',
                  style: TextStyle(
                    fontSize: 30,
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            backgroundColor: Colors.white,
          ).whenComplete(() async {
            Get.until((value) {
              if (Get.currentRoute == '/PaysDetailsView') {
                return Get.currentRoute == '/PaysDetailsView';
              }
              return Get.currentRoute == '/AppointmentsDetailsPage';
            });
            await getPays();
          });
        } else {
          Get.snackbar(
            'error',
            responseData['message'],
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      } catch (e) {
        print(e.toString());
        if (e is CustomErrorException) {
          Get.snackbar(
            'error',
            e.message,
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      } finally {
        loadingConfirmPayment = false;
      }
    }
  }

  resendCode() async {
    try {
      loadingReSendCode = true;

      await RequestsHelper.sendRequest(
        type: RequestType.get,
        url: Urls.resendCode(payId),
        withAuthentication: true,
      );
      duration = const Duration(minutes: 2);
      stopTimer();
      startTimer();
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
      loadingReSendCode = false;
    }
  }

  cancelPay() async {
    try {
      await RequestsHelper.sendRequest(
        type: RequestType.delete,
        url: Urls.deletePay(payId),
        withAuthentication: true,
      );
      await getPays();
    } catch (e) {
      if (e is CustomErrorException) {
        Get.snackbar(
          'error',
          e.message,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    }
  }

  @override
  void onInit() async {
    id = Get.arguments;
    await getPays();
    startTimer();
    stopTimer();
    super.onInit();
  }

  @override
  void dispose() {
    stopTimer();
    super.dispose();
  }
}

class PaysBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PaysController());
  }
}
