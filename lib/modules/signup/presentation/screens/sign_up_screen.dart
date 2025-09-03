import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:graduation_project/core/utils/widgets/custom_textfield.dart';
import 'package:graduation_project/core/validators/confirm_password_validator.dart';
import 'package:graduation_project/core/validators/name_validator.dart';
import 'package:graduation_project/core/validators/required_validator.dart';
import 'package:graduation_project/modules/signup/data/repository/sign_up_repository.dart';
import 'package:graduation_project/modules/signup/presentation/bloc/sign_up_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../core/validators/phone_number_validator.dart';
import '../../signup2_view.dart';
import '../widgets/gender_widget.dart';
import '../widgets/image_widget.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) => SignUpRepository(),
      child: BlocProvider(
        create: (context) => SignUpBloc(context.read<SignUpRepository>()),
        child: BlocListener<SignUpBloc, SignUpState>(
          listener: (context, state) {},
          child: const SignUpBody(),
        ),
      ),
    );
  }
}

class SignUpBody extends StatelessWidget {
  const SignUpBody({super.key});

  @override
  Widget build(BuildContext context) {
    SignUpBloc bloc = context.read<SignUpBloc>();
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Sign Up',
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        child: SingleChildScrollView(
          child: Form(
            key: bloc.signupFormKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const ImageWidget(),

                SizedBox(height: 10.h),

                Theme(
                  data: Theme.of(context).copyWith(
                    primaryColor: const Color(0xFF6ECDC0), // Set border color
                  ),
                  child: Column(
                    children: [
                      CustomTextField(
                        controller: bloc.firstNameController,
                        validators: [RequiredValidator()],
                        labelText: "First Name",
                      ),
                      SizedBox(height: 10.h),
                      CustomTextField(
                        controller: bloc.lastNameController,
                        labelText: "Last Name",
                        validators: [RequiredValidator()],
                      ),
                      SizedBox(height: 10.h),
                      CustomTextField(
                        controller: bloc.phoneController,
                        keyboardType: TextInputType.number,
                        labelText: "Phone Number",
                        onChanged: (value) {},
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          TextInputFormatter.withFunction((oldValue, newValue) {
                            if (newValue.text.isEmpty) {
                              return newValue.copyWith(text: '0');
                            } else if (newValue.text.startsWith('0') ||
                                newValue.text.startsWith('9')) {
                              return newValue;
                            }
                            return const TextEditingValue();
                          }),
                        ],
                        validators: [
                          RequiredValidator(),
                          PhoneNumValidator(length: 10)
                        ],
                      ),
                      SizedBox(height: 10.h),
                      CustomTextField(
                        controller: bloc.nationalNumberController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[0-9]'))
                        ],
                        validators: [
                          RequiredValidator(),
                        ],
                        labelText: "National Number",

                        // validators: [RequiredValidator()],
                      ),
                      SizedBox(height: 10.h),
                      CustomTextField(
                        controller: bloc.passwordController,
                        labelText: "Password",
                        isPassword: true,
                        maxLines: 1,
                        validators: [
                          RequiredValidator(),
                          NameValidator(length: 8)
                        ],
                      ),
                      SizedBox(height: 10.h),
                      CustomTextField(
                        controller: bloc.confirmPasswordController,
                        labelText: "Confirm Password",
                        isPassword: true,
                        maxLines: 1,
                        validators: [
                          RequiredValidator(),
                          ConfirmPasswordValidator(
                              password: bloc.passwordController)
                        ],
                      ),
                      SizedBox(height: 10.h),
                      GestureDetector(
                        onTap: () async {
                          final pickedDate = await showDatePicker(
                            context: context,
                            initialDate: bloc.selectedDate,
                            firstDate: DateTime(1900),
                            lastDate: DateTime.now(),
                          );
                          if (pickedDate != null) {
                            bloc.selectedDate = pickedDate;
                            bloc.dateController.text =
                                DateFormat('yyyy-MM-dd').format(pickedDate);
                          }
                        },
                        child: CustomTextField(
                          controller: bloc.dateController,
                          labelText: "Birthday",
                          readOnly: true,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 10.h),
                const GenderWidget(), SizedBox(height: 30.h),
                SizedBox(
                  width: 1.sw,
                  height: 50.h,
                  child: ElevatedButton(
                    onPressed: () {
                      if (bloc.signupFormKey.currentState!.validate()) {
                        Get.to(() => SignUp2View(bloc: bloc));
                      }
                    },
                    child: const Text('Next'),
                  ),
                ),

                // i have to wrap the elevated button with obx
              ],
            ),
          ),
        ),
      ),
    );
  }
}
