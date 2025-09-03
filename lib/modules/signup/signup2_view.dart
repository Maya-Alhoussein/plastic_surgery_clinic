
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:graduation_project/app_themes/themes_view.dart';
import 'package:graduation_project/core/utils/widgets/custom_textfield.dart';
import 'package:graduation_project/core/validators/required_validator.dart';
import 'package:graduation_project/modules/signup/presentation/bloc/sign_up_bloc.dart';
import 'package:graduation_project/modules/signup/signup2_controller.dart';

import 'presentation/sign_up_3_view.dart';

class SignUp2View extends GetView<Signup2Controller> {
  @override
  final Signup2Controller controller = Get.put(Signup2Controller());
  final SignUpBloc bloc;

  SignUp2View({super.key, required this.bloc});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      bottomSheet: MediaQuery.viewInsetsOf(context).bottom != 0
          ? null
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  color: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  child: SizedBox(
                    width: 1.sw,
                    height: 40.h,
                    child: ElevatedButton(
                      onPressed: () {
                        if (controller.fromKey.currentState!.validate()) {
                          Get.to(() => SignUp3View(bloc: bloc));
                        }
                      },
                      // onPressed: () async {
                      //   if (controller.fromKey.currentState!.validate()) {
                      //     List<Report> reports = [];
                      //     controller.data.forEach((element) {
                      //       reports.add(Report(
                      //           commonQuestionId: element.id.toString(),
                      //           answer: element.answerController?.text));
                      //     });
                      //     String? fcmToken;
                      //     if (SharedPreferencesHelper.containsKey(PrefKeys.fcmToken)) {
                      //       fcmToken =
                      //           await SharedPreferencesHelper.getData(key: PrefKeys.fcmToken);
                      //     } else {
                      //       fcmToken = await FirebaseMessaging.instance.getToken();
                      //       log(fcmToken.toString(), name: "fcm token");
                      //       SharedPreferencesHelper.saveData(
                      //           key: PrefKeys.fcmToken, value: fcmToken);
                      //     }
                      //     UserEntity user = UserEntity(
                      //       fcmToken:fcmToken ,
                      //         firstName: bloc.firstNameController.text,
                      //         lastName: bloc.lastNameController.text,
                      //         phone: bloc.phoneController.text,
                      //         password: bloc.passwordController.text,
                      //         passwordConfirmation: bloc
                      //             .confirmPasswordController
                      //             .text,
                      //         nationalNumber: bloc.nationalNumberController.text,
                      //         birthDate: bloc.dateController.text,
                      //         gender: bloc.selectedGender,
                      //         report: reports
                      //
                      //     );
                      //     print(user.toJson());
                      //     bloc.add(SignUpUserEvent(
                      //
                      //         user
                      //
                      //     ));
                      //   }
                      //   // print(controller.data.first.content);
                      //   // print(controller.data.first.answerController?.text);
                      //   // print(controller.data.last.content);
                      //   // print(controller.data.last.answerController?.text);
                      //   // Get.to(const VerifyAccount());
                      // },
                      child: const Text('Next'),
                    ),
                  ),
                ),
              ],
            ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.w),
        child: Form(
          key: controller.fromKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('We want to know a little more about you ...',
                  style: Theme.of(context)
                      .primaryTextTheme
                      .displayLarge
                      ?.copyWith(
                          color: Get.isDarkMode
                              ? Themes.white
                              : Themes.lightButtonColor)),
              SizedBox(
                height: 30.h,
              ),
              Obx(
                () => controller.isLoading.value
                    ? const Center(child: CircularProgressIndicator())
                    : controller.data.isEmpty
                        ? const Center(child: Text('No data available'))
                        : ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            separatorBuilder: (context, index) => SizedBox(
                                  height: 10.h,
                                ),
                            itemCount: 2,
                            itemBuilder: (context, index) {
                              final question = controller.data[index];
                              return Column(
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.info_outline,
                                        color: Colors.red,
                                        size: 25.sp,
                                      ),
                                      SizedBox(
                                        width: 3.w,
                                      ),
                                      Expanded(
                                        child: Text(question.content,
                                            maxLines: 2,
                                            style: Theme.of(context)
                                                .primaryTextTheme
                                                .displayLarge
                                                ?.copyWith(
                                                    color: Get.isDarkMode
                                                        ? Themes.white
                                                        : Themes
                                                            .lightButtonColor,
                                                    fontSize: 18.sp)),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: 5.h,
                                  ),
                                  CustomTextField(
                                    maxLines: 2,
                                    controller: question.answerController,
                                    validators: [RequiredValidator()],
                                  ),
                                ],
                              );
                            }),
              ),
              SizedBox(
                height: 0.12.sh,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
