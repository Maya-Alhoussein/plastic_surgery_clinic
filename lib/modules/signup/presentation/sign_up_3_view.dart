import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:graduation_project/core/constants/app_colors.dart';
import 'package:graduation_project/core/datasourse/local/local_cash_keys.dart';
import 'package:graduation_project/core/datasourse/local/shared_prefrences_helper.dart';
import 'package:graduation_project/core/datasourse/remote/end_points.dart';
import 'package:graduation_project/core/datasourse/remote/requests_helper.dart';
import 'package:graduation_project/core/enums/enums.dart';
import 'package:graduation_project/models/auth/medical_goals_model.dart';
import 'package:graduation_project/models/reservations_model.dart';
import 'package:graduation_project/modules/signup/data/models/user_entity.dart';
import 'package:graduation_project/modules/signup/presentation/bloc/sign_up_bloc.dart';
import 'package:graduation_project/modules/signup/signup2_controller.dart';
import 'package:graduation_project/modules/verify_account/verify_account.dart';
import 'package:graduation_project/modules/verify_account/verify_account_controller.dart';

class SignUp3View extends StatefulWidget {
  final SignUpBloc bloc;

  const SignUp3View({required this.bloc, super.key});

  @override
  State<SignUp3View> createState() => _SignUp3ViewState();
}

class _SignUp3ViewState extends State<SignUp3View> {
  List<MedicalGoalsDataModel> data = [];
  MedicalGoalsModel model = MedicalGoalsModel();
  bool isLoading = false;
  List<int> goalsId = [];
  final controller = Get.find<Signup2Controller>();

  getMedicalGoals() async {
    try {
      setState(() {
        isLoading = true;
      });
      final response = await RequestsHelper.sendRequest(
        type: RequestType.get,
        url: Urls.getGoals,
      );
      model = MedicalGoalsModel.fromJson(response);
      data = model.data ?? [];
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
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    getMedicalGoals();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Set Your Goals',
        ),
      ),
      bottomNavigationBar: MediaQuery.viewInsetsOf(context).bottom != 0
          ? null
          : isLoading
              ? null
              : BlocProvider.value(
                  value: widget.bloc,
                  child: BlocConsumer<SignUpBloc, SignUpState>(
                    listener: (context, state) {
                      if (state is SignUpErrorState) {
                        Get.snackbar(
                          'error',
                          state.error,
                          backgroundColor: Colors.red,
                          snackPosition: SnackPosition.TOP,
                          colorText: Colors.white,
                        );
                      }
                      if (state is SignUpSuccessState) {
                        Get.to(
                          const VerifyAccount(),
                          arguments: {
                            'phone': widget.bloc.phoneController.text,
                            'isRegister': true,
                          },
                          binding: VerifyAccountBinding(),
                        );
                      }
                    },
                    builder: (context, state) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            color: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 20),
                            child: (state is SignUpLoadingState)
                                ? const Center(
                                    child: CircularProgressIndicator())
                                : SizedBox(
                                    width: 1.sw,
                                    height: 40.h,
                                    child: ElevatedButton(
                                      onPressed: () async {
                                        if (controller.fromKey.currentState!
                                            .validate()) {
                                          List<Report> reports = [];
                                          for (var element in controller.data) {
                                            reports.add(Report(
                                                commonQuestionId:
                                                    element.id.toString(),
                                                answer: element
                                                    .answerController?.text));
                                          }
                                          String? fcmToken;
                                          if (SharedPreferencesHelper
                                              .containsKey(PrefKeys.fcmToken)) {
                                            fcmToken =
                                                await SharedPreferencesHelper
                                                    .getData(
                                                        key: PrefKeys.fcmToken);
                                          } else {
                                            fcmToken = await FirebaseMessaging
                                                .instance
                                                .getToken();
                                            log(fcmToken.toString(),
                                                name: "fcm token");
                                            SharedPreferencesHelper.saveData(
                                                key: PrefKeys.fcmToken,
                                                value: fcmToken);
                                          }
                                          UserEntity user = UserEntity(
                                            fcmToken: fcmToken,
                                            firstName: widget
                                                .bloc.firstNameController.text,
                                            lastName: widget
                                                .bloc.lastNameController.text,
                                            phone: widget
                                                .bloc.phoneController.text,
                                            password: widget
                                                .bloc.passwordController.text,
                                            passwordConfirmation: widget.bloc
                                                .confirmPasswordController.text,
                                            nationalNumber: widget.bloc
                                                .nationalNumberController.text,
                                            birthDate:
                                                widget.bloc.dateController.text,
                                            gender: widget.bloc.selectedGender,
                                            report: reports,
                                            goals: goalsId,
                                          );
                                          print(user.toJson());
                                          widget.bloc
                                              .add(SignUpUserEvent(user));
                                        }
                                        // print(controller.data.first.content);
                                        // print(controller.data.first.answerController?.text);
                                        // print(controller.data.last.content);
                                        // print(controller.data.last.answerController?.text);
                                        // Get.to(const VerifyAccount());
                                      },
                                      child: const Text('Done'),
                                    ),
                                  ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: EdgeInsets.only(bottom: 10.h),
              itemBuilder: (context, index) => CheckboxListTile(
                value: goalsId.contains(data[index].id),
                onChanged: (value) {
                  if (!goalsId.contains(data[index].id)) {
                    goalsId.add(data[index].id ?? 0);
                  } else {
                    goalsId.remove(data[index].id);
                  }
                  setState(() {});
                },
                title: Wrap(
                  children: [
                    Text(
                      data[index].name ?? '',
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Get.dialog(ReadMoreDialog(
                          treatment: data[index].treatment!,
                        ));
                      },
                      child: const Text(
                        'read more...',
                        style: TextStyle(
                          color: AppColors.blue,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              itemCount: data.length,
            ),
    );
  }
}

class ReadMoreDialog extends StatelessWidget {
  final Treatment treatment;

  const ReadMoreDialog({required this.treatment, super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.zero,
      surfaceTintColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Container(
        width: 300,
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              treatment.name ?? '',
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              treatment.description ?? '',
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: 1.sw,
              child: ElevatedButton(
                onPressed: () async {
                  Get.back();
                },
                child: const Text('OK'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
